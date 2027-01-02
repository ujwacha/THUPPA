#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: AngleFFTComponent.
 *
 * Interface summary:
 *   2 x 32-bit AXIS inputs          in_u32_00 .. in_u32_01
 *   1 x AXI-MM master (32-bit)      mm
 *   1 x 16-bit AXIS input            valid_in (bit15 direction, [10:0] index)
 *   1 x packed 32-bit AXIS input    request_in
 *   1 x 32-bit AXIS output          response_out
 *   8 x 128-bit AXIS outputs        out_fft_00 .. out_fft_07 (to AIE FFTs)
 *   8 x 128-bit AXIS inputs         in_fft_00 .. in_fft_07 (from AIE FFTs)
 *   1 x AXI-Lite control interface  control bundle
 * ---------------------------------------------------------------------- */

static inline ap_uint<32> wb_cint16_to_bits(cint16 c) {
  ap_uint<16> re = (ap_uint<16>)(ap_int<16>)c.real();
  ap_uint<16> im = (ap_uint<16>)(ap_int<16>)c.imag();
  return (ap_uint<32>(im) << 16) | ap_uint<32>(re);
}

static inline ap_uint<32> wb_mask_word(ap_uint<128> m, int w) {
  if (w == 0)
    return ap_uint<32>(m.range(31, 0));
  if (w == 1)
    return ap_uint<32>(m.range(63, 32));
  if (w == 2)
    return ap_uint<32>(m.range(95, 64));
  return ap_uint<32>(m.range(127, 96));
}

/* Write the working buffers out to mm in order (sizes from thuppa_protocol.h):
 *   buffer_up   : kAngleBufferLen words (real low16, imag high16)
 *   buffer_down : kAngleBufferLen words
 *   mask_up     : kMaskWordsPerDir words (4 words per range row, low first)
 *   mask_down   : kMaskWordsPerDir words (4 words per range row, low first)
 */
void writeback(ap_uint<32>* mm,
               cint16* buffer_up,
               cint16* buffer_down,
               ap_uint<128>* mask_up,
               ap_uint<128>* mask_down) {
  int offset = 0;

  for (int i = 0; i < kAngleBufferLen; i++) {
#pragma HLS PIPELINE II = 1
    mm[offset + i] = wb_cint16_to_bits(buffer_up[i]);
  }
  offset += kAngleBufferLen;

  for (int i = 0; i < kAngleBufferLen; i++) {
#pragma HLS PIPELINE II = 1
    mm[offset + i] = wb_cint16_to_bits(buffer_down[i]);
  }
  offset += kAngleBufferLen;

  constexpr int kMaskWords = kRangeBins * thuppa::kMaskWordsPerRow;
  for (int i = 0; i < kMaskWords; i++) {
#pragma HLS PIPELINE II = 1
    ap_uint<128> m = mask_up[i >> 2];
    mm[offset + i] = wb_mask_word(m, i & 3);
  }
  offset += kMaskWords;

  for (int i = 0; i < kMaskWords; i++) {
#pragma HLS PIPELINE II = 1
    ap_uint<128> m = mask_down[i >> 2];
    mm[offset + i] = wb_mask_word(m, i & 3);
  }
}

