#include "thuppa_source.h"
#include "../../common/thuppa_protocol.h"

void thuppa_source(ap_uint<32> *mm,
                   hls::stream<ap_uint<32>> &out_beat_00,
                   hls::stream<ap_uint<32>> &out_beat_01,
                   hls::stream<ap_uint<32>> &out_beat_02,
                   hls::stream<ap_uint<16>> &out_valid,
                   hls::stream<ap_uint<32>> &out_request,
                   unsigned int num_valid_items,
                   unsigned int num_request_words) {
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem depth = 794624
#pragma HLS INTERFACE s_axilite port = mm bundle = control
#pragma HLS INTERFACE axis port = out_beat_00
#pragma HLS INTERFACE axis port = out_beat_01
#pragma HLS INTERFACE axis port = out_beat_02
#pragma HLS INTERFACE axis port = out_valid
#pragma HLS INTERFACE axis port = out_request
#pragma HLS INTERFACE s_axilite port = num_valid_items bundle = control
#pragma HLS INTERFACE s_axilite port = num_request_words bundle = control
#pragma HLS INTERFACE s_axilite port = return bundle = control

  // Lockstep raw frame replay: each iteration feeds all three RangeFFT
  // channels, so no channel can run ahead and block the others.
  for (unsigned int i = 0; i < thuppa::kWordsPerSegment; ++i) {
    out_beat_00.write(mm[thuppa::kSrcRawUpOffset + i]);
    out_beat_01.write(mm[thuppa::kSrcRawCwOffset + i]);
    out_beat_02.write(mm[thuppa::kSrcRawDownOffset + i]);
  }

  const unsigned int valid_count =
      (num_valid_items > thuppa::kMaxValidEntries)
          ? thuppa::kMaxValidEntries
          : num_valid_items;
  for (unsigned int i = 0; i < valid_count; ++i) {
    ap_uint<32> word = mm[thuppa::kSrcValidOffset + i];
    out_valid.write(ap_uint<16>(word.range(15, 0)));
  }
  out_valid.write(ap_uint<16>(thuppa::kValidEnd));

  const unsigned int request_count =
      (num_request_words > thuppa::kMaxRequestWords)
          ? thuppa::kMaxRequestWords
          : num_request_words;
  for (unsigned int i = 0; i < request_count; ++i) {
    out_request.write(mm[thuppa::kSrcRequestOffset + i]);
  }
}
