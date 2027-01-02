#ifndef THUPPA_SOURCE_H
#define THUPPA_SOURCE_H

#include <ap_int.h>
#include <hls_stream.h>

/* DDR -> AXIS producer used by the VEK280 system link.
 *
 * mm layout (32-bit words, see common/thuppa_protocol.h):
 *   [0 .. kWordsPerSegment)              raw UP cint16 words
 *   [kSrcRawCwOffset .. +kWordsPerSegment)   raw CW cint16 words
 *   [kSrcRawDownOffset .. +kWordsPerSegment) raw DOWN cint16 words
 *
 * For the 32x32 configuration kWordsPerSegment is 1024 words and the source
 * BO spans kSrcBufSize = 3072 words (12288 bytes).  The three raw beat
 * streams are written in lockstep so the three independent RangeFFT
 * dataflows advance together.
 */
void thuppa_source(ap_uint<32> *mm, hls::stream<ap_uint<32>> &out_beat_00,
                   hls::stream<ap_uint<32>> &out_beat_01,
                   hls::stream<ap_uint<32>> &out_beat_02);

#endif /* THUPPA_SOURCE_H */
