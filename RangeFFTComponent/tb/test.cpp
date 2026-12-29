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
//      lane order and mirrors the sequence to both output streams; CW uses
//      rx_single() and produces only its single primary output (out_02).
//
//   3. range_fft_kernel() is invoked once for every configured time frame and
//      drives all three independent segments (UP / CW / DOWN), checking every
//      output port for the full channel-count x 512-beat frame.
//
// The AIE x86sim FFT itself is checked separately by
// aie_component/fft_x86sim_test.py (synthetic single-frame tones); here the
// FFT return streams are synthetic 128-bit beats so the expected HLS output
// is exact.
//
// Testbench size is configured in tb_config.txt (same directory as this
// testbench):
//   aie_channels : RX elements/channel frames per time frame per segment.
//                  Must match kTotalRxElements in ../src/main.h.
//   frames       : number of time frames.
//
// The raw inputs come from a packaged little-endian binary file (default
// tb/input.bin, or pass a path as argv[1] / THUPPA_INPUT_BIN).  The layout
// preserves time-frame order:
//   [time frame][segment][RX element][sample]
// where segment order is UP, CW, DOWN and each sample is a uint32 word with
// real in [15:0] and imaginary in [31:16] (real low, imag high).
//
// As a side effect, the test writes the full windowed stream of each segment
// as AIE PLIO input files into aie_component/data/temp_input{0,1,2}.txt.
// Frames inside each segment file are in time-frame-major order:
//   frame 0 elements 0..C-1, frame 1 elements 0..C-1, ...
// Each line has 8 signed decimals: r0 i0 r1 i1 r2 i2 r3 i3, lowest lane first.
// Override the destination with THUPPA_AIE_DATA_DIR.
// ---------------------------------------------------------------------------

#include "../src/main.h"

#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <string>
#include <vector>
#include <sys/stat.h>

