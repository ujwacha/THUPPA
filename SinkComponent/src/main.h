#ifndef SINK_COMPONENT_MAIN_H
#define SINK_COMPONENT_MAIN_H

#include <ap_int.h>
#include <hls_stream.h>

/* -------------------------------------------------------------------------
 * SinkComponent -- drains one unused RangeFFT output stream.
 *
 * Port groups:
 *   1 x hls::stream<ap_uint<32>>   in_stream   32-bit AXIS input
 *
 * RangeFFTComponent mirrors every result stream to two 32-bit AXIS outputs.
 * AngleFFTComponent consumes the UP and DOWN copies; one mirrored copy of one
 * segment is left unconnected.  If that stream is not drained, backpressure
 * from the unread output eventually stalls RangeFFTComponent.
 *
 * The sink reads exactly one full frame worth of words:
 *   128 RX channels x 2048 range samples = 262144 words
 * and then returns, allowing the AXI-Lite control interface to assert
 * ap_done for the host PS.
 * ---------------------------------------------------------------------- */

constexpr int kSinkChannels  = 128;  // RX channels per frame
constexpr int kSinkRangeLen  = 2048; // range samples (bins) per channel
constexpr int kSinkTotalWords = kSinkChannels * kSinkRangeLen; // 262144

void sink_kernel(hls::stream<ap_uint<32>> &in_stream);

#endif /* SINK_COMPONENT_MAIN_H */
