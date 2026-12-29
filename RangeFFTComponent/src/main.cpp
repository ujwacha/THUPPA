#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: RangeFFTComponent.
 *
 * Stream map (see main.h for the grouping):
 *
 *   in_beat_00 / in_beat_01 / in_beat_02   -- 32-bit beat samples in
 *   out_fft_00 / out_fft_01 / out_fft_02   -- 128-bit beats to the AIE
 *   in_fft_00  / in_fft_01  / in_fft_02    -- 128-bit beats from the AIE
 *   out_00/01, out_02/03, out_04/05        -- 32-bit results out
 *
 * All stream ports are AXIS.  The only AXI-Lite interface is the control
 * bundle, which supplies ap_start/ap_done/ap_idle so the PS can start and
 * poll the kernel.
 * ---------------------------------------------------------------------- */

void singlefft(hls::stream<ap_uint<32>> &in_beat_00,
               hls::stream<ap_uint<128>> &out_fft_00,
               hls::stream<ap_uint<128>> &in_fft_00,
               hls::stream<ap_uint<32>> &out_00,
               hls::stream<ap_uint<32>> &out_01) {
#pragma HLS DATAFLOW
  tx(in_beat_00, out_fft_00);
  rx(in_fft_00, out_00, out_01);
}

void tx(hls::stream<ap_uint<32>> &in_beat_00,
        hls::stream<ap_uint<128>> &out_fft_00) {
  for (int ii = 0; ii < kTotalRxElements; ii++) {
    // send them to AIE by packing 4 of them, that's all we need to do
    for (int jj = 0; jj < kBeatsPerSegment; jj++) {

      cint16 unit0 = in_beat_00.read();
      cint16 unit1 = in_beat_00.read();
      cint16 unit2 = in_beat_00.read();
      cint16 unit3 = in_beat_00.read();

      // Window coefficients
      cint16 w_0 = hamming_window_2048[jj * 4];
      cint16 w_1 = hamming_window_2048[jj * 4 + 1];
      cint16 w_2 = hamming_window_2048[jj * 4 + 2];
      cint16 w_3 = hamming_window_2048[jj * 4 + 3];

      // Complex multiply (operator * overloaded)
      ap_uint<32> y_0 = unit0 * w_0;
      ap_uint<32> y_1 = unit1 * w_1;
      ap_uint<32> y_2 = unit2 * w_2;
      ap_uint<32> y_3 = unit3 * w_3;

      // AIE 128-bit PLIO packs the first cint16 sample in the LOWEST bits
      // (UG1076, "TXT File Format"): lane0=[31:0], lane1=[63:32],
      // lane2=[95:64], lane3=[127:96].  Each 32-bit lane is one cint16:
      // real in bits [15:0], imag in bits [31:16].
      ap_uint<128> tosend = 0;
      tosend |= ap_uint<128>(y_0);
      tosend |= ap_uint<128>(y_1) << 32;
      tosend |= ap_uint<128>(y_2) << 64;
      tosend |= ap_uint<128>(y_3) << 96;

      out_fft_00.write(tosend);
    }
  }
}

// receive the 128-bit FFT beats and unpack each into four 32-bit words,
// sending the words to both output streams
void rx(hls::stream<ap_uint<128>> &in_fft_00, hls::stream<ap_uint<32>> &out_00,
        hls::stream<ap_uint<32>> &out_01) {
  for (int ii = 0; ii < kTotalRxElements; ii++) {
    for (int jj = 0; jj < kBeatsPerSegment; jj++) {
      ap_uint<128> beat = in_fft_00.read();

      // Unpack AIE lanes in the same little-endian order: the first sample
      // of the beat is in [31:0], the last sample is in [127:96].
      ap_uint<32> unit0 = beat.range(31, 0);
      ap_uint<32> unit1 = beat.range(63, 32);
      ap_uint<32> unit2 = beat.range(95, 64);
      ap_uint<32> unit3 = beat.range(127, 96);

      out_00.write(unit0);
      out_00.write(unit1);
      out_00.write(unit2);
      out_00.write(unit3);

      out_01.write(unit0);
      out_01.write(unit1);
      out_01.write(unit2);
      out_01.write(unit3);
    }
  }
}

void rx_single(hls::stream<ap_uint<128>> &in_fft_00,
               hls::stream<ap_uint<32>> &out_00) {
  for (int ii = 0; ii < kTotalRxElements; ii++) {
    for (int jj = 0; jj < kBeatsPerSegment; jj++) {
      ap_uint<128> beat = in_fft_00.read();
      out_00.write(beat.range(31, 0));
      out_00.write(beat.range(63, 32));
      out_00.write(beat.range(95, 64));
      out_00.write(beat.range(127, 96));
    }
  }
}

void singlefft_cw(hls::stream<ap_uint<32>> &in_beat_00,
                  hls::stream<ap_uint<128>> &out_fft_00,
                  hls::stream<ap_uint<128>> &in_fft_00,
                  hls::stream<ap_uint<32>> &out_00) {
#pragma HLS DATAFLOW
  tx(in_beat_00, out_fft_00);
  rx_single(in_fft_00, out_00);
}

void range_fft_kernel(
    hls::stream<ap_uint<32>> &in_beat_00, hls::stream<ap_uint<32>> &in_beat_01,
    hls::stream<ap_uint<32>> &in_beat_02, hls::stream<ap_uint<128>> &out_fft_00,
    hls::stream<ap_uint<128>> &out_fft_01,
    hls::stream<ap_uint<128>> &out_fft_02, hls::stream<ap_uint<128>> &in_fft_00,
    hls::stream<ap_uint<128>> &in_fft_01, hls::stream<ap_uint<128>> &in_fft_02,
    hls::stream<ap_uint<32>> &out_00, hls::stream<ap_uint<32>> &out_01,
    hls::stream<ap_uint<32>> &out_02, /* hls::stream<ap_uint<32>> &out_03, */
    hls::stream<ap_uint<32>> &out_04, hls::stream<ap_uint<32>> &out_05) {

  /* --- 32-bit beat inputs ----------------------------------------------- */
#pragma HLS INTERFACE axis port = in_beat_00
#pragma HLS INTERFACE axis port = in_beat_01
#pragma HLS INTERFACE axis port = in_beat_02

  /* --- 128-bit streams to the AIE FFTs ---------------------------------- */
#pragma HLS INTERFACE axis port = out_fft_00
#pragma HLS INTERFACE axis port = out_fft_01
#pragma HLS INTERFACE axis port = out_fft_02

  /* --- 128-bit streams from the AIE FFTs -------------------------------- */
#pragma HLS INTERFACE axis port = in_fft_00
#pragma HLS INTERFACE axis port = in_fft_01
#pragma HLS INTERFACE axis port = in_fft_02

  /* --- 32-bit result streams -------------------------------------------- */
#pragma HLS INTERFACE axis port = out_00
#pragma HLS INTERFACE axis port = out_01
#pragma HLS INTERFACE axis port = out_02
// #pragma HLS INTERFACE axis port = out_03
#pragma HLS INTERFACE axis port = out_04
#pragma HLS INTERFACE axis port = out_05

  /* --- AXI-Lite control (ap_start / ap_done / ap_idle) ------------------ */
#pragma HLS INTERFACE s_axilite port = return bundle = control

#pragma HLS DATAFLOW
  // up chirp
  singlefft(in_beat_00, out_fft_00, in_fft_00, out_00, out_01);
  // cw
  singlefft_cw(in_beat_01, out_fft_01, in_fft_01, out_02);
  // down chirp
  singlefft(in_beat_02, out_fft_02, in_fft_02, out_04, out_05);
}
