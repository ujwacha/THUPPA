#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: SinkComponent.
 *
 * Reads and discards exactly kSinkTotalWords 32-bit words from in_stream,
 * then returns.  The AXIS port carries the stream; the AXI-Lite control
 * bundle carries ap_start / ap_done / ap_idle so the host PS can start the
 * kernel and wait for completion.
 * ---------------------------------------------------------------------- */

void sink_kernel(hls::stream<ap_uint<32>> &in_stream) {
#pragma HLS INTERFACE axis port = in_stream
#pragma HLS INTERFACE s_axilite port = return bundle = control

  for (int ii = 0; ii < kSinkChannels; ii++) {
#pragma HLS LOOP_TRIPCOUNT min = kSinkChannels max = kSinkChannels
    for (int jj = 0; jj < kSinkRangeLen; jj++) {
#pragma HLS LOOP_TRIPCOUNT min = kSinkRangeLen max = kSinkRangeLen
#pragma HLS PIPELINE II = 1
      (void)in_stream.read();
    }
  }
}
