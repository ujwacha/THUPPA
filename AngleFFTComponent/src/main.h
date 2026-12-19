#ifndef ANGLE_FFT_COMPONENT_MAIN_H
#define ANGLE_FFT_COMPONENT_MAIN_H

#include <ap_int.h>
#include <hls_stream.h>

/* -------------------------------------------------------------------------
 * AngleFFTComponent -- top-level HLS kernel boilerplate.
 *
 * Port groups:
 *   3 x hls::stream<ap_uint<32>>  in_u32_00..02   32-bit input streams
 *   1 x ap_uint<32> *mm                          AXI-MM base pointer
 *   1 x hls::stream<ap_uint<64>>  mask_in        64-bit input stream
 *   1 x hls::stream<ap_uint<32>>  request_in     32-bit input stream
 *   1 x hls::stream<ap_uint<32>>  response_out   32-bit output stream
 *
 * All streams are AXIS.  The AXI-MM master port is bundled as ``gmem`` and
 * its base address is programmed through the default AXI-Lite ``control``
 * bundle, which also carries ap_start / ap_done / ap_idle.
 *
 * The 8-stage AIE angle FFT group is 128-point (128 channels), with one
 * 128-bit PLIO carrying four cint16 samples per beat.
 * ---------------------------------------------------------------------- */

constexpr int kAngleFftLen     = 128;
constexpr int kCint16PerBeat   = 4;
constexpr int kPlioBits        = 128;
constexpr int kBeatsPerAngle   = kAngleFftLen / kCint16PerBeat; // 32

void kernel(hls::stream<ap_uint<32>> &in_u32_00,
            hls::stream<ap_uint<32>> &in_u32_01,
            hls::stream<ap_uint<32>> &in_u32_02,
            ap_uint<32> *mm,
            hls::stream<ap_uint<64>> &mask_in,
            hls::stream<ap_uint<32>> &request_in,
            hls::stream<ap_uint<32>> &response_out);

#endif /* ANGLE_FFT_COMPONENT_MAIN_H */
