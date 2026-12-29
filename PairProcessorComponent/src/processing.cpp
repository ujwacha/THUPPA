#include "main.h"

/* -------------------------------------------------------------------------
 * Power accumulation, mask generation, and angle-FFT work scheduling.
 * ---------------------------------------------------------------------- */

/* Accumulate |cint16|^2 over the 128 channels into a per-bin 64-bit sum.
 *
 * Each input stream is channel-major: 128 channels, 2048 packed cint16
 * words per channel (real [15:0], imag [31:16]).  One sample contributes at
 * most 2 * 32768^2 = 2^31, so 128 channels need 38 bits. */
void accumulate_power(hls::stream<ap_uint<32>> &in,
                      ap_uint<64> *acc) {
  for (int bin = 0; bin < kRangeBins; ++bin) {
#pragma HLS PIPELINE II = 1
    acc[bin] = (ap_uint<64>)0;
  }

  for (int ch = 0; ch < kChannels; ++ch) {
    for (int bin = 0; bin < kRangeBins; ++bin) {
#pragma HLS PIPELINE II = 1
      ap_uint<32> word = in.read();
      ap_int<16> re = (ap_int<16>)word.range(15, 0);
      ap_int<16> im = (ap_int<16>)word.range(31, 16);

      // re*re and im*im are at most 2^30 each, so the 32-bit sum is safe.
      ap_uint<32> power = (ap_uint<32>)(re * re) + (ap_uint<32>)(im * im);
      acc[bin] += (ap_uint<64>)power;
    }
  }
}

/* Linear-power histogram noise floor + local-maximum peak detector.
 *
 * This mirrors the experimental branch of processing.m:
 *   - mean over the 2048 bins,
 *   - 100-bin histogram spanning [0, 4*mean],
 *   - floor = centre of the most-populated bin,
 *   - threshold = 2 * floor,
 *   - keep a bin when it is strictly above the threshold and, when the
 *     boolean kMaskHalfWidth is true, is at least its immediate neighbours
 *     powers[k-1] and powers[k+1] (edges truncated).
 */
ap_uint<2048> mask_generator(ap_uint<32> *powers,
                             ap_uint<32> noise_factor) {
  ap_uint<2048> mask = 0;

  // ---- 1. mean and histogram upper edge -------------------------------
  ap_uint<64> sum = 0;
  for (int i = 0; i < kRangeBins; ++i) {
#pragma HLS PIPELINE II = 1
    sum += (ap_uint<64>)powers[i];
  }
  ap_uint<64> mean = sum >> 11; // / 2048
  ap_uint<64> hi = mean * (ap_uint<64>)kHistSpan;
  // An all-zero spectrum has hi == 0.  Keep a single exit path (no wide
  // early-return mux) and suppress all peaks below instead.
  bool zero_spectrum = (hi == 0);

  // ---- 2. histogram over [0, hi] --------------------------------------
  ap_uint<16> counts[kHistBins];
  for (int k = 0; k < kHistBins; ++k) {
#pragma HLS UNROLL
    counts[k] = 0;
  }

  for (int i = 0; i < kRangeBins; ++i) {
    ap_uint<64> p = (ap_uint<64>)powers[i];
    if (!zero_spectrum && p <= hi) {
      // Values equal to the last edge belong to the last bin.
      ap_uint<64> bin = (p * (ap_uint<64>)kHistBins) / hi;
      if (bin >= (ap_uint<64>)kHistBins)
        bin = kHistBins - 1;
      counts[(int)bin] = counts[(int)bin] + 1;
    }
  }

  // ---- 3. mode bin -> noise floor -------------------------------------
  ap_uint<16> best_count = 0;
  int best_bin = 0;
  for (int k = 0; k < kHistBins; ++k) {
#pragma HLS PIPELINE II = 1
    if (counts[k] > best_count) {
      best_count = counts[k];
      best_bin = k;
    }
  }

  // Centre of the mode bin = (best_bin + 0.5) * hi / kHistBins.
  ap_uint<64> floor_p =
      ((ap_uint<64>)(2 * best_bin + 1) * hi) / (2 * kHistBins);
  if (best_count == 0)
    floor_p = hi; // MATLAB fallback when the histogram is empty

  // ---- 4. threshold + local maximum -----------------------------------
  ap_uint<128> threshold = (ap_uint<128>)noise_factor * (ap_uint<128>)floor_p;

  // Build the mask in 32-bit words.  Each new decision is shifted into a
  // small 32-bit shift register and stored once per word, avoiding a
  // runtime-indexed write into a 2048-bit register and keeping the wide
  // mask value out of the pipelined loop-carried path.
  constexpr int kMaskWords = kRangeBins / 32;
  ap_uint<32> mask_words[kMaskWords];
  ap_uint<32> cur_word = 0;

  for (int k = 0; k < kRangeBins; ++k) {
#pragma HLS PIPELINE II = 1
    ap_uint<64> p = (ap_uint<64>)powers[k];

    ap_uint<64> local_max = p;
    if (kMaskHalfWidth) {
      if (k > 0) {
        ap_uint<64> q = (ap_uint<64>)powers[k - 1];
        if (q > local_max)
          local_max = q;
      }
      if (k + 1 < kRangeBins) {
        ap_uint<64> q = (ap_uint<64>)powers[k + 1];
        if (q > local_max)
          local_max = q;
      }
    }

    bool keep = !zero_spectrum && ((ap_uint<128>)p > threshold) &&
                (p >= local_max);

    cur_word >>= 1;
    cur_word[31] = keep;
    if ((k & 31) == 31)
      mask_words[k >> 5] = cur_word;
  }

  // Assemble the word array into the 2048-bit return value with constant
  // slices (pure wiring after unrolling).
  for (int w = 0; w < kMaskWords; ++w) {
#pragma HLS UNROLL
    mask.range(w * 32 + 31, w * 32) = mask_words[w];
  }

  return mask;
}