namespace {

const int kSegments = 3;
const int kWordsPerBeat = kCint16PerBeat;
const int kChannelsPerFrame = kTotalRxElements;
const int kWordsPerFrameSegment =
    kChannelsPerFrame * kRangeFftLen; // samples in one segment of one frame
const int kBeatsPerFrameSegment =
    kChannelsPerFrame * kBeatsPerSegment; // 128-bit beats in that segment

struct TestConfig {
  int aie_channels;
  int frames;
};

TestConfig g_cfg = {2, 1};
std::string g_tb_dir;
std::vector<uint32_t> g_input_words;
std::string g_input_path;

bool file_exists(const std::string& path) {
  struct stat st;
  return stat(path.c_str(), &st) == 0 && S_ISREG(st.st_mode);
}

bool is_directory(const std::string& path) {
  struct stat st;
  return stat(path.c_str(), &st) == 0 && S_ISDIR(st.st_mode);
}

std::string join_path(const std::string& a, const std::string& b) {
  if (a.empty())
    return b;
  if (a[a.size() - 1] == '/')
    return a + b;
  return a + "/" + b;
}

std::string trim(const std::string& s) {
  const char* ws = " \t\r\n";
  const size_t b = s.find_first_not_of(ws);
  if (b == std::string::npos)
    return "";
  const size_t e = s.find_last_not_of(ws);
  return s.substr(b, e - b + 1);
}

bool read_tb_config(const std::string& path, TestConfig& cfg) {
  FILE* f = std::fopen(path.c_str(), "r");
  if (!f) {
    std::printf("ERROR: cannot open %s\n", path.c_str());
    return false;
  }
  char buf[512];
  while (std::fgets(buf, sizeof(buf), f)) {
    const std::string line = trim(buf);
    if (line.empty() || line[0] == '#' || line[0] == '%')
      continue;
    const size_t eq = line.find('=');
    if (eq == std::string::npos)
      continue;
    const std::string key = trim(line.substr(0, eq));
    const std::string val = trim(line.substr(eq + 1));
    char* end = NULL;
    const long v = std::strtol(val.c_str(), &end, 10);
    if (end == val.c_str() || *end != '\0' || v < 1) {
      std::printf("ERROR: invalid value for \"%s\" in %s\n",
                  key.c_str(), path.c_str());
      std::fclose(f);
      return false;
    }
    if (key == "aie_channels") {
      cfg.aie_channels = static_cast<int>(v);
    } else if (key == "frames") {
      cfg.frames = static_cast<int>(v);
    } else {
      std::printf("WARNING: unknown config key \"%s\" ignored\n",
                  key.c_str());
    }
  }
  std::fclose(f);
  if (cfg.aie_channels < 1) {
    std::printf("ERROR: aie_channels=%d must be >= 1\n", cfg.aie_channels);
    return false;
  }
  if (cfg.frames < 1) {
    std::printf("ERROR: frames=%d must be >= 1\n", cfg.frames);
    return false;
  }
  return true;
}

std::string find_tb_dir() {
  if (const char* env = std::getenv("THUPPA_RANGE_TB_DIR")) {
    if (env[0] != '\0')
      return env;
  }
  std::string base = ".";
  for (int depth = 0; depth < 12; ++depth) {
    const std::string cand = join_path(base, "tb");
    if (file_exists(join_path(cand, "tb_config.txt")))
      return cand;
    base = join_path(base, "..");
  }
  return "";
}

size_t expected_input_words() {
  return static_cast<size_t>(kSegments) *
         static_cast<size_t>(g_cfg.frames) *
         static_cast<size_t>(g_cfg.aie_channels) *
         static_cast<size_t>(kRangeFftLen);
}

size_t expected_input_bytes() {
  return expected_input_words() * sizeof(uint32_t);
}

bool read_input_bin(const char* path, std::vector<uint32_t>& words) {
  FILE* f = std::fopen(path, "rb");
  if (!f)
    return false;

  if (std::fseek(f, 0, SEEK_END) != 0) {
    std::fclose(f);
    return false;
  }
  const long size = std::ftell(f);
  const size_t want_words = expected_input_words();
  const size_t want_bytes = expected_input_bytes();
  if (size < 0 || static_cast<size_t>(size) != want_bytes) {
    std::printf("ERROR: %s has %ld bytes, expected %zu (%zu words) for "
                "frames=%d, aie_channels=%d\n",
                path, size, want_bytes, want_words,
                g_cfg.frames, g_cfg.aie_channels);
    std::fclose(f);
    return false;
  }
  std::rewind(f);

  // Read bytes explicitly little-endian so the simulator host's endianness
  // does not affect the packed cint16 words.
  std::vector<unsigned char> raw(want_bytes);
  if (std::fread(raw.data(), 1, want_bytes, f) != want_bytes ||
      std::ferror(f)) {
    std::printf("ERROR: failed reading %s\n", path);
    std::fclose(f);
    return false;
  }
  std::fclose(f);

  words.resize(want_words);
  for (size_t i = 0; i < want_words; ++i) {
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
              g_input_words.size(), expected_input_bytes(), path);
  return true;
}

bool load_default_input() {
  if (const char* env = std::getenv("THUPPA_INPUT_BIN")) {
    if (env[0] != '\0')
      return load_input_file(env);
  }

  if (!g_tb_dir.empty()) {
    const std::string cand = join_path(g_tb_dir, "input.bin");
    if (file_exists(cand))
      return load_input_file(cand.c_str());
  }

  // Vitis HLS csim may run from the project/solution/sim directory, so search
  // input.bin in the working directory and up to eight parent directories.
  std::string candidate = "tb/input.bin";
  for (int depth = 0; depth < 8; ++depth) {
    if (file_exists(candidate))
      return load_input_file(candidate.c_str());
    candidate = "../" + candidate;
  }

  std::printf("ERROR: input.bin not found; expected %zu bytes = 3 segments x "
              "%d time frame(s) x %d RX element(s) x %d samples.  "
              "Pass a path as argv[1], set THUPPA_INPUT_BIN, or run "
              "tb/adc_synth.m to generate tb/input.bin.\n",
              expected_input_bytes(), g_cfg.frames, g_cfg.aie_channels,
              kRangeFftLen);
  return false;
}

// Input layout is time-frame major:
//   [time frame][segment][RX element][sample].
// index is relative to one segment of one time frame:
//   index = element * kRangeFftLen + sample.
ap_uint<32> input_word(int frame, int segment, int index) {
  const size_t pos =
      ((static_cast<size_t>(frame) * kSegments + segment) *
           static_cast<size_t>(kChannelsPerFrame) * kRangeFftLen) +
      static_cast<size_t>(index);
  return ap_uint<32>(g_input_words[pos]);
}

// The HLS tx() path applies hamming_window_2048[n] to every channel before
// packing.  Reuse the same Q15 complex-multiply operator so expected values
// match the hardware bit-for-bit.
ap_uint<32> windowed_input_word(int frame, int segment, int index) {
  const cint16 sample(input_word(frame, segment, index));
  const cint16 window = hamming_window_2048[index % kRangeFftLen];
  return ap_uint<32>(sample * window);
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

// Export the full windowed stream that HLS tx() sends to each AIE range FFT.
// Inside each segment file the order is time-frame major:
//   frame 0 elements 0..C-1, frame 1 elements 0..C-1, ...
// This is the same order later testbenches expect from AIE range-FFT outputs.
bool write_aie_range_inputs() {
  std::string dir;
  if (!find_aie_data_dir(dir)) {
    std::printf("WARNING: aie_component/data not found; skipping AIE input "
                "export (set THUPPA_AIE_DATA_DIR to override)\n");
    return true;
  }

  const int total_frames_per_segment = g_cfg.frames * kChannelsPerFrame;
  const int total_lines = total_frames_per_segment * kBeatsPerSegment;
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

    for (int frame = 0; frame < g_cfg.frames; ++frame) {
      for (int elem = 0; elem < kChannelsPerFrame; ++elem) {
        for (int beat = 0; beat < kBeatsPerSegment; ++beat) {
          for (int lane = 0; lane < kWordsPerBeat; ++lane) {
            const int index = elem * kRangeFftLen +
                              beat * kWordsPerBeat + lane;
            const cint16 sample = windowed_input_word(frame, s, index);
            if (lane != 0)
              std::fputc(' ', f);
            std::fprintf(f, "%d %d", static_cast<int>(sample.real),
                         static_cast<int>(sample.imag));
          }
          std::fputc('\n', f);
        }
      }
    }
    std::fclose(f);
    std::printf("wrote AIE range input: %s (%d lines = %d time frame(s) x "
                "%d RX element(s) x %d samples, segment %d)\n",
                path.c_str(), total_lines, g_cfg.frames,
                kChannelsPerFrame, kRangeFftLen, s);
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

ap_uint<128> expected_input_beat(int frame, int segment, int beat_index) {
  const int base = beat_index * kWordsPerBeat;
  return pack_expected(windowed_input_word(frame, segment, base + 0),
                       windowed_input_word(frame, segment, base + 1),
                       windowed_input_word(frame, segment, base + 2),
                       windowed_input_word(frame, segment, base + 3));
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
                      int frame, int segment, int beat_index,
                      int& mismatches) {
  if (got == expected) return true;
  mismatches++;
  if (mismatches <= 5) {
    std::printf("    MISMATCH frame %d segment %d beat %d\n",
                frame, segment, beat_index);
    print_beat("got     ", got);
    print_beat("expected", expected);
  }
  return false;
}

bool test_tx_direct() {
  std::printf("\n[1] tx() direct pack test (frame 0, segment 0)\n");
  hls::stream<ap_uint<32>> in_beat;
  hls::stream<ap_uint<128>> out_fft;

  for (int i = 0; i < kWordsPerFrameSegment; ++i)
    in_beat.write(input_word(0, 0, i));

  tx(in_beat, out_fft);

  int mismatches = 0;
  int beats_seen = 0;
  bool input_empty = in_beat.empty();
  if (!input_empty)
    std::printf("    ERROR: tx() left %s input words unread\n", "in_beat_00");

  while (!out_fft.empty()) {
    ap_uint<128> got = out_fft.read();
    if (beats_seen >= kBeatsPerFrameSegment) {
      mismatches++;
      if (mismatches <= 5)
        std::printf("    ERROR: extra output beat beyond %d\n",
                    kBeatsPerFrameSegment);
    } else {
      ap_uint<128> expected = expected_input_beat(0, 0, beats_seen);
      check_beat_equal(got, expected, 0, 0, beats_seen, mismatches);
    }
    ++beats_seen;
  }

  if (beats_seen != kBeatsPerFrameSegment) {
    std::printf("    ERROR: expected %d beats, got %d\n",
                kBeatsPerFrameSegment, beats_seen);
    mismatches++;
  }
  if (mismatches == 0 && input_empty)
    std::printf("    PASS: %d beats packed in little-endian lane order\n",
                kBeatsPerFrameSegment);
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0 && input_empty;
}

bool test_rx_direct() {
  std::printf("\n[2] rx() direct unpack/broadcast test (frame 0, segment 0)\n");
  hls::stream<ap_uint<128>> in_fft;
  hls::stream<ap_uint<32>> out_a;
  hls::stream<ap_uint<32>> out_b;

  for (int b = 0; b < kBeatsPerFrameSegment; ++b)
    in_fft.write(expected_fft_beat(0, b));

  rx(in_fft, out_a, out_b);

  int mismatches = 0;
  bool input_empty = in_fft.empty();
  if (!input_empty)
    std::printf("    ERROR: rx() left input beats unread\n");

  for (int i = 0; i < kWordsPerFrameSegment; ++i) {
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
                kWordsPerFrameSegment);
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0 && input_empty;
}

bool test_kernel_all_frames() {
  std::printf("\n[3] range_fft_kernel() full 3-channel test (%d time frame(s))\n",
              g_cfg.frames);
  int mismatches = 0;

  for (int frame = 0; frame < g_cfg.frames; ++frame) {
    hls::stream<ap_uint<32>> in_beat[kSegments];
    hls::stream<ap_uint<128>> out_fft[kSegments];
    hls::stream<ap_uint<128>> in_fft[kSegments];
    // Indexed by top-level port number.  The CW duplicate port is absent:
    // CW only exposes out_02 and no duplicate output stream.
    hls::stream<ap_uint<32>> out[6];
    const int out_port_count[kSegments] = {2, 1, 2};
    const int out_port_index[kSegments][2] = {
        {0, 1},   // UP: out_00, out_01
        {2, -1},  // CW: out_02 only
        {4, 5}    // DOWN: out_04, out_05
    };

    for (int s = 0; s < kSegments; ++s) {
      for (int i = 0; i < kWordsPerFrameSegment; ++i)
        in_beat[s].write(input_word(frame, s, i));
      for (int b = 0; b < kBeatsPerFrameSegment; ++b)
        in_fft[s].write(expected_fft_beat(s, b));
    }

    range_fft_kernel(in_beat[0], in_beat[1], in_beat[2],
           out_fft[0], out_fft[1], out_fft[2],
           in_fft[0], in_fft[1], in_fft[2],
           out[0], out[1], out[2], out[4], out[5]);

    for (int s = 0; s < kSegments; ++s) {
      if (!in_beat[s].empty()) {
        std::printf("    ERROR: frame %d in_beat_%02d not fully consumed\n",
                    frame, s);
        mismatches++;
      }
      if (!in_fft[s].empty()) {
        std::printf("    ERROR: frame %d in_fft_%02d not fully consumed\n",
                    frame, s);
        mismatches++;
      }

      int beats_seen = 0;
      while (!out_fft[s].empty()) {
        ap_uint<128> got = out_fft[s].read();
        if (beats_seen >= kBeatsPerFrameSegment) {
          mismatches++;
          if (mismatches <= 5)
            std::printf("    ERROR: frame %d out_fft_%02d has extra beat\n",
                        frame, s);
        } else {
          check_beat_equal(got, expected_input_beat(frame, s, beats_seen),
                           frame, s, beats_seen, mismatches);
        }
        ++beats_seen;
      }
      if (beats_seen != kBeatsPerFrameSegment) {
        std::printf("    ERROR: frame %d out_fft_%02d expected %d beats, "
                    "got %d\n", frame, s, kBeatsPerFrameSegment, beats_seen);
        mismatches++;
      }

      for (int port = 0; port < out_port_count[s]; ++port) {
        const int out_index = out_port_index[s][port];
        for (int i = 0; i < kWordsPerFrameSegment; ++i) {
          ap_uint<32> expected = fft_word(s, i);
          if (out[out_index].empty()) {
            mismatches++;
            if (mismatches <= 5)
              std::printf("    ERROR: frame %d out_%02d ended early at "
                          "word %d\n", frame, out_index, i);
            break;
          }
          ap_uint<32> got = out[out_index].read();
          if (got != expected) {
            mismatches++;
            if (mismatches <= 5)
              std::printf("    MISMATCH frame %d out_%02d word %d: "
                          "got %08x expected %08x\n",
                          frame, out_index, i, got.to_uint(),
                          expected.to_uint());
          }
        }
        if (!out[out_index].empty()) {
          std::printf("    ERROR: frame %d out_%02d has extra words\n",
                      frame, out_index);
          mismatches++;
        }
      }
      std::printf("    frame %d segment %d checked: %d out_fft beats, "
                  "%d output stream(s) x %d words\n",
                  frame, s, beats_seen, out_port_count[s],
                  kWordsPerFrameSegment);
    }
  }

  if (mismatches == 0)
    std::printf("    PASS: all 3 segments match for %d time frame(s)\n",
                g_cfg.frames);
  else
    std::printf("    FAIL: %d error(s)\n", mismatches);
  return mismatches == 0;
}

bool test_linear_units() {
  std::printf("\n[0] deterministic Q15 Hamming + pack/unpack unit tests\n");
  int mismatches = 0;

  // tx(): every sample uses the same packed cint16 word; check all 512 beats
  // against sample * hamming_window_2048[n] (Q15 complex multiply).
  {
    hls::stream<ap_uint<32>> in_beat;
    hls::stream<ap_uint<128>> out_fft;
    const ap_uint<32> word =
        (ap_uint<32>(uint16_t(int16_t(-4321))) << 16) |
        ap_uint<32>(uint16_t(int16_t(12345)));
    for (int i = 0; i < kWordsPerFrameSegment; ++i)
      in_beat.write(word);
    tx(in_beat, out_fft);

    bool ok = in_beat.empty();
    const cint16 sample(word);
    for (int b = 0; b < kBeatsPerFrameSegment; ++b) {
      ap_uint<128> got = out_fft.read();
      for (int lane = 0; lane < 4; ++lane) {
        const int n = (b * kCint16PerBeat + lane) % kRangeFftLen;
        const ap_uint<32> exp =
            ap_uint<32>(sample * hamming_window_2048[n]);
        const uint32_t g = got.range(lane * 32 + 31, lane * 32).to_uint();
        if (g != exp.to_uint()) {
          if (ok)
            std::printf("    MISMATCH tx beat %d lane %d got=%08x exp=%08x\n",
                        b, lane, g, exp.to_uint());
          ok = false;
        }
      }
    }
    if (!out_fft.empty()) ok = false;
    if (!ok) mismatches++;
  }

  // rx(): synthetic beat lanes must unpack in little-endian lane order and
  // mirror to both output streams.
  {
    hls::stream<ap_uint<128>> in_fft;
    hls::stream<ap_uint<32>> out_a, out_b;
    const uint32_t lane_val[4] = {0x11223344u, 0x55667788u,
                                  0x99AABBCCu, 0xDDEEFF00u};
    for (int b = 0; b < kBeatsPerFrameSegment; ++b) {
      ap_uint<128> beat = 0;
      for (int lane = 0; lane < 4; ++lane)
        beat |= ap_uint<128>(lane_val[lane] + (uint32_t)b) << (lane * 32);
      in_fft.write(beat);
    }
    rx(in_fft, out_a, out_b);
    bool ok = in_fft.empty() && out_a.size() == kWordsPerFrameSegment &&
              out_b.size() == kWordsPerFrameSegment;
    for (int b = 0; b < kBeatsPerFrameSegment && ok; ++b) {
      for (int lane = 0; lane < 4; ++lane) {
        const uint32_t exp = lane_val[lane] + (uint32_t)b;
        if (out_a.read().to_uint() != exp ||
            out_b.read().to_uint() != exp) {
          ok = false;
          break;
        }
      }
    }
    if (!out_a.empty() || !out_b.empty()) ok = false;
    if (!ok) mismatches++;
  }

  if (mismatches == 0)
    std::printf("    PASS: Hamming Q15 tx and little-endian rx unit tests\n");
  else
    std::printf("    FAIL: %d unit test group(s)\n", mismatches);
  return mismatches == 0;
}

}  // namespace

int main(int argc, char** argv) {
  std::printf("=== RangeFFTComponent HLS C simulation ===\n");

  g_tb_dir = find_tb_dir();
  if (g_tb_dir.empty()) {
    std::printf("ERROR: could not locate tb/tb_config.txt\n");
    return 1;
  }
  if (!read_tb_config(join_path(g_tb_dir, "tb_config.txt"), g_cfg))
    return 1;
  if (g_cfg.aie_channels != kChannelsPerFrame) {
    std::printf("ERROR: tb_config.txt aie_channels=%d does not match "
                "kTotalRxElements=%d in src/main.h\n",
                g_cfg.aie_channels, kChannelsPerFrame);
    return 1;
  }

  std::printf("tb dir       : %s\n", g_tb_dir.c_str());
  std::printf("aie_channels : %d RX element(s)/time frame/segment\n",
              g_cfg.aie_channels);
  std::printf("frames       : %d time frame(s)\n", g_cfg.frames);
  std::printf("frame: %d samples/segment, %d cint16/beat, %d beats/segment, "
              "%d RX elements x %d time frame(s) -> %d beats/segment/time frame, "
              "%d total beats/segment\n",
              kRangeFftLen, kCint16PerBeat, kBeatsPerSegment,
              kChannelsPerFrame, g_cfg.frames, kBeatsPerFrameSegment,
              g_cfg.frames * kBeatsPerFrameSegment);

  const bool input_ok = (argc > 1) ? load_input_file(argv[1])
                                   : load_default_input();
  if (!input_ok)
    return 1;

  bool ok = true;
  ok = test_linear_units() && ok;
  ok = write_aie_range_inputs() && ok;
  ok = test_tx_direct() && ok;
  ok = test_rx_direct() && ok;
  ok = test_kernel_all_frames() && ok;

  std::printf("\nOVERALL: %s\n", ok ? "PASS" : "FAIL");
  return ok ? 0 : 1;
}
