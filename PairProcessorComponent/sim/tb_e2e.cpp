// tb_e2e.cpp - cs function simulation end-to-end test for PairProcessorComponent.
//
// Flow (all in one csim executable, no RTL/co-sim):
//   1. Load range-FFT input CSV exported by export_input.m (current
//      processing.m data, channel-major packed cint16 words UP/CW/DOWN).
//   2. Run AngleFFTComponent's collector + 128-point angle FFT + fft_rx
//      threshold/mask logic + writeback on the requested work rows, producing
//      the real AngleFFTComponent writeback memory image (buffer_up,
//      buffer_down, mask_up, mask_down).
//   3. Run PairProcessorComponent::kernel end to end on the input streams.
//      The AngleFFTComponent communicator is modeled synchronously by a
//      stream delegate attached to request_out; it serves masks and 5-value
//      windows directly from the AngleFFT writeback memory image.
//   4. Read accepted pairs/costs from PairProcessor's mm writeback, sort by
//      cost, run greedy bipartite matching, reconstruct range/velocity, and
//      recover angle(s) from the AngleFFT writeback buffers/masks.
//   5. Write out/e2e_candidates.csv and out/e2e_output.csv for MATLAB.
//
// This is an infrastructure/functional-flow test, not an accuracy check.

#include "../src/main.h"

#include <hls_x_complex.h>

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <map>
#include <sstream>
#include <string>
#include <sys/wait.h>
#include <vector>

// Bring in the actual AngleFFTComponent functions under a private namespace
// (both components define a top-level kernel()/RequestIn/kRangeBins).
namespace anglefft {
#include "../../AngleFFTComponent/src/main.h"
// collector.cpp and fft_controller.cpp both define a file-local
// bits_to_cint16(); rename per include so both can live in this test TU.
#define bits_to_cint16 collector_bits_to_cint16
#include "../../AngleFFTComponent/src/collector.cpp"
#undef bits_to_cint16
#define bits_to_cint16 fft_controller_bits_to_cint16
#include "../../AngleFFTComponent/src/fft_controller.cpp"
#undef bits_to_cint16
#include "../../AngleFFTComponent/src/communicator.cpp"
#include "../../AngleFFTComponent/src/main.cpp"
}

using angle_cint16 = hls::x_complex<ap_int<16>>;

static constexpr int kRows   = 2048;
static constexpr int kCh     = 128;
static constexpr int kBufWords = kRows * kCh;       // 262144
static constexpr int kMaskRowWords = kRows * 4;     // 8192 words (128 bits/row)
static constexpr long kAngleWbWords = 2L * kBufWords + 2L * kMaskRowWords;

static const long kBufUpOff   = 0;
static const long kBufDownOff = kBufWords;
static const long kMaskUpOff  = 2L * kBufWords;
static const long kMaskDownOff = 2L * kBufWords + kMaskRowWords;

static std::string sim_dir() {
  const char* env = std::getenv("PAIR_SIM_DIR");
  if (env && env[0])
    return std::string(env);
  return std::string("/home/light/MajorProject/TrapezoidAlgorithm/"
                    "PairProcessorComponent/sim");
}

static std::string join_path(const std::string& a, const std::string& b) {
  if (a.empty())
    return b;
  if (a.back() == '/')
    return a + b;
  return a + "/" + b;
}

static bool read_params(const std::string& path, std::map<std::string, double>& out) {
  std::ifstream f(path.c_str());
  if (!f) return false;
  std::string line;
  bool header = true;
  while (std::getline(f, line)) {
    if (line.empty()) continue;
    if (header) { header = false; continue; }
    size_t comma = line.find(',');
    if (comma == std::string::npos) continue;
    std::string key = line.substr(0, comma);
    std::string val = line.substr(comma + 1);
    out[key] = std::stod(val);
  }
  return true;
}

static uint32_t pack_sample(int re, int im) {
  uint16_t r = (uint16_t)(int16_t)re;
  uint16_t i = (uint16_t)(int16_t)im;
  return ((uint32_t)i << 16) | (uint32_t)r;
}

static int16_t unpack_i16(uint32_t u) {
  if (u & 0x8000u)
    return (int16_t)((int)u - 65536);
  return (int16_t)u;
}

static inline double wb_power_word(const ap_uint<32>& w) {
  uint32_t v = w.to_uint();
  int re = (int)unpack_i16(v & 0xFFFFu);
  int im = (int)unpack_i16((v >> 16) & 0xFFFFu);
  return (double)re * re + (double)im * im;
}

static double wb_row_power(const std::vector<ap_uint<32>>& wb, long buf_off,
                           int row, int bin) {
  if (bin < 0 || bin >= kCh) return 0.0;
  return wb_power_word(wb[buf_off + (long)row * kCh + bin]);
}

static bool wb_mask_bit(const std::vector<ap_uint<32>>& wb, long mask_off,
                        int row, int bit) {
  if (bit < 0 || bit >= kCh) return false;
  uint32_t w = wb[mask_off + (long)row * 4 + (bit >> 5)].to_uint();
  return ((w >> (bit & 31)) & 1u) != 0;
}

