#ifndef THUPPA_SINK_H
#define THUPPA_SINK_H

#include <ap_int.h>
#include <hls_stream.h>

/* AXIS -> DDR capture consumer used by the VEK280 system link.
 *
 * mm layout (32-bit words, see common/thuppa_protocol.h):
 *   [0 .. 4*kWordsPerSegment)  range debug captures:
 *                              UP(primary), CW(primary), CW(duplicate),
 *                              DOWN(primary)
 *   [kSinkResponseOffset ..)   AngleFFT response_out words
 *
 * The four RangeFFT result streams are drained in the same beat order the
 * RangeFFT receivers produce them (CW primary before CW duplicate) so the
 * link cannot deadlock on small stream FIFOs.  The response_out stream is
 * drained afterwards for exactly response_words words.
 */
void thuppa_sink(ap_uint<32> *mm,
                 hls::stream<ap_uint<32>> &in_range_up,
                 hls::stream<ap_uint<32>> &in_range_cw0,
                 hls::stream<ap_uint<32>> &in_range_cw1,
                 hls::stream<ap_uint<32>> &in_range_down,
                 hls::stream<ap_uint<32>> &in_response,
                 unsigned int response_words);

#endif /* THUPPA_SINK_H */
