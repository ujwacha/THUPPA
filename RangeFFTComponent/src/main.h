#ifndef RANGE_FFT_COMPONENT_MAIN_H
#define RANGE_FFT_COMPONENT_MAIN_H

#include "../../common/thuppa_config.h"
#include "../../common/complex-math.h"
#include "../../common/hamming.h"
#include <ap_int.h>
#include <hls_stream.h>

/* -------------------------------------------------------------------------
 * RangeFFTComponent -- top-level HLS kernel boilerplate.
 *
 * Port groups (in declaration order):
 *   3 x hls::stream<ap_uint<32>>   in_beat_*   raw beat samples from the PL
 *   3 x hls::stream<ap_uint<128>>  out_fft_*   128-bit beats to the AIE FFTs
 *   3 x hls::stream<ap_uint<128>>  in_fft_*    128-bit beats from the AIE FFTs
 *   6 x hls::stream<ap_uint<32>>   out_*      32-bit result streams
 *
 * The three channels are intended for the UP / CW / DOWN segments of one
 * trapezoidal cycle; each segment gets one 128-bit input stream, one 128-bit
 * output stream and two 32-bit result streams.
 * ---------------------------------------------------------------------- */

/* One range FFT frame is 2048 complex samples.  The AIE PLIO is 128 bits
 * wide, i.e. four cint16 values per beat:
 *   bits [31:0]   = sample 0 (real [15:0], imag [31:16])
 *   bits [63:32]  = sample 1
 *   bits [95:64]  = sample 2
 *   bits [127:96] = sample 3
 */
constexpr int kRangeFftLen = thuppa_cfg::kNfft;
constexpr int kCint16PerBeat = 4;
constexpr int kBeatsPerSegment = kRangeFftLen / kCint16PerBeat; // 8
constexpr int kTotalRxElements = thuppa_cfg::kAngleFftLen;

void singlefft(hls::stream<ap_uint<32>> &in_beat_00,
               hls::stream<ap_uint<128>> &out_fft_00,
               hls::stream<ap_uint<128>> &in_fft_00,
               hls::stream<ap_uint<32>> &out_00,
               hls::stream<ap_uint<32>> &out_01);

void tx(hls::stream<ap_uint<32>> &in_beat_00,
        hls::stream<ap_uint<128>> &out_fft_00);

void rx(hls::stream<ap_uint<128>> &in_fft_00, hls::stream<ap_uint<32>> &out_00,
        hls::stream<ap_uint<32>> &out_01);

void rx_single(hls::stream<ap_uint<128>> &in_fft_00,
               hls::stream<ap_uint<32>> &out_00);

void singlefft_cw(hls::stream<ap_uint<32>> &in_beat_00,
                  hls::stream<ap_uint<128>> &out_fft_00,
                  hls::stream<ap_uint<128>> &in_fft_00,
                  hls::stream<ap_uint<32>> &out_00);

void range_fft_kernel(
    hls::stream<ap_uint<32>> &in_beat_00, hls::stream<ap_uint<32>> &in_beat_01,
    hls::stream<ap_uint<32>> &in_beat_02, hls::stream<ap_uint<128>> &out_fft_00,
    hls::stream<ap_uint<128>> &out_fft_01,
    hls::stream<ap_uint<128>> &out_fft_02, hls::stream<ap_uint<128>> &in_fft_00,
    hls::stream<ap_uint<128>> &in_fft_01, hls::stream<ap_uint<128>> &in_fft_02,
    hls::stream<ap_uint<32>> &out_00, hls::stream<ap_uint<32>> &out_01,
    hls::stream<ap_uint<32>> &out_02,/*  hls::stream<ap_uint<32>> &out_03, */
    hls::stream<ap_uint<32>> &out_04, hls::stream<ap_uint<32>> &out_05);

#endif /* RANGE_FFT_COMPONENT_MAIN_H */
