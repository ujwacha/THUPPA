// ---------------------------------------------------------------------------
// HLS C-simulation testbench for RangeFFTComponent.
//
// Verifies the HLS/AIE boundary independently of the AIE simulator:
//
//   1. tx() packs each group of four 32-bit cint16 words into one 128-bit
//      beat using the AIE PLIO lane order verified with x86sim:
//          lane 0 -> bits [31:0]    (first sample of the beat)
//          lane 1 -> bits [63:32]
//          lane 2 -> bits [95:64]
//          lane 3 -> bits [127:96]  (last sample of the beat)
//
//   2. rx() unpacks a 128-bit beat back into four 32-bit words in that same
//      lane order and mirrors the sequence to both 32-bit output streams.
//
//   3. range_fft_kernel() drives all three independent channels (UP / CW / DOWN) and
//      checks every output port for the full 128 x 512-beat frame.
//
// The AIE x86sim FFT itself is checked separately by
// aie_component/fft_x86sim_test.py; here the FFT return streams are synthetic
// 128-bit beats so the expected HLS output is exact.
// ---------------------------------------------------------------------------

#include "../src/main.h"
#include "../src/hamming.h"

#include <cstdio>
#include <cstdint>

namespace {

const int kSegments = 3;
const int kBeats = kTotalRxElements * kBeatsPerSegment;        // 65536
const int kWordsPerBeat = kCint16PerBeat;                      // 4
const int kWordsPerSegment = kBeats * kWordsPerBeat;           // 262144

// Distinct values per segment and sample index, so any lane swap or stream
// mix-up is caught immediately.
ap_uint<32> input_word(int segment, int index) {
  return (ap_uint<32>(segment + 1) << 28) | ap_uint<32>(index);
}

ap_uint<32> fft_word(int segment, int index) {
  return (ap_uint<32>(0xA + segment) << 28) | ap_uint<32>(index);
}

ap_uint<128> pack_expected(ap_uint<32> lane0, ap_uint<32> lane1,
                           ap_uint<32> lane2, ap_uint<32> lane3) {
  ap_uint<128> beat = 0;
  beat.range(31, 0) = lane0;
  beat.range(63, 32) = lane1;
  beat.range(95, 64) = lane2;
  beat.range(127, 96) = lane3;
  return beat;
}

ap_uint<32> window_word(ap_uint<32> word, int index) {
  const int16_t coef = hamming_window_2048[index].real;
  const int32_t re = (int32_t)(int16_t)(short)word.range(15, 0);
  const int32_t im = (int32_t)(int16_t)(short)word.range(31, 16);
  const int16_t re_w = (int16_t)((re * (int32_t)coef) >> 15);
  const int16_t im_w = (int16_t)((im * (int32_t)coef) >> 15);
  return (ap_uint<32>((uint16_t)im_w) << 16) | ap_uint<32>((uint16_t)re_w);
}

ap_uint<128> expected_input_beat(int segment, int beat_index) {
  const int base = beat_index * kWordsPerBeat;
  // The Hamming window restarts for every 2048-sample RX channel.
  const int win_base =
      (beat_index % kBeatsPerSegment) * kWordsPerBeat;
  return pack_expected(window_word(input_word(segment, base + 0), win_base + 0),
                       window_word(input_word(segment, base + 1), win_base + 1),
                       window_word(input_word(segment, base + 2), win_base + 2),
                       window_word(input_word(segment, base + 3), win_base + 3));
}

ap_uint<128> expected_fft_beat(int segment, int beat_index) {
  const int base = beat_index * kWordsPerBeat;
  return pack_expected(fft_word(segment, base + 0),
                       fft_word(segment, base + 1),
                       fft_word(segment, base + 2),
                       fft_word(segment, base + 3));
}

void print_beat(const char* label, const ap_uint<128>& beat) {
  ap_uint<32> lane0 = beat.range(31, 0);
  ap_uint<32> lane1 = beat.range(63, 32);
  ap_uint<32> lane2 = beat.range(95, 64);
  ap_uint<32> lane3 = beat.range(127, 96);
  std::printf("    %s lanes[0..3] = %08x %08x %08x %08x\n",
              label, lane0.to_uint(), lane1.to_uint(),
              lane2.to_uint(), lane3.to_uint());
}

bool check_beat_equal(const ap_uint<128>& got, const ap_uint<128>& expected,
                      int segment, int beat_index, int& mismatches) {
  if (got == expected) return true;
  mismatches++;
  if (mismatches <= 5) {
    std::printf("    MISMATCH segment %d beat %d\n", segment, beat_index);
    print_beat("got     ", got);
    print_beat("expected", expected);
  }
  return false;
}

bool test_tx_direct() {
  std::printf("\n[1] tx() direct pack test (segment 0)\n");
  hls::stream<ap_uint<32>> in_beat;
  hls::stream<ap_uint<128>> out_fft;

  for (int i = 0; i < kWordsPerSegment; ++i)
    in_beat.write(input_word(0, i));

  tx(in_beat, out_fft);

  int mismatches = 0;
  int beats_seen = 0;
  bool input_empty = in_beat.empty();
  if (!input_empty)
    std::printf("    ERROR: tx() left %s input words unread\n", "in_beat_00");

  while (!out_fft.empty()) {
    ap_uint<128> got = out_fft.read();
    if (beats_seen >= kBeats) {
      mismatches++;
      if (mismatches <= 5)
        std::printf("    ERROR: extra output beat beyond %d\n", kBeats);
    } else {
      ap_uint<128> expected = expected_input_beat(0, beats_seen);
      check_beat_equal(got, expected, 0, beats_seen, mismatches);
    }
    ++beats_seen;
  }

  if (beats_seen != kBeats) {
    std::printf("    ERROR: expected %d beats, got %d\n", kBeats, beats_seen);
    mismatches++;
  }
  if (mismatches == 0 && input_empty)
    std::printf("    PASS: %d beats packed in little-endian lane order\n", kBeats);
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0 && input_empty;
}

bool test_rx_direct() {
  std::printf("\n[2] rx() direct unpack/broadcast test (segment 0)\n");
  hls::stream<ap_uint<128>> in_fft;
  hls::stream<ap_uint<32>> out_a;
  hls::stream<ap_uint<32>> out_b;

  for (int b = 0; b < kBeats; ++b)
    in_fft.write(expected_fft_beat(0, b));

  rx(in_fft, out_a, out_b);

  int mismatches = 0;
  bool input_empty = in_fft.empty();
  if (!input_empty)
    std::printf("    ERROR: rx() left input beats unread\n");

  for (int i = 0; i < kWordsPerSegment; ++i) {
    ap_uint<32> expected = fft_word(0, i);
    if (out_a.empty()) {
      if (mismatches < 5)
        std::printf("    ERROR: out_a ended early at word %d\n", i);
      mismatches++;
    } else {
      ap_uint<32> got_a = out_a.read();
      if (got_a != expected) {
        mismatches++;
        if (mismatches <= 5)
          std::printf("    MISMATCH out_a word %d: got %08x expected %08x\n",
                      i, got_a.to_uint(), expected.to_uint());
      }
    }
    if (out_b.empty()) {
      if (mismatches < 5)
        std::printf("    ERROR: out_b ended early at word %d\n", i);
      mismatches++;
    } else {
      ap_uint<32> got_b = out_b.read();
      if (got_b != expected) {
        mismatches++;
        if (mismatches <= 5)
          std::printf("    MISMATCH out_b word %d: got %08x expected %08x\n",
                      i, got_b.to_uint(), expected.to_uint());
      }
    }
  }
  if (!out_a.empty() || !out_b.empty()) {
    std::printf("    ERROR: output streams still contain extra words\n");
    mismatches++;
  }

  if (mismatches == 0 && input_empty)
    std::printf("    PASS: %d words unpacked and mirrored to both outputs\n",
                kWordsPerSegment);
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0 && input_empty;
}

bool test_kernel_all_channels() {
  std::printf("\n[3] range_fft_kernel() full 3-channel test\n");
  hls::stream<ap_uint<32>> in_beat[kSegments];
  hls::stream<ap_uint<128>> out_fft[kSegments];
  hls::stream<ap_uint<128>> in_fft[kSegments];
  hls::stream<ap_uint<32>> out[2 * kSegments];

  for (int s = 0; s < kSegments; ++s) {
    for (int i = 0; i < kWordsPerSegment; ++i)
      in_beat[s].write(input_word(s, i));
    for (int b = 0; b < kBeats; ++b)
      in_fft[s].write(expected_fft_beat(s, b));
  }

  range_fft_kernel(in_beat[0], in_beat[1], in_beat[2],
         out_fft[0], out_fft[1], out_fft[2],
         in_fft[0], in_fft[1], in_fft[2],
         out[0], out[1], out[2], out[3], out[4], out[5]);

  int mismatches = 0;

  for (int s = 0; s < kSegments; ++s) {
    if (!in_beat[s].empty()) {
      std::printf("    ERROR: in_beat_%02d not fully consumed\n", s);
      mismatches++;
    }
    if (!in_fft[s].empty()) {
      std::printf("    ERROR: in_fft_%02d not fully consumed\n", s);
      mismatches++;
    }

    int beats_seen = 0;
    while (!out_fft[s].empty()) {
      ap_uint<128> got = out_fft[s].read();
      if (beats_seen >= kBeats) {
        mismatches++;
        if (mismatches <= 5)
          std::printf("    ERROR: out_fft_%02d has extra beat\n", s);
      } else {
        check_beat_equal(got, expected_input_beat(s, beats_seen),
                         s, beats_seen, mismatches);
      }
      ++beats_seen;
    }
    if (beats_seen != kBeats) {
      std::printf("    ERROR: out_fft_%02d expected %d beats, got %d\n",
                  s, kBeats, beats_seen);
      mismatches++;
    }

    for (int port = 0; port < 2; ++port) {
      const int out_index = 2 * s + port;
      for (int i = 0; i < kWordsPerSegment; ++i) {
        ap_uint<32> expected = fft_word(s, i);
        if (out[out_index].empty()) {
          mismatches++;
          if (mismatches <= 5)
            std::printf("    ERROR: out_%02d ended early at word %d\n",
                        out_index, i);
          break;
        }
        ap_uint<32> got = out[out_index].read();
        if (got != expected) {
          mismatches++;
          if (mismatches <= 5)
            std::printf("    MISMATCH out_%02d word %d: got %08x expected %08x\n",
                        out_index, i, got.to_uint(), expected.to_uint());
        }
      }
      if (!out[out_index].empty()) {
        std::printf("    ERROR: out_%02d has extra words\n", out_index);
        mismatches++;
      }
    }
    std::printf("    segment %d checked: %d out_fft beats, 2 x %d output words\n",
                s, beats_seen, kWordsPerSegment);
  }

  if (mismatches == 0)
    std::printf("    PASS: all 3 channels match\n");
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0;
}

}  // namespace

int main() {
  std::printf("=== RangeFFTComponent HLS C simulation ===\n");
  std::printf("frame: %d samples/segment, %d cint16/beat, %d beats/segment, "
              "%d RX elements -> %d beats/channel\n",
              kRangeFftLen, kCint16PerBeat, kBeatsPerSegment,
              kTotalRxElements, kBeats);

  bool ok = true;
  ok = test_tx_direct() && ok;
  ok = test_rx_direct() && ok;
  ok = test_kernel_all_channels() && ok;

  std::printf("\nOVERALL: %s\n", ok ? "PASS" : "FAIL");
  return ok ? 0 : 1;
}
