#include "thuppa_source.h"
#include "../../common/thuppa_protocol.h"

void thuppa_source(ap_uint<32> *mm, hls::stream<ap_uint<32>> &out_beat_00,
                   hls::stream<ap_uint<32>> &out_beat_01,
                   hls::stream<ap_uint<32>> &out_beat_02) {
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem depth =     \
    786432 max_widen_bitwidth = 32 max_read_burst_length =                     \
        16 num_read_outstanding = 1
#pragma HLS INTERFACE s_axilite port = mm bundle = control
#pragma HLS INTERFACE axis port = out_beat_00
#pragma HLS INTERFACE axis port = out_beat_01
#pragma HLS INTERFACE axis port = out_beat_02

  // Lockstep raw frame replay: each iteration feeds all three RangeFFT
  // channels, so no channel can run ahead and block the others.
  for (unsigned int i = 0; i < thuppa::kWordsPerSegment; ++i) {
#pragma HLS PIPELINE II = 3
    out_beat_00.write(mm[thuppa::kSrcRawUpOffset + i]);
    out_beat_01.write(mm[thuppa::kSrcRawCwOffset + i]);
    out_beat_02.write(mm[thuppa::kSrcRawDownOffset + i]);
  }
}
