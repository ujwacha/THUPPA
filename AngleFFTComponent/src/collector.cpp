#include "main.h"

// Complex 16-bit sample <-> packed 32-bit PLIO word (real low 16, imag high 16).
static inline cint16 bits_to_cint16(ap_uint<32> bits) {
  cint16 c;
  c.real((ap_int<16>)(short)bits.range(15, 0));
  c.imag((ap_int<16>)(short)bits.range(31, 16));
  return c;
}

/* -------------------------------------------------------------------------
 * collector: gather the range-FFT results for the angle-FFT stage.
 *
 * The range FFT produces one 2048-point spectrum per RX channel, channel by
 * channel: stream position = channel * 2048 + range_bin.  An angle FFT needs
 * the 128 channels for one range bin, so transpose into a bin-major buffer:
 *
 *   buffer_up[range_bin * 128 + channel]     (UP range FFT)
 *   buffer_down[range_bin * 128 + channel]   (DOWN range FFT)
 *
 * Each 2048-bin row now holds 2048 contiguous 128-sample angle-FFT frames.
 * in_u32_00 carries the UP words and in_u32_01 the DOWN words; each 32-bit
 * word is one cint16 sample (real [15:0], imag [31:16]).
 * ---------------------------------------------------------------------- */
void collector(hls::stream<ap_uint<32>> &in_u32_00,
               hls::stream<ap_uint<32>> &in_u32_01,
               cint16* buffer_up,
               cint16* buffer_down) {
  constexpr int kAngleChannels  = kAngleFftLen;                 // 128
  constexpr int kBeatsPerRange  = kRangeBins / kCint16PerBeat;  // 512

  // 128 channels, each arriving as 2048 range bins (512 beats of 4 samples).
  for (int ch = 0; ch < kAngleChannels; ch++) {
    for (int jj = 0; jj < kBeatsPerRange; jj++) {
#pragma HLS PIPELINE II = 1
      ap_uint<32> up0 = in_u32_00.read();
      ap_uint<32> up1 = in_u32_00.read();
      ap_uint<32> up2 = in_u32_00.read();
      ap_uint<32> up3 = in_u32_00.read();

      ap_uint<32> dn0 = in_u32_01.read();
      ap_uint<32> dn1 = in_u32_01.read();
      ap_uint<32> dn2 = in_u32_01.read();
      ap_uint<32> dn3 = in_u32_01.read();

      const int bin = jj * kCint16PerBeat;

      buffer_up[(bin + 0) * kAngleChannels + ch] = bits_to_cint16(up0);
      buffer_up[(bin + 1) * kAngleChannels + ch] = bits_to_cint16(up1);
      buffer_up[(bin + 2) * kAngleChannels + ch] = bits_to_cint16(up2);
      buffer_up[(bin + 3) * kAngleChannels + ch] = bits_to_cint16(up3);

      buffer_down[(bin + 0) * kAngleChannels + ch] = bits_to_cint16(dn0);
      buffer_down[(bin + 1) * kAngleChannels + ch] = bits_to_cint16(dn1);
      buffer_down[(bin + 2) * kAngleChannels + ch] = bits_to_cint16(dn2);
      buffer_down[(bin + 3) * kAngleChannels + ch] = bits_to_cint16(dn3);
    }
  }
}