/* Feed the AngleFFTComponent with range bins that need angle FFTs.
 *
 * Walks the bins in ascending order and, at each bin that is set, emits the
 * UP item first and then the DOWN item.  DOWN work carries bit 15; 0xFFFF
 * terminates the stream. */
void anglefft_chooser(ap_uint<2048> up_mask,
                      ap_uint<2048> down_mask,
                      hls::stream<ap_uint<16>> &out_u16) {
  for (int k = 0; k < kRangeBins; ++k) {
#pragma HLS PIPELINE II = 1
    if (up_mask[k])
      out_u16.write((ap_uint<16>)k);
    if (down_mask[k])
      out_u16.write(((ap_uint<16>)k | (ap_uint<16>)0x8000));
  }

  out_u16.write((ap_uint<16>)0xFFFF);
}

/* Pair picker: for every CW peak, walk its Doppler diagonal and emit every
 * UP/DOWN pair whose raw range bins are both set in the peak masks.
 *
 * Masks are in raw, unshifted FFT bin order:
 *   0                 = DC / zero frequency
 *   1 .. 1023         = positive beat frequencies
 *   1024              = Nyquist
 *   1025 .. 2047      = negative beat frequencies
 *
 * The CW peak at raw bin b selects diagonal d = kDopplerDiagonal[b].  The
 * first (i, j) cell on that diagonal is stored in kDopplerDiagonalFirstCell
 * in the positive beat-bin grid 0..1023, where:
 *   i = UP positive beat bin   -> raw UP bin   = i
 *   j = DOWN positive beat bin -> raw DOWN bin = (j == 0 ? 0 : 2048 - j)
 *
 * Cells on a diagonal are visited by adding 1 to both i and j, stopping at
 * the Nyquist bin (i == 1024 or j == 1024).  Each valid pair is sent to all
 * three cost paths in the same order, followed by the end sentinel.
 */
void pair_picker(ap_uint<2048> up_mask,
                 ap_uint<2048> down_mask,
                 ap_uint<2048> cw_mask,
                 hls::stream<Pair> &pair_out0,
                 hls::stream<Pair> &pair_out1,
                 hls::stream<Pair> &pair_out2) {
  constexpr int kPositiveBins = kRangeBins / 2; // 0..1023, below Nyquist

  for (int cw_bin = 0; cw_bin < kRangeBins; ++cw_bin) {
    if (!cw_mask[cw_bin])
      continue;

    int i = kDopplerDiagonalFirstCell[cw_bin][0];
    int j = kDopplerDiagonalFirstCell[cw_bin][1];

    // Empty diagonal (d = -1024, raw CW bin 1024 / Nyquist): nothing to walk.
    if (i < 0 || j < 0)
      continue;

    for (; i < kPositiveBins && j < kPositiveBins; ++i, ++j) {
      int up_raw   = i;
      int down_raw = (j == 0) ? 0 : (kRangeBins - j);

      if (up_mask[up_raw] && down_mask[down_raw]) {
        Pair p;
        p.up   = (ap_uint<16>)up_raw;
        p.down = (ap_uint<16>)down_raw;
        pair_out0.write(p);
        pair_out1.write(p);
        pair_out2.write(p);
      }
    }
  }

  Pair end;
  end.up   = kPairEnd;
  end.down = kPairEnd;
  pair_out0.write(end);
  pair_out1.write(end);
  pair_out2.write(end);
}