void angle_fft_kernel(hls::stream<ap_uint<32>> &in_u32_00,
                      hls::stream<ap_uint<32>> &in_u32_01,
                      ap_uint<32> *mm,
                      hls::stream<ap_uint<16>> &valid_in,
                      hls::stream<ap_uint<32>> &request_in,
                      hls::stream<ap_uint<32>> &response_out,
                      hls::stream<ap_uint<128>> &out_fft_00,
                      hls::stream<ap_uint<128>> &out_fft_01,
                      hls::stream<ap_uint<128>> &out_fft_02,
                      hls::stream<ap_uint<128>> &out_fft_03,
                      hls::stream<ap_uint<128>> &out_fft_04,
                      hls::stream<ap_uint<128>> &out_fft_05,
                      hls::stream<ap_uint<128>> &out_fft_06,
                      hls::stream<ap_uint<128>> &out_fft_07,
                      hls::stream<ap_uint<128>> &in_fft_00,
                      hls::stream<ap_uint<128>> &in_fft_01,
                      hls::stream<ap_uint<128>> &in_fft_02,
                      hls::stream<ap_uint<128>> &in_fft_03,
                      hls::stream<ap_uint<128>> &in_fft_04,
                      hls::stream<ap_uint<128>> &in_fft_05,
                      hls::stream<ap_uint<128>> &in_fft_06,
                      hls::stream<ap_uint<128>> &in_fft_07) {

  /* --- AXI-MM master for the 32-bit memory-mapped buffer ------------- */
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem depth = \
    thuppa::kAngleWritebackWords max_widen_bitwidth = 32
#pragma HLS INTERFACE s_axilite port = mm bundle = control

  /* --- 32-bit AXIS input streams -------------------------------------- */
#pragma HLS INTERFACE axis port = in_u32_00
#pragma HLS INTERFACE axis port = in_u32_01

  /* --- 16-bit AXIS valid input stream -------------------------------- */
#pragma HLS INTERFACE axis port = valid_in

  /* --- 32-bit AXIS request input / response output -------------------- */
#pragma HLS INTERFACE axis port = request_in
#pragma HLS INTERFACE axis port = response_out

  /* --- 128-bit AXIS outputs to the 8 angle FFTs ----------------------- */
#pragma HLS INTERFACE axis port = out_fft_00
#pragma HLS INTERFACE axis port = out_fft_01
#pragma HLS INTERFACE axis port = out_fft_02
#pragma HLS INTERFACE axis port = out_fft_03
#pragma HLS INTERFACE axis port = out_fft_04
#pragma HLS INTERFACE axis port = out_fft_05
#pragma HLS INTERFACE axis port = out_fft_06
#pragma HLS INTERFACE axis port = out_fft_07

  /* --- 128-bit AXIS inputs from the 8 angle FFTs ---------------------- */
#pragma HLS INTERFACE axis port = in_fft_00
#pragma HLS INTERFACE axis port = in_fft_01
#pragma HLS INTERFACE axis port = in_fft_02
#pragma HLS INTERFACE axis port = in_fft_03
#pragma HLS INTERFACE axis port = in_fft_04
#pragma HLS INTERFACE axis port = in_fft_05
#pragma HLS INTERFACE axis port = in_fft_06
#pragma HLS INTERFACE axis port = in_fft_07

  /* --- AXI-Lite control (ap_start / ap_done / ap_idle) ---------------- */
#pragma HLS INTERFACE s_axilite port = return bundle = control

  /* --- Working storage owned by kernel --------------------------------- */
  // One kAngleFftLen-sample angle-FFT row per range bin, for UP and DOWN.
  static cint16 buffer_up[kAngleBufferLen];
  static cint16 buffer_down[kAngleBufferLen];
  // One keep mask per range bin (4 x 32-bit words).
  static ap_uint<128> mask_up[kRangeBins];
  static ap_uint<128> mask_down[kRangeBins];

  // Run the three stages sequentially: the collector must fill the angle
  // buffers before the FFT controllers read them, and the FFT stage must
  // finish writing the results before the communicator serves requests.
  // (Parallelism lives inside fft_manager() and fft(), which use DATAFLOW.)

  // 1. Collect the range-FFT streams into contiguous 128-sample angle rows.
  collector(in_u32_00, in_u32_01, buffer_up, buffer_down);

  // 2. Run the two fft controllers and eight angle FFTs over those rows.
  fft_manager(buffer_up, buffer_down, mask_up, mask_down, valid_in,
              out_fft_00, out_fft_01, out_fft_02, out_fft_03,
              out_fft_04, out_fft_05, out_fft_06, out_fft_07,
              in_fft_00, in_fft_01, in_fft_02, in_fft_03,
              in_fft_04, in_fft_05, in_fft_06, in_fft_07);

  // 3. Serve host requests from the buffered angle data and masks.
  communicator(buffer_up, buffer_down, mask_up, mask_down,
               request_in, response_out);

  // 4. Write the final buffers and masks back to memory, then finish.
  writeback(mm, buffer_up, buffer_down, mask_up, mask_down);
}