static double corr5_writeback(const std::vector<ap_uint<32>>& wb,
                              long off_a, int row_a, int centre_a,
                              long off_b, int row_b, int centre_b) {
  double dot = 0.0, n0 = 0.0, n1 = 0.0;
  for (int k = -2; k <= 2; ++k) {
    double a = wb_row_power(wb, off_a, row_a, centre_a + k);
    double b = wb_row_power(wb, off_b, row_b, centre_b + k);
    dot += a * b;
    n0 += a * a;
    n1 += b * b;
  }
  if (n0 <= 0.0 || n1 <= 0.0) return 0.0;
  double c = dot / std::sqrt(n0 * n1);
  if (c < 0.0) c = 0.0;
  if (c > 1.0) c = 1.0;
  return c;
}

// Parabolic interpolation on the raw AngleFFT power row, following
// processing.m's angle_from_shifted_bin / parabolic_peak convention.
static double angle_from_wb_bin(const std::vector<ap_uint<32>>& wb,
                                long buf_off, int row, int raw_bin, int M) {
  int s = (raw_bin + M / 2) % M; // shifted 0-based index
  double delta = 0.0;
  if (s > 0 && s < M - 1) {
    double y1 = wb_row_power(wb, buf_off, row, (raw_bin - 1 + M) % M);
    double y2 = wb_row_power(wb, buf_off, row, raw_bin);
    double y3 = wb_row_power(wb, buf_off, row, (raw_bin + 1) % M);
    double den = y1 - 2.0 * y2 + y3;
    if (std::fabs(den) > 1e-300)
      delta = 0.5 * (y1 - y3) / den;
    if (delta > 1e-12) { /* keep */ }
    if (delta < -0.5) delta = -0.5;
    if (delta > 0.5) delta = 0.5;
  }
  double k_center = (raw_bin < M / 2) ? (double)raw_bin
                                      : (double)(raw_bin - M);
  k_center += delta;
  double sn = 2.0 * k_center / (double)M;
  if (sn < -1.0) sn = -1.0;
  if (sn > 1.0) sn = 1.0;
  return -std::asin(sn) * 180.0 / M_PI;
}

// Synchronous AngleFFT communicator model backed by the AngleFFTComponent
// writeback memory image.  Attached to PairProcessor's request_out stream.
class AngleResponder : public hls::stream_delegate<sizeof(ap_uint<32>)> {
 public:
  AngleResponder(hls::stream<ap_uint<32>>& resp,
                 const std::vector<ap_uint<32>>& wb)
      : resp_(resp), wb_(wb) {}

  bool read(void* elem) override {
    if (elem) std::memset(elem, 0, sizeof(ap_uint<32>));
    return false;
  }
  bool read_nb(void* elem) override {
    if (elem) std::memset(elem, 0, sizeof(ap_uint<32>));
    return false;
  }
  size_t size() override { return 0; }

  void write(const void* elem) override {
    uint32_t word = 0;
    std::memcpy(&word, elem, sizeof(uint32_t));
    n_requests++;
    if (((word >> thuppa::kReqEndBit) & 1u) != 0u) {
      saw_end = true;
      return;
    }

    bool is_down = ((word >> thuppa::kReqDownBit) & 1u) != 0u;
    unsigned row =
        (unsigned)((word >> thuppa::kReqIndexShift) & thuppa::kReqIndexMask);
    unsigned pos = (unsigned)(
        (word >> thuppa::kReqPositionShift) & thuppa::kReqPositionMask);

    if (((word >> thuppa::kReqMaskOrValBit) & 1u) != 0u) {
      n_mask++;
      long off = is_down ? kMaskDownOff : kMaskUpOff;
      for (int w = 0; w < 4; ++w) {
        ap_uint<32> v = 0;
        if (row < (unsigned)kRows)
          v = wb_[off + (long)row * 4 + w];
        resp_.write(v);
      }
    } else {
      n_values++;
      long off = is_down ? kBufDownOff : kBufUpOff;
      int centre = (int)pos;
      for (int k = -2; k <= 2; ++k) {
        int p = centre + k;
        ap_uint<32> v = 0;
        if (row < (unsigned)kRows && p >= 0 && p < kCh)
          v = wb_[off + (long)row * kCh + p];
        resp_.write(v);
      }
    }
  }

  long n_requests = 0;
  long n_mask = 0;
  long n_values = 0;
  bool saw_end = false;

 private:
  hls::stream<ap_uint<32>>& resp_;
  const std::vector<ap_uint<32>>& wb_;
};

