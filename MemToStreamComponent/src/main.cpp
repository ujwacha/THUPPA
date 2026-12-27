#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: MemToStreamComponent.
 *
 * Reads one full frame of interleaved UP/CW/DOWN range samples from the
 * AXI-MM buffer and emits each chirp segment on its own 32-bit AXIS stream
 * for RangeFFTComponent.  The order written to each stream is channel-major
 * (RX 0 bins 0..2047, then RX 1 bins 0..2047, ...), which matches the order
 * RangeFFTComponent::tx() expects.
 * ---------------------------------------------------------------------- */

void mem_to_stream_kernel(ap_uint<32> *mm,
            hls::stream<ap_uint<32>> &out_u32_00,
            hls::stream<ap_uint<32>> &out_u32_01,
            hls::stream<ap_uint<32>> &out_u32_02) {

  /* --- AXI-MM master for the 32-bit memory-mapped input block -------- */
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem
#pragma HLS INTERFACE s_axilite port = mm bundle = control

  /* --- 32-bit AXIS outputs to RangeFFTComponent ---------------------- */
#pragma HLS INTERFACE axis port = out_u32_00
#pragma HLS INTERFACE axis port = out_u32_01
#pragma HLS INTERFACE axis port = out_u32_02

  /* --- AXI-Lite control (ap_start / ap_done / ap_idle) ---------------- */
#pragma HLS INTERFACE s_axilite port = return bundle = control

  int addr = 0;
  for (int rx = 0; rx < kMemChannels; rx++) {
#pragma HLS LOOP_TRIPCOUNT min = kMemChannels max = kMemChannels
    for (int bin = 0; bin < kMemRangeBins; bin++) {
#pragma HLS LOOP_TRIPCOUNT min = kMemRangeBins max = kMemRangeBins
#pragma HLS PIPELINE II = 1
      // One bin across the three segments, in UP/CW/DOWN order.
      ap_uint<32> up = mm[addr + 0];
      ap_uint<32> cw = mm[addr + 1];
      ap_uint<32> down = mm[addr + 2];
      addr += kMemSegments;

      out_u32_00.write(up);
      out_u32_01.write(cw);
      out_u32_02.write(down);
    }
  }
}
