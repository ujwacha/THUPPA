#include "thuppa_sink.h"
#include "../../common/thuppa_protocol.h"

void thuppa_sink(ap_uint<32> *mm,
                 hls::stream<ap_uint<32>> &in_range_up,
                 hls::stream<ap_uint<32>> &in_range_cw0,
                 hls::stream<ap_uint<32>> &in_range_cw1,
                 hls::stream<ap_uint<32>> &in_range_down,
                 hls::stream<ap_uint<32>> &in_response,
                 unsigned int response_words) {
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem depth = 1069056
#pragma HLS INTERFACE s_axilite port = mm bundle = control
#pragma HLS INTERFACE axis port = in_range_up
#pragma HLS INTERFACE axis port = in_range_cw0
#pragma HLS INTERFACE axis port = in_range_cw1
#pragma HLS INTERFACE axis port = in_range_down
#pragma HLS INTERFACE axis port = in_response
#pragma HLS INTERFACE s_axilite port = response_words bundle = control
#pragma HLS INTERFACE s_axilite port = return bundle = control

  // Each RangeFFT rx() emits four 32-bit words per 128-bit beat on its
  // primary output before writing the duplicate output.  Drain CW primary
  // words before CW duplicate words to match that production order.
  for (unsigned int beat = 0; beat < thuppa::kBeatsPerSegment *
                                          thuppa::kRxChannels;
       ++beat) {
    const unsigned int base = beat * thuppa::kCint16PerBeat;
    for (unsigned int w = 0; w < thuppa::kCint16PerBeat; ++w) {
      mm[thuppa::kSinkRangeCw0Offset + base + w] = in_range_cw0.read();
      mm[thuppa::kSinkRangeUpOffset + base + w] = in_range_up.read();
      mm[thuppa::kSinkRangeDownOffset + base + w] = in_range_down.read();
    }
    for (unsigned int w = 0; w < thuppa::kCint16PerBeat; ++w) {
      mm[thuppa::kSinkRangeCw1Offset + base + w] = in_range_cw1.read();
    }
  }

  const unsigned int response_count =
      (response_words > thuppa::kMaxResponseWords)
          ? thuppa::kMaxResponseWords
          : response_words;
  for (unsigned int i = 0; i < response_count; ++i) {
    mm[thuppa::kSinkResponseOffset + i] = in_response.read();
  }
}