// Write the requested angle-FFT work frames in PLIO text format:
//   line 1            : "frames <N>"
//   N frames x 32 lines: 8 ints (4 cint16 samples, real/imag) per line.
// The external helper run_aie_angle_fft.py feeds these frames through the
// actual AIE x86sim 128-point angle FFTs in batches of up to 8.
static bool write_angle_work(const std::string& path,
                             const std::vector<uint16_t>& items,
                             angle_cint16* buffer_up,
                             angle_cint16* buffer_down) {
  std::ofstream f(path.c_str());
  if (!f) return false;
  const int n_frames = (int)items.size() > 0 ? (int)items.size() - 1 : 0;
  f << "frames " << n_frames << "\n";
  for (int fi = 0; fi < n_frames; ++fi) {
    uint16_t item = items[fi];
    bool is_down = ((item >> 15) & 1u) != 0;
    int row = (int)(item & 0x7FFu);
    if (row < 0 || row >= kRows) return false;
    angle_cint16* buf = is_down ? buffer_down : buffer_up;
    for (int beat = 0; beat < kCh / 4; ++beat) {
      for (int j = 0; j < 4; ++j) {
        const int ch = beat * 4 + j;
        const angle_cint16& s = buf[row * kCh + ch];
        // Same Q15 Hamming window applied by AngleFFTComponent fft_tx().
        const int32_t coef =
            (int32_t)anglefft::angle_hamming::hamming_window_128[ch].real;
        const int16_t re_w =
            (int16_t)(((int32_t)s.real().to_int() * coef) >> 15);
        const int16_t im_w =
            (int16_t)(((int32_t)s.imag().to_int() * coef) >> 15);
        if (j) f << ' ';
        f << (int)re_w << ' ' << (int)im_w;
      }
      f << '\n';
    }
  }
  return f.good();
}

// Parse one 128-bit PLIO line (4 cint16: r i r i r i r i) into packed words.
static bool parse_plio_line(const std::string& line, uint32_t words[4]) {
  int vals[8];
  if (std::sscanf(line.c_str(), "%d %d %d %d %d %d %d %d",
                  &vals[0], &vals[1], &vals[2], &vals[3],
                  &vals[4], &vals[5], &vals[6], &vals[7]) != 8)
    return false;
  for (int j = 0; j < 4; ++j) {
    int re = vals[2 * j];
    int im = vals[2 * j + 1];
    if (re < -32768 || re > 32767 || im < -32768 || im > 32767)
      return false;
    words[j] = pack_sample(re, im);
  }
  return true;
}

// Read the AIE angle-FFT results file written by run_aie_angle_fft.py.
// Same layout as the work file; each line becomes one 128-bit beat.
static ap_uint<128> pack_beat4(const uint32_t w[4]);

static bool read_aie_angle_results(const std::string& path,
                                   int expected_frames,
                                   std::vector<ap_uint<128>>& beats) {
  std::ifstream f(path.c_str());
  if (!f) return false;
  std::string line;
  int n_frames = -1;
  if (!std::getline(f, line) ||
      std::sscanf(line.c_str(), "frames %d", &n_frames) != 1)
    return false;
  if (n_frames != expected_frames) {
    std::printf("ERROR: %s has %d frames, expected %d\n",
                path.c_str(), n_frames, expected_frames);
    return false;
  }
  beats.clear();
  beats.reserve((size_t)n_frames * (kCh / 4));
  while (std::getline(f, line)) {
    if (line.empty()) continue;
    uint32_t words[4];
    if (!parse_plio_line(line, words)) {
      std::printf("ERROR: malformed AIE angle-FFT result line: %s\n",
                  line.c_str());
      return false;
    }
    beats.push_back(pack_beat4(words));
  }
  if ((int)beats.size() != n_frames * (kCh / 4)) {
    std::printf("ERROR: %s has %zu beats, expected %d\n",
                path.c_str(), beats.size(), n_frames * (kCh / 4));
    return false;
  }
  return true;
}

static ap_uint<128> pack_beat4(const uint32_t w[4]) {
  ap_uint<128> beat = 0;
  beat.range(31, 0)   = ap_uint<32>(w[0]);
  beat.range(63, 32)  = ap_uint<32>(w[1]);
  beat.range(95, 64)  = ap_uint<32>(w[2]);
  beat.range(127, 96) = ap_uint<32>(w[3]);
  return beat;
}

static int bit_count_mask(const ap_uint<2048>& m) {
  int n = 0;
  for (int i = 0; i < kRows; ++i)
    if (m[i]) n++;
  return n;
}

static int signed_bin(int raw, int N) {
  return (raw < N / 2) ? raw : raw - N;
}

struct Candidate {
  int up_raw;
  int down_raw;
  float cost;
};

struct Detection {
  int match_index;
  int up_raw;
  int down_raw;
  double cost;
  double range_m;
  double velocity_mps;
  int angle_bin_up;
  int angle_bin_dn;
  double angle_up_deg;
  double angle_dn_deg;
  double angle_deg;
  double angle_corr;
  int angle_fallback;
};

