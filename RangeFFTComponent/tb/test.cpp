// ---------------------------------------------------------------------------
// HLS C-simulation testbench for RangeFFTComponent.
//
// Verifies the HLS/AIE boundary independently of the AIE simulator:
//
//   1. tx() applies the 2048-point Q15 Hamming window to each cint16 sample,
//      then packs each group of four windowed 32-bit words into one 128-bit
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
//
// The raw inputs come from a packaged little-endian binary file (default
// input.bin, or pass a path as argv[1] / THUPPA_INPUT_BIN):
//   3 segments x 128 channels x 2048 samples uint32 words, with each word
//   holding real in [15:0] and imaginary in [31:16] (real low, imag high).
//   Segment order is UP, CW, DOWN and samples are channel-major.
//
// As a side effect, the test writes the full windowed stream of each segment
// (all kTotalRxElements elements, one 2048-point frame per element) as AIE
// PLIO input files into aie_component/data/temp_input{0,1,2}.txt.  Each line
// has 8 signed decimals: r0 i0 r1 i1 r2 i2 r3 i3, lowest lane first.  This is
// the exact 128-bit stream that HLS tx() feeds to the AIE range FFTs.
// Override the destination with THUPPA_AIE_DATA_DIR.
// ---------------------------------------------------------------------------

#include "../src/main.h"
#include "../src/hamming.h"

#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <string>
#include <vector>
#include <sys/stat.h>

