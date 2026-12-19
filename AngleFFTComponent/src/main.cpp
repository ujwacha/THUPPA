#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: AngleFFTComponent.
 *
 * Interface summary:
 *   3 x 32-bit AXIS inputs          in_u32_00 .. in_u32_02
 *   1 x AXI-MM master (32-bit)      mm
 *   1 x 64-bit AXIS input           mask_in
 *   1 x 32-bit AXIS input           request_in
 *   1 x 32-bit AXIS output          response_out
 *   1 x AXI-Lite control interface  control bundle
 * ---------------------------------------------------------------------- */

void kernel(hls::stream<ap_uint<32>> &in_u32_00,
            hls::stream<ap_uint<32>> &in_u32_01,
            hls::stream<ap_uint<32>> &in_u32_02,
            ap_uint<32> *mm,
            hls::stream<ap_uint<64>> &mask_in,
            hls::stream<ap_uint<32>> &request_in,
            hls::stream<ap_uint<32>> &response_out) {

  /* --- AXI-MM master for the 32-bit memory-mapped buffer ------------- */
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem
#pragma HLS INTERFACE s_axilite port = mm bundle = control

  /* --- 32-bit AXIS input streams -------------------------------------- */
#pragma HLS INTERFACE axis port = in_u32_00
#pragma HLS INTERFACE axis port = in_u32_01
#pragma HLS INTERFACE axis port = in_u32_02

  /* --- 64-bit AXIS mask input stream ---------------------------------- */
#pragma HLS INTERFACE axis port = mask_in

  /* --- 32-bit AXIS request input / response output -------------------- */
#pragma HLS INTERFACE axis port = request_in
#pragma HLS INTERFACE axis port = response_out

  /* --- AXI-Lite control (ap_start / ap_done / ap_idle) ---------------- */
#pragma HLS INTERFACE s_axilite port = return bundle = control

#pragma HLS DATAFLOW

  /* TODO: angle-FFT processing stages. */
  (void)mm;
  (void)in_u32_00;
  (void)in_u32_01;
  (void)in_u32_02;
  (void)mask_in;
  (void)request_in;
  (void)response_out;
}