int main() {
  int errors = 0;
  const std::string dir = sim_dir();
  const std::string input_csv = join_path(dir, "data/range_input.csv");
  const std::string params_csv = join_path(dir, "data/sim_params.csv");
  const std::string out_dir = join_path(dir, "out");
  const std::string candidates_csv = join_path(out_dir, "e2e_candidates.csv");
  const std::string output_csv = join_path(out_dir, "e2e_output.csv");
  const std::string angle_work_path = join_path(out_dir, "angle_work.txt");
  const std::string angle_results_path = join_path(out_dir, "angle_fft_results.txt");
  const std::string aie_helper_path =
      join_path(dir, "run_aie_angle_fft.py");

  std::printf("=== PairProcessor end-to-end csim test ===\n");
  std::printf("sim dir: %s\n", dir.c_str());

  // ---------------------------------------------------------------------
  // 0. Parameters and input CSV.
  // ---------------------------------------------------------------------
  std::map<std::string, double> params;
  if (!read_params(params_csv, params)) {
    std::printf("ERROR: cannot read %s\n", params_csv.c_str());
    return 1;
  }
  auto param = [&](const char* key) -> double {
    auto it = params.find(key);
    if (it == params.end()) {
      std::printf("ERROR: missing parameter %s\n", key);
      errors++;
      return 0.0;
    }
    return it->second;
  };
  const double p_c          = param("c");
  const double p_lambda     = param("lambda");
  const double p_fs_up      = param("fs_adc_up");
  const double p_fs_cw      = param("fs_adc_cw");
  const double p_Nfft       = param("N_fft");
  const double p_M          = param("M");
  const double p_B          = param("B");
  const double p_Tup        = param("T_up");
  const int Nfft = (int)p_Nfft;
  const int M = (int)p_M;
  if (Nfft != kRows || M != kCh) {
    std::printf("ERROR: expected N_fft=%d M=%d, got %d/%d\n", kRows, kCh, Nfft, M);
    errors++;
  }
  std::printf("params: fs_up=%.6g N_fft=%g M=%g B=%.6g T_up=%.6g\n",
              p_fs_up, p_Nfft, p_M, p_B, p_Tup);

  std::vector<uint32_t> up_words(kRows * kCh);
  std::vector<uint32_t> cw_words(kRows * kCh);
  std::vector<uint32_t> down_words(kRows * kCh);
  {
    std::ifstream f(input_csv.c_str());
    if (!f) {
      std::printf("ERROR: cannot read %s\n", input_csv.c_str());
      return 1;
    }
    std::string line;
    std::getline(f, line); // header
    int idx = 0;
    int bad_order = 0;
    while (std::getline(f, line)) {
      if (line.empty()) continue;
      int ch = 0, bin = 0;
      unsigned int u = 0, c = 0, d = 0;
      if (std::sscanf(line.c_str(), "%d,%d,%x,%x,%x", &ch, &bin, &u, &c, &d) != 5) {
        std::printf("ERROR: malformed input CSV line: %s\n", line.c_str());
        return 1;
      }
      int exp_ch = idx / kRows;
      int exp_bin = idx % kRows;
      if (ch != exp_ch || bin != exp_bin) bad_order++;
      if (idx >= kRows * kCh) {
        std::printf("ERROR: too many rows in input CSV\n");
        return 1;
      }
      up_words[idx] = (uint32_t)u;
      cw_words[idx] = (uint32_t)c;
      down_words[idx] = (uint32_t)d;
      idx++;
    }
    if (idx != kRows * kCh) {
      std::printf("ERROR: input CSV has %d rows, expected %d\n", idx, kRows * kCh);
      return 1;
    }
    if (bad_order) {
      std::printf("ERROR: %d input CSV rows not in channel-major order\n", bad_order);
      errors++;
    }
    std::printf("Loaded %s (%d samples x 3 segments)\n", input_csv.c_str(), idx);
  }

  // ---------------------------------------------------------------------
  // 1. Run AngleFFTComponent collector on UP/DOWN range-FFT streams.
  // ---------------------------------------------------------------------
  static angle_cint16 buffer_up[kBufWords];
  static angle_cint16 buffer_down[kBufWords];
  static ap_uint<128> mask_up[kRows];
  static ap_uint<128> mask_down[kRows];
  for (int i = 0; i < kRows; ++i) {
    mask_up[i] = 0;
    mask_down[i] = 0;
  }

  {
    hls::stream<ap_uint<32>> s_up, s_down;
    for (int i = 0; i < kRows * kCh; ++i) {
      s_up.write(ap_uint<32>(up_words[i]));
      s_down.write(ap_uint<32>(down_words[i]));
    }
    anglefft::collector(s_up, s_down, buffer_up, buffer_down);
    if (!s_up.empty() || !s_down.empty()) {
      std::printf("ERROR: AngleFFT collector left input words unread\n");
      errors++;
    }
    std::printf("AngleFFT collector filled %d x %d UP/DOWN buffers\n", kRows, kCh);
  }

  // ---------------------------------------------------------------------
  // 2. Obtain the angle-FFT work list using the actual PairProcessor
  //    power accumulation, mask generator, and anglefft_chooser.
  // ---------------------------------------------------------------------
  static ap_uint<64> prefix_acc[kRows];
  static ap_uint<32> up_powers[kRows];
  static ap_uint<32> cw_powers[kRows];
  static ap_uint<32> down_powers[kRows];

  auto run_prefix_power = [&](const std::vector<uint32_t>& words,
                              ap_uint<32>* out_powers) {
    for (int i = 0; i < kRows; ++i) prefix_acc[i] = 0;
    hls::stream<ap_uint<32>> s;
    for (int i = 0; i < kRows * kCh; ++i) s.write(ap_uint<32>(words[i]));
    accumulate_power(s, prefix_acc);
    for (int i = 0; i < kRows; ++i)
      out_powers[i] = (ap_uint<32>)(prefix_acc[i] >> kPowerShift);
    return s.empty();
  };

  if (!run_prefix_power(up_words, up_powers) ||
      !run_prefix_power(cw_words, cw_powers) ||
      !run_prefix_power(down_words, down_powers)) {
    std::printf("ERROR: prefix accumulate_power left input unread\n");
    errors++;
  }

  ap_uint<2048> prefix_up_mask =
      mask_generator(up_powers, kNoiseFactor);
  ap_uint<2048> prefix_cw_mask =
      mask_generator(cw_powers, kNoiseFactor);
  ap_uint<2048> prefix_down_mask =
      mask_generator(down_powers, kNoiseFactor);
  std::printf("Range masks: UP=%d CW=%d DOWN=%d peaks\n",
              bit_count_mask(prefix_up_mask),
              bit_count_mask(prefix_cw_mask),
              bit_count_mask(prefix_down_mask));

  std::vector<uint16_t> work_items;
  {
    hls::stream<ap_uint<16>> work_stream;
    anglefft_chooser(prefix_up_mask, prefix_down_mask, work_stream);
    while (!work_stream.empty())
      work_items.push_back((uint16_t)work_stream.read().to_uint());
  }
  if (work_items.empty() || work_items.back() != 0xFFFFu) {
    std::printf("ERROR: anglefft_chooser did not terminate with 0xFFFF\n");
    errors++;
  }
  std::printf("AngleFFT work items: %d (including 0xFFFF terminator)\n",
              (int)work_items.size());

  // ---------------------------------------------------------------------
  // 3. Run AngleFFTComponent fft() framer/rx/mask path on those work rows
  //    and then the actual AngleFFTComponent writeback() to mm_angle.
  // ---------------------------------------------------------------------
  const int n_frames = (int)work_items.size() > 0 ? (int)work_items.size() - 1 : 0;
  {
    // Write the work rows, run them through the real AIE x86sim 128-point
    // angle FFTs (via run_aie_angle_fft.py), and load the result beats.
    bool work_ok = true;
    for (int f = 0; f < n_frames; ++f) {
      uint16_t item = work_items[f];
      int row = (int)(item & 0x7FFu);
      if (row < 0 || row >= kRows) {
        std::printf("ERROR: invalid work item 0x%04x\n", (unsigned)item);
        errors++;
        work_ok = false;
      }
    }
    if (work_ok && !write_angle_work(angle_work_path, work_items,
                                     buffer_up, buffer_down)) {
      std::printf("ERROR: cannot write %s\n", angle_work_path.c_str());
      errors++;
      work_ok = false;
    }
    std::vector<ap_uint<128>> aie_beats;
    if (work_ok) {
      std::string cmd = "python3 " + aie_helper_path +
                        " --work " + angle_work_path +
                        " --results " + angle_results_path;
      std::printf("Running AIE x86sim angle FFT helper on %d work rows...\n", n_frames);
      std::fflush(stdout);
      int rc = std::system(cmd.c_str());
      int status = -1;
      if (rc != -1 && WIFEXITED(rc)) status = WEXITSTATUS(rc);
      if (status != 0) {
        std::printf("ERROR: AIE angle FFT helper failed (status %d)\n", status);
        errors++;
        work_ok = false;
      } else if (!read_aie_angle_results(angle_results_path, n_frames, aie_beats)) {
        std::printf("ERROR: cannot load %s\n", angle_results_path.c_str());
        errors++;
        work_ok = false;
      }
    }

    if ((int)aie_beats.size() != n_frames * (kCh / 4)) {
      std::printf("FAIL: AIE angle-FFT step did not produce usable results\n");
      return 1;
    }

    hls::stream<ap_uint<32>> req;
    hls::stream<ap_uint<128>> out_fft; // to AIE (drained/checked)
    hls::stream<ap_uint<128>> in_fft;  // from AIE (actual x86sim results)
    hls::stream<ap_uint<32>> out;      // fft_rx output: 128 values + 4 mask words

    for (int f = 0; f < n_frames; ++f) {
      uint16_t item = work_items[f];
      bool is_down = ((item >> 15) & 1u) != 0;
      int row = (int)(item & 0x7FFu);
      angle_cint16* buf = is_down ? buffer_down : buffer_up;

      req.write(ap_uint<32>(1)); // kFftCmdFrame
      for (int w = 0; w < kCh; ++w)
        req.write(ap_uint<32>(pack_sample((int)buf[row * kCh + w].real().to_int(),
                                          (int)buf[row * kCh + w].imag().to_int())));
    }
    req.write(ap_uint<32>(0)); // kFftCmdStop
    for (size_t i = 0; i < aie_beats.size(); ++i)
      in_fft.write(aie_beats[i]);

    anglefft::fft(out_fft, in_fft, req, out);

    if (!req.empty() || !in_fft.empty()) {
      std::printf("ERROR: AngleFFT fft() left request/in_fft unread\n");
      errors++;
    }
    long expected_beats = (long)n_frames * (kCh / 4);
    long got_beats = 0;
    while (!out_fft.empty()) { (void)out_fft.read(); got_beats++; }
    if (got_beats != expected_beats) {
      std::printf("ERROR: AngleFFT fft() emitted %ld out_fft beats, expected %ld\n",
                  got_beats, expected_beats);
      errors++;
    }

    for (int f = 0; f < n_frames; ++f) {
      uint16_t item = work_items[f];
      bool is_down = ((item >> 15) & 1u) != 0;
      int row = (int)(item & 0x7FFu);
      angle_cint16* buf = is_down ? buffer_down : buffer_up;
      ap_uint<128>* masks = is_down ? mask_down : mask_up;

      for (int w = 0; w < kCh; ++w) {
        if (out.empty()) {
          std::printf("ERROR: fft_rx output ended early at frame %d word %d\n", f, w);
          errors++;
          break;
        }
        ap_uint<32> word = out.read();
        uint32_t bits = word.to_uint();
        buf[row * kCh + w].real((ap_int<16>)(int16_t)unpack_i16(bits & 0xFFFFu));
        buf[row * kCh + w].imag((ap_int<16>)(int16_t)unpack_i16((bits >> 16) & 0xFFFFu));
      }
      ap_uint<128> m = 0;
      if (out.size() >= 4) {
        ap_uint<32> w0 = out.read();
        ap_uint<32> w1 = out.read();
        ap_uint<32> w2 = out.read();
        ap_uint<32> w3 = out.read();
        m.range(31, 0)   = w0;
        m.range(63, 32)  = w1;
        m.range(95, 64)  = w2;
        m.range(127, 96) = w3;
      } else {
        std::printf("ERROR: fft_rx output missing mask words at frame %d\n", f);
        errors++;
      }
      masks[row] = m;
    }
    if (!out.empty()) {
      std::printf("ERROR: fft_rx left %zu extra output words\n", out.size());
      errors++;
    }
    std::printf("AngleFFT fft() processed %d work rows using AIE x86sim results\n",
                n_frames);
  }

  std::vector<ap_uint<32>> mm_angle((size_t)kAngleWbWords);
  for (size_t i = 0; i < mm_angle.size(); ++i) mm_angle[i] = 0;
  anglefft::writeback(mm_angle.data(), buffer_up, buffer_down, mask_up, mask_down);
  std::printf("AngleFFT writeback image: %ld words (%.2f MB)\n",
              kAngleWbWords, (double)kAngleWbWords * 4.0 / 1e6);

  // ---------------------------------------------------------------------
  // 4. Run PairProcessorComponent::kernel end to end with the synchronous
  //    AngleFFT responder delegate serving the writeback image.
  // ---------------------------------------------------------------------
  const int kMmWords = 1 + 2 * kMaxStoredPairs + 4;
  std::vector<ap_uint<32>> mm_pairs((size_t)kMmWords);
  for (int i = 0; i < kMmWords; ++i) mm_pairs[i] = 0;

  hls::stream<ap_uint<32>> s_up, s_cw, s_down;
  for (int i = 0; i < kRows * kCh; ++i) {
    s_up.write(ap_uint<32>(up_words[i]));
    s_cw.write(ap_uint<32>(cw_words[i]));
    s_down.write(ap_uint<32>(down_words[i]));
  }
  hls::stream<ap_uint<16>> out_u16;
  hls::stream<ap_uint<32>> request_out;
  hls::stream<ap_uint<32>> response_in;

  AngleResponder responder(response_in, mm_angle);
  request_out.set_delegate(&responder);

  kernel(s_up, s_cw, s_down, out_u16, request_out, response_in, mm_pairs.data());

  if (!s_up.empty() || !s_cw.empty() || !s_down.empty()) {
    std::printf("ERROR: PairProcessor kernel left input stream words unread\n");
    errors++;
  }
  if (!response_in.empty()) {
    std::printf("ERROR: response_in has %zu unconsumed words\n", response_in.size());
    errors++;
  }
  if (!responder.saw_end) {
    std::printf("ERROR: AngleFFT responder never saw the end request\n");
    errors++;
  }
  std::printf("PairProcessor kernel done: AngleFFT requests=%ld (mask=%ld values=%ld end=%d)\n",
              responder.n_requests, responder.n_mask, responder.n_values,
              responder.saw_end ? 1 : 0);

  std::vector<uint16_t> kernel_work;
  while (!out_u16.empty())
    kernel_work.push_back((uint16_t)out_u16.read().to_uint());
  bool work_match = (kernel_work == work_items);
  if (!work_match) {
    std::printf("ERROR: kernel out_u16 work list differs from precomputed list (%zu vs %zu)\n",
                kernel_work.size(), work_items.size());
    errors++;
  } else {
    std::printf("kernel out_u16 work list matches precomputed AngleFFT work list\n");
  }

  int n_accepted = (int)mm_pairs[0].to_uint();
  if (n_accepted < 0 || n_accepted > kMaxStoredPairs) {
    std::printf("ERROR: invalid accepted-pair count %d\n", n_accepted);
    errors++;
    n_accepted = 0;
  }
  std::printf("PairProcessor storeback: %d accepted pairs (cost <= %.2f)\n",
              n_accepted, (double)kCostThreshold);

  // ---------------------------------------------------------------------
  // 5. Testbench-side sorting, greedy bipartite matching, reconstruction.
  // ---------------------------------------------------------------------
  std::vector<Candidate> cands;
  cands.reserve((size_t)n_accepted);
  for (int i = 0; i < n_accepted; ++i) {
    uint32_t pair_word = mm_pairs[1 + 2 * i].to_uint();
    uint32_t cost_bits = mm_pairs[2 + 2 * i].to_uint();
    float cost;
    std::memcpy(&cost, &cost_bits, sizeof(cost));
    Candidate c;
    c.up_raw = (int)(pair_word & 0xFFFFu);
    c.down_raw = (int)((pair_word >> 16) & 0xFFFFu);
    c.cost = cost;
    if (c.up_raw < 0 || c.up_raw >= kRows || c.down_raw < 0 || c.down_raw >= kRows) {
      std::printf("ERROR: accepted pair %d has out-of-range bins (%d,%d)\n",
                  i, c.up_raw, c.down_raw);
      errors++;
    }
    cands.push_back(c);
  }

  // Sort accepted pairs by combined cost ascending (best first), tie-break by
  // UP/DOWN bin for deterministic order.
  std::sort(cands.begin(), cands.end(), [](const Candidate& a, const Candidate& b) {
    if (a.cost < b.cost) return true;
    if (b.cost < a.cost) return false;
    if (a.up_raw != b.up_raw) return a.up_raw < b.up_raw;
    return a.down_raw < b.down_raw;
  });

  // Greedy bipartite matching: accept a pair only if neither its UP nor its
  // DOWN peak has been used yet.
  std::vector<char> used_up(kRows, 0), used_down(kRows, 0);
  std::vector<char> cand_matched(cands.size(), 0);
  std::vector<Candidate> matched;
  for (size_t i = 0; i < cands.size(); ++i) {
    const Candidate& c = cands[i];
    if (c.up_raw < 0 || c.up_raw >= kRows ||
        c.down_raw < 0 || c.down_raw >= kRows)
      continue;
    if (!used_up[c.up_raw] && !used_down[c.down_raw]) {
      used_up[c.up_raw] = 1;
      used_down[c.down_raw] = 1;
      cand_matched[i] = 1;
      matched.push_back(c);
    }
  }
  std::printf("Greedy matching: %d accepted candidates -> %d matched pairs\n",
              (int)cands.size(), (int)matched.size());

  const double df_up = p_fs_up / p_Nfft;
  const double range_scale = p_c * p_Tup / (2.0 * p_B);

  auto reconstruct_point = [&](const Candidate& c, int match_idx) -> Detection {
    Detection d;
    d.match_index = match_idx;
    d.up_raw = c.up_raw;
    d.down_raw = c.down_raw;
    d.cost = (double)c.cost;
    double ku = (double)signed_bin(c.up_raw, Nfft);
    double kd = (double)signed_bin(c.down_raw, Nfft);
    double f_up_hz = ku * df_up;
    double f_down_hz = kd * df_up;
    double f_range_hz = 0.5 * (f_up_hz - f_down_hz);
    d.range_m = range_scale * f_range_hz;
    d.velocity_mps = p_lambda / 4.0 * (f_up_hz + f_down_hz);

    // Recover angle from the AngleFFT writeback masks and buffers.
    std::vector<int> up_peaks, dn_peaks;
    for (int a = 0; a < M; ++a) {
      if (wb_mask_bit(mm_angle, kMaskUpOff, c.up_raw, a)) up_peaks.push_back(a);
      if (wb_mask_bit(mm_angle, kMaskDownOff, c.down_raw, a)) dn_peaks.push_back(a);
    }

    double best_corr = -1.0;
    double best_sum = -1.0;
    int best_au = -1, best_ad = -1;
    for (size_t iu = 0; iu < up_peaks.size(); ++iu) {
      for (size_t id = 0; id < dn_peaks.size(); ++id) {
        int au = up_peaks[iu];
        int ad = dn_peaks[id];
        if (std::abs(au - ad) > 1) continue;
        double cor = corr5_writeback(mm_angle, kBufUpOff, c.up_raw, au,
                                     kBufDownOff, c.down_raw, ad);
        double sum = wb_row_power(mm_angle, kBufUpOff, c.up_raw, au) +
                     wb_row_power(mm_angle, kBufDownOff, c.down_raw, ad);
        if (cor > best_corr || (cor == best_corr && sum > best_sum)) {
          best_corr = cor;
          best_sum = sum;
          best_au = au;
          best_ad = ad;
        }
      }
    }

    d.angle_fallback = 0;
    if (best_au < 0) {
      // No mask-matched angle peak (should not happen for accepted pairs with
      // a finite angle cost).  Fall back to strongest power bin in each row.
      d.angle_fallback = 1;
      best_corr = 0.0;
      best_au = 0;
      best_ad = 0;
      double max_u = -1.0, max_d = -1.0;
      for (int a = 0; a < M; ++a) {
        double pu = wb_row_power(mm_angle, kBufUpOff, c.up_raw, a);
        double pd = wb_row_power(mm_angle, kBufDownOff, c.down_raw, a);
        if (pu > max_u) { max_u = pu; best_au = a; }
        if (pd > max_d) { max_d = pd; best_ad = a; }
      }
    }

    d.angle_bin_up = best_au;
    d.angle_bin_dn = best_ad;
    d.angle_corr = best_corr;
    d.angle_up_deg = angle_from_wb_bin(mm_angle, kBufUpOff, c.up_raw, best_au, M);
    d.angle_dn_deg = angle_from_wb_bin(mm_angle, kBufDownOff, c.down_raw, best_ad, M);
    d.angle_deg = 0.5 * (d.angle_up_deg + d.angle_dn_deg);
    return d;
  };

  // Candidate CSV (all accepted pairs, sorted, with matched flag).
  {
    std::ofstream f(candidates_csv.c_str());
    if (!f) {
      std::printf("ERROR: cannot write %s\n", candidates_csv.c_str());
      errors++;
    } else {
      f << "rank,up_raw_bin,down_raw_bin,cost,range_m,velocity_mps,matched\n";
      f.setf(std::ios::fixed);
      f.precision(6);
      for (size_t i = 0; i < cands.size(); ++i) {
        const Candidate& c = cands[i];
        double ku = (double)signed_bin(c.up_raw, Nfft);
        double kd = (double)signed_bin(c.down_raw, Nfft);
        double f_up_hz = ku * df_up;
        double f_down_hz = kd * df_up;
        double range_m = range_scale * 0.5 * (f_up_hz - f_down_hz);
        double vel = p_lambda / 4.0 * (f_up_hz + f_down_hz);
        f << (i + 1) << "," << c.up_raw << "," << c.down_raw << "," << c.cost
          << "," << range_m << "," << vel << "," << (int)cand_matched[i] << "\n";
      }
    }
    std::printf("Wrote %s\n", candidates_csv.c_str());
  }

  // Matched detection points CSV.
  std::vector<Detection> detections;
  detections.reserve(matched.size());
  for (size_t i = 0; i < matched.size(); ++i)
    detections.push_back(reconstruct_point(matched[i], (int)i + 1));

  {
    std::ofstream f(output_csv.c_str());
    if (!f) {
      std::printf("ERROR: cannot write %s\n", output_csv.c_str());
      errors++;
    } else {
      f << "point_index,up_raw_bin,down_raw_bin,up_signed_bin,down_signed_bin,"
           "cost,range_m,velocity_mps,angle_bin_up,angle_bin_dn,"
           "angle_up_deg,angle_dn_deg,angle_deg,angle_corr,angle_fallback\n";
      f.setf(std::ios::fixed);
      f.precision(6);
      for (size_t i = 0; i < detections.size(); ++i) {
        const Detection& d = detections[i];
        f << (i + 1) << "," << d.up_raw << "," << d.down_raw << ","
          << signed_bin(d.up_raw, Nfft) << "," << signed_bin(d.down_raw, Nfft) << ","
          << d.cost << "," << d.range_m << "," << d.velocity_mps << ","
          << d.angle_bin_up << "," << d.angle_bin_dn << ","
          << d.angle_up_deg << "," << d.angle_dn_deg << "," << d.angle_deg << ","
          << d.angle_corr << "," << d.angle_fallback << "\n";
      }
    }
    std::printf("Wrote %s\n", output_csv.c_str());
  }

  std::printf("Detection points: %d\n", (int)detections.size());
  for (size_t i = 0; i < detections.size() && i < 12; ++i) {
    const Detection& d = detections[i];
    std::printf("  pt %2zu: up %4d dn %4d cost %.3f range %7.2f m v %+7.2f m/s "
                "angle %+6.2f deg (corr %.3f%s)\n",
                i + 1, d.up_raw, d.down_raw, d.cost, d.range_m, d.velocity_mps,
                d.angle_deg, d.angle_corr, d.angle_fallback ? " FALLBACK" : "");
  }

  std::printf("%s: %d infrastructure errors\n", errors ? "FAIL" : "PASS", errors);
  return errors ? 1 : 0;
}
