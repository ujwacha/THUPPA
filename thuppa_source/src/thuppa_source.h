#ifndef THUPPA_SOURCE_H
#define THUPPA_SOURCE_H

#include <ap_int.h>
#include <hls_stream.h>

/* DDR -> AXIS producer used by the VEK280 system link.
 *
 * mm layout (32-bit words, see common/thuppa_protocol.h):
 *   [0 .. 3*kWordsPerSegment)  raw UP, CW, DOWN cint16 words
 *   [kSrcValidOffset ..)       valid_in work words (low 16 bits)
 *   [kSrcRequestOffset ..)     packed RequestIn words
 *
 * The three raw beat streams are written in lockstep so the three independent
 * RangeFFT dataflows advance together.  After the raw frame has been accepted
 * by RangeFFT, the kernel emits the valid_in list followed by 0xFFFF and then
 * emits the request words (including the final end request).
 */
void thuppa_source(ap_uint<32> *mm,
                   hls::stream<ap_uint<32>> &out_beat_00,
                   hls::stream<ap_uint<32>> &out_beat_01,
                   hls::stream<ap_uint<32>> &out_beat_02,
                   hls::stream<ap_uint<16>> &out_valid,
                   hls::stream<ap_uint<32>> &out_request,
                   unsigned int num_valid_items,
                   unsigned int num_request_words);

#endif /* THUPPA_SOURCE_H */
