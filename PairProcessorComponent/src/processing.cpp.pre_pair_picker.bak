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
 *   - 200-bin histogram spanning [0, 100*mean],
 *   - floor = centre of the most-populated bin,
 *   - threshold = noise_factor * floor,
 *   - keep a bin when it is strictly above the threshold and is the local
 *     maximum over +/- half_width bins (edges truncated).
 */
ap_uint<2048> mask_generator(ap_uint<32> *powers,
                             ap_uint<8> half_width,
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

  // All-zero spectrum: no bin can be above a positive threshold.
  if (hi == 0)
    return mask;

  // ---- 2. histogram over [0, hi] --------------------------------------
  ap_uint<16> counts[kHistBins];
  for (int k = 0; k < kHistBins; ++k) {
#pragma HLS UNROLL
    counts[k] = 0;
  }

  for (int i = 0; i < kRangeBins; ++i) {
    ap_uint<64> p = (ap_uint<64>)powers[i];
    if (p <= hi) {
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
  int hw = (int)half_width;

  for (int k = 0; k < kRangeBins; ++k) {
    ap_uint<64> p = (ap_uint<64>)powers[k];
    if ((ap_uint<128>)p <= threshold)
      continue;

    int lo = (k - hw < 0) ? 0 : k - hw;
    int hi_i = (k + hw >= kRangeBins) ? kRangeBins - 1 : k + hw;

    ap_uint<64> local_max = 0;
    for (int j = lo; j <= hi_i; ++j) {
      ap_uint<64> q = (ap_uint<64>)powers[j];
      if (q > local_max)
        local_max = q;
    }

    if (p >= local_max)
      mask[k] = 1;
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

/* -------------------------------------------------------------------------
 * TEMPORARY PLACEHOLDER
 *
 * pair_picker is not implemented yet.  This definition only keeps the kernel
 * linkable and makes the pair stream terminate immediately.
 * ---------------------------------------------------------------------- */

void pair_picker(ap_uint<2048> up_mask,
                 ap_uint<2048> down_mask,
                 ap_uint<2048> cw_mask,
                 hls::stream<Pair> &pair_out0,
                 hls::stream<Pair> &pair_out1,
                 hls::stream<Pair> &pair_out2) {
  (void)up_mask;
  (void)down_mask;
  (void)cw_mask;

  Pair end;
  end.up = kPairEnd;
  end.down = kPairEnd;
  pair_out0.write(end);
  pair_out1.write(end);
  pair_out2.write(end);
}