namespace {

const int kSegments = 3;
const int kBeats = kTotalRxElements * kBeatsPerSegment;        // 65536
const int kWordsPerBeat = kCint16PerBeat;                      // 4
const int kWordsPerSegment = kBeats * kWordsPerBeat;           // 262144
const size_t kInputWords = static_cast<size_t>(kSegments) *
                           static_cast<size_t>(kWordsPerSegment);
const size_t kInputBytes = kInputWords * sizeof(uint32_t);

std::vector<uint32_t> g_input_words;
std::string g_input_path;

bool read_input_bin(const char* path, std::vector<uint32_t>& words) {
  FILE* f = std::fopen(path, "rb");
  if (!f)
    return false;

  if (std::fseek(f, 0, SEEK_END) != 0) {
    std::fclose(f);
    return false;
  }
  const long size = std::ftell(f);
  if (size < 0 || static_cast<size_t>(size) != kInputBytes) {
    std::printf("ERROR: %s has %ld bytes, expected %zu (%zu words)\n",
                path, size, kInputBytes, kInputWords);
    std::fclose(f);
    return false;
  }
  std::rewind(f);

  // Read bytes explicitly little-endian so the simulator host's endianness
  // does not affect the packed cint16 words.
  std::vector<unsigned char> raw(kInputBytes);
  if (std::fread(raw.data(), 1, kInputBytes, f) != kInputBytes || std::ferror(f)) {
    std::printf("ERROR: failed reading %s\n", path);
    std::fclose(f);
    return false;
  }
  std::fclose(f);

  words.resize(kInputWords);
  for (size_t i = 0; i < kInputWords; ++i) {
    const unsigned char* p = raw.data() + i * 4;
    words[i] = static_cast<uint32_t>(p[0]) |
               (static_cast<uint32_t>(p[1]) << 8) |
               (static_cast<uint32_t>(p[2]) << 16) |
               (static_cast<uint32_t>(p[3]) << 24);
  }
  return true;
}

bool load_input_file(const char* path) {
  if (!read_input_bin(path, g_input_words)) {
    std::printf("ERROR: could not load valid THUPPA raw input from %s\n", path);
    return false;
  }
  g_input_path = path;
  std::printf("input: loaded %zu words (%zu bytes) from %s\n",
              g_input_words.size(), kInputBytes, path);
  return true;
}

bool load_default_input() {
  if (const char* env = std::getenv("THUPPA_INPUT_BIN")) {
    if (env[0] != '\0')
      return load_input_file(env);
  }

  // Vitis HLS csim may run from the project/solution/sim directory, so search
  // input.bin in the working directory and up to eight parent directories.
  std::string candidate = "tb/input.bin";
  for (int depth = 0; depth < 8; ++depth) {
    if (read_input_bin(candidate.c_str(), g_input_words)) {
      std::printf("input: loaded %zu words (%zu bytes) from %s\n",
                  g_input_words.size(), kInputBytes, candidate.c_str());
      return true;
    }
    candidate = "../" + candidate;
  }

  std::printf("ERROR: input.bin not found; expected %zu bytes = 3 x 262144 "
              "little-endian uint32 words (UP, CW, DOWN).\n"
              "Pass a path as argv[1], set THUPPA_INPUT_BIN, or place "
              "input.bin in the RangeFFTComponent directory.\n",
              kInputBytes);
  return false;
}

// Input comes from input.bin; each word is one packed cint16 beat sample.
ap_uint<32> input_word(int segment, int index) {
  const size_t pos = static_cast<size_t>(segment) *
                         static_cast<size_t>(kWordsPerSegment) +
                     static_cast<size_t>(index);
  return ap_uint<32>(g_input_words[pos]);
}

// The HLS tx() path applies hamming_window_2048[n] to every channel before
// packing.  Reuse the same Q15 complex-multiply operator so expected values
// match the hardware bit-for-bit.
ap_uint<32> windowed_input_word(int segment, int index) {
  const cint16 sample(input_word(segment, index));
  const cint16 window = hamming_window_2048[index % kRangeFftLen];
  return ap_uint<32>(sample * window);
}

bool is_directory(const std::string& path) {
  struct stat st;
  return stat(path.c_str(), &st) == 0 && S_ISDIR(st.st_mode);
}

std::string parent_path(const std::string& path) {
  const size_t pos = path.find_last_of('/');
  if (pos == std::string::npos)
    return ".";
  if (pos == 0)
    return "/";
  return path.substr(0, pos);
}

// Locate aie_component/data by walking up from the working directory and from
// the directory containing input.bin (csim may run inside a nested sim dir).
bool find_aie_data_dir(std::string& dir) {
  if (const char* env = std::getenv("THUPPA_AIE_DATA_DIR")) {
    if (env[0] != '\0') {
      dir = env;
      return true;
    }
  }

  std::string base = ".";
  for (int depth = 0; depth < 8; ++depth) {
    const std::string candidate = base + "/aie_component/data";
    if (is_directory(candidate)) {
      dir = candidate;
      return true;
    }
    base += "/..";
  }

  if (!g_input_path.empty()) {
    base = parent_path(g_input_path);
    for (int depth = 0; depth < 8; ++depth) {
      const std::string candidate = base + "/aie_component/data";
      if (is_directory(candidate)) {
        dir = candidate;
        return true;
      }
      base += "/..";
    }
  }
  return false;
}

// Export the full windowed stream that HLS tx() sends to each AIE range FFT:
// kTotalRxElements consecutive 2048-point frames per segment, written as
// kBeats lines of four cint16 lanes in little-endian lane order.
bool write_aie_range_inputs() {
  std::string dir;
  if (!find_aie_data_dir(dir)) {
    std::printf("WARNING: aie_component/data not found; skipping AIE input "
                "export (set THUPPA_AIE_DATA_DIR to override)\n");
    return true;
  }

  bool ok = true;
  for (int s = 0; s < kSegments; ++s) {
    const std::string path =
        dir + "/temp_input" + std::to_string(s) + ".txt";
    FILE* f = std::fopen(path.c_str(), "w");
    if (!f) {
      std::printf("ERROR: cannot write AIE input file %s\n", path.c_str());
      ok = false;
      continue;
    }

    for (int beat = 0; beat < kBeats; ++beat) {
      for (int lane = 0; lane < kWordsPerBeat; ++lane) {
        const cint16 sample =
            windowed_input_word(s, beat * kWordsPerBeat + lane);
        if (lane != 0)
          std::fputc(' ', f);
        std::fprintf(f, "%d %d", static_cast<int>(sample.real),
                     static_cast<int>(sample.imag));
      }
      std::fputc('\n', f);
    }
    std::fclose(f);
    std::printf("wrote AIE range input: %s (%d lines = %d elements x %d "
                "samples, segment %d)\n",
                path.c_str(), kBeats, kTotalRxElements, kRangeFftLen, s);
  }
  return ok;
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
  return pack_expected(windowed_input_word(segment, base + 0),
                       windowed_input_word(segment, base + 1),
                       windowed_input_word(segment, base + 2),
                       windowed_input_word(segment, base + 3));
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

int main(int argc, char** argv) {
  std::printf("=== RangeFFTComponent HLS C simulation ===\n");
  std::printf("frame: %d samples/segment, %d cint16/beat, %d beats/segment, "
              "%d RX elements -> %d beats/channel\n",
              kRangeFftLen, kCint16PerBeat, kBeatsPerSegment,
              kTotalRxElements, kBeats);

  const bool input_ok = (argc > 1) ? load_input_file(argv[1])
                                   : load_default_input();
  if (!input_ok)
    return 1;

  bool ok = true;
  ok = write_aie_range_inputs() && ok;
  ok = test_tx_direct() && ok;
  ok = test_rx_direct() && ok;
  ok = test_kernel_all_channels() && ok;

  std::printf("\nOVERALL: %s\n", ok ? "PASS" : "FAIL");
  return ok ? 0 : 1;
}
