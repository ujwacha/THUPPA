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
ap_uint<kRangeBins> mask_generator(ap_uint<32> *powers,
                             ap_uint<32> noise_factor) {
  ap_uint<kRangeBins> mask = 0;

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
#pragma HLS PIPELINE II = 1
    counts[k] = 0;
  }

  for (int i = 0; i < kRangeBins; ++i) {
#pragma HLS PIPELINE off
    const ap_uint<32> p32 = powers[i];
    const ap_uint<64> p = (ap_uint<64>)p32;
    if (!zero_spectrum && p <= hi) {
      // bin = floor(p * kHistBins / hi), clamped to kHistBins-1.
      // Because p <= hi, the quotient is at most kHistBins (100), so it
      // fits in 7 bits.  Compute it with seven restoring-division steps
      // using a 41-bit datapath instead of a wide variable divider; this
      // removes the divider from the mask_generator timing path.
      ap_uint<39> rem =
          (ap_uint<39>)p32 * (ap_uint<7>)(ap_uint<7>)kHistBins;
      ap_uint<41> trial = ((ap_uint<41>)hi) << 6;
      ap_uint<7> bin = 0;
      for (int b = 6; b >= 0; --b) {
#pragma HLS PIPELINE off
        bin = (ap_uint<7>)(bin << 1);
        if (rem >= trial) {
          rem = (ap_uint<39>)(rem - (ap_uint<39>)trial);
          bin = (ap_uint<7>)(bin | 1u);
        }
        trial = (ap_uint<41>)(trial >> 1);
      }
      if (bin >= (ap_uint<7>)kHistBins)
        bin = (ap_uint<7>)(kHistBins - 1);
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

  // Centre of the mode bin = ((best_bin + 0.5) * hi) / kHistBins.
  // hi < 2^34 and (2*best_bin+1) < 2^8, so the product fits in 42 bits.
  // Divide by constant 200 with a narrow restoring divider (9-bit remainder)
  // instead of a 64-bit multiply coupled to a wide divider.
  const ap_uint<34> hi34 = (ap_uint<34>)hi;
  const ap_uint<8> factor = (ap_uint<8>)(2 * best_bin + 1);
  ap_uint<42> dividend = factor * hi34;
  ap_uint<9> div_rem = 0;
  ap_uint<42> quotient = 0;
  for (int i = 0; i < 42; ++i) {
#pragma HLS PIPELINE II = 1
    div_rem = (ap_uint<9>)((div_rem << 1) | ap_uint<9>(dividend[41]));
    dividend = (ap_uint<42>)(dividend << 1);
    quotient = (ap_uint<42>)(quotient << 1);
    if (div_rem >= (ap_uint<9>)(2 * kHistBins)) {
      div_rem = (ap_uint<9>)(div_rem - (ap_uint<9>)(2 * kHistBins));
      quotient[0] = 1;
    }
  }
  ap_uint<64> floor_p = (ap_uint<64>)quotient;
  if (best_count == 0)
    floor_p = hi; // MATLAB fallback when the histogram is empty
  // Keep the noise floor at least 1 LSB so a mode bin 0 center truncating to
  // zero cannot turn the threshold into zero.
  if (floor_p == 0)
    floor_p = 1;

  // ---- 4. threshold + local maximum -----------------------------------
  // Keep the threshold multiplier at the actual operand widths (32 x 34)
  // rather than widening both sides to 128 bits.
  const ap_uint<34> floor34 = (ap_uint<34>)floor_p;
  const ap_uint<66> threshold = noise_factor * floor34;

  // Build the mask as a 2048-bit right-shifting register.  Bit 2047 is
  // filled with each new decision and everything shifts down, so after
  // k=0..2047 bit k holds keep(k).  This avoids the wide RAM read/address
  // mux on the mask_words array (which was the mask_generator critical path).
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

    bool keep = !zero_spectrum && ((ap_uint<66>)p > threshold) &&
                (p >= local_max);

    mask = (ap_uint<kRangeBins>)(mask >> 1);
    mask[2047] = keep;
  }

  return mask;
}

/* Feed the AngleFFTComponent with range bins that need angle FFTs.
 *
 * Walks the bins in ascending order and, at each bin that is set, emits the
 * UP item first and then the DOWN item.  DOWN work carries bit 15; 0xFFFF
 * terminates the stream. */
void anglefft_chooser(ap_uint<kRangeBins> up_mask,
                      ap_uint<kRangeBins> down_mask,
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
void pair_picker(ap_uint<kRangeBins> up_mask,
                 ap_uint<kRangeBins> down_mask,
                 ap_uint<kRangeBins> cw_mask,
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
