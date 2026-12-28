// hex_to_points.cpp - post-process co-simulation outputs into detection points.
//
// Reads:
//   pair_out.hex   : count n (line 1), then 2n words:
//                      pair word: UP bin [15:0], DOWN bin [31:16]
//                      cost word: IEEE-754 float bits
//   angle_out.hex  : AngleFFT writeback image, 540672 words:
//                      buffer_up   [0, 262144)
//                      buffer_down [262144, 524288)
//                      mask_up     [524288, 532480)
//                      mask_down   [532480, 540672)
//                    buffer index = range_bin*128 + angle_bin, packed cint16
//                    (real [15:0], imag [31:16]); mask = 4 words per row, LSB first
//   sim_params.csv : key,value waveform/FFT scalars (c, lambda, fs_adc_up,
//                    N_fft, M, B, T_up)
//
// Processing (same as PairProcessorComponent/sim/tb_e2e.cpp):
//   1. sort accepted pairs by cost ascending, tie-break by UP then DOWN bin
//   2. greedy bipartite matching on unused UP/DOWN range bins
//   3. reconstruct range/velocity from signed range bins
//   4. recover angles from the AngleFFT writeback masks/buffers: pick the
//      mask-peak pair (|au-ad| <= 1) with best 5-bin power correlation,
//      fall back to strongest power bins if no mask pair exists, then apply
//      parabolic interpolation and asin angle mapping
//
// Writes:
//   <out-dir>/e2e_candidates.csv  (all accepted pairs, sorted, matched flag)
//   <out-dir>/e2e_output.csv      (matched detections)

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

constexpr int kRows = 2048;
constexpr int kCh = 128;
constexpr long kBufWords = static_cast<long>(kRows) * kCh; // 262144
constexpr long kMaskRowWords = static_cast<long>(kRows) * 4; // 8192
constexpr long kAngleWbWords = 2L * kBufWords + 2L * kMaskRowWords; // 540672

constexpr long kBufUpOff = 0;
constexpr long kBufDownOff = kBufWords;
constexpr long kMaskUpOff = 2L * kBufWords;
constexpr long kMaskDownOff = 2L * kBufWords + kMaskRowWords;

constexpr int kMaxStoredPairs = 2048;
constexpr double kPi = 3.14159265358979323846;

struct Options {
  std::string pair_path = "integration_project/cosim/out/pair_out.hex";
  std::string angle_path = "integration_project/cosim/out/angle_out.hex";
  std::string params_path = "PairProcessorComponent/sim/data/sim_params.csv";
  std::string out_dir = "HexHandlers/out";
  bool pair_set = false;
  bool angle_set = false;
  bool params_set = false;
  bool out_dir_set = false;
};

struct Candidate {
  int up_raw;
  int down_raw;
  float cost;
};

struct Detection {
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

std::string trim(const std::string& s) {
  size_t begin = 0;
  size_t end = s.size();
  while (begin < end &&
         (s[begin] == ' ' || s[begin] == '\t' || s[begin] == '\r' ||
          s[begin] == '\n')) {
    ++begin;
  }
  while (end > begin &&
         (s[end - 1] == ' ' || s[end - 1] == '\t' || s[end - 1] == '\r' ||
          s[end - 1] == '\n')) {
    --end;
  }
  return s.substr(begin, end - begin);
}

bool parse_hex32(const std::string& token, uint32_t& out) {
  std::string s = trim(token);
  if (s.size() >= 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X'))
    s = s.substr(2);
  if (s.empty() || s.size() > 8) return false;
  uint32_t value = 0;
  for (char c : s) {
    uint32_t digit = 0;
    if (c >= '0' && c <= '9')
      digit = static_cast<uint32_t>(c - '0');
    else if (c >= 'a' && c <= 'f')
      digit = static_cast<uint32_t>(c - 'a' + 10);
    else if (c >= 'A' && c <= 'F')
      digit = static_cast<uint32_t>(c - 'A' + 10);
    else
      return false;
    value = (value << 4) | digit;
  }
  out = value;
  return true;
}

void print_usage(const char* argv0) {
  std::cout
      << "Usage: " << argv0 << " [options] [pair_out.hex] [angle_out.hex] "
         "[sim_params.csv]\n"
      << "\n"
      << "Sort accepted pairs, run greedy bipartite matching, reconstruct\n"
      << "range/velocity, and recover angle points from the AngleFFT writeback.\n"
      << "\n"
      << "Options:\n"
      << "  --pair PATH       pair_out.hex\n"
      << "                    (default: integration_project/cosim/out/pair_out.hex)\n"
      << "  --angle PATH      angle_out.hex\n"
      << "                    (default: integration_project/cosim/out/angle_out.hex)\n"
      << "  --params PATH     sim_params.csv\n"
      << "                    (default: PairProcessorComponent/sim/data/sim_params.csv)\n"
      << "  -o, --out-dir DIR output directory for e2e_candidates.csv and\n"
      << "                    e2e_output.csv (default: HexHandlers/out)\n"
      << "  -h, --help        show this help\n"
      << "\n"
      << "Defaults are relative to the project root.\n";
}

bool parse_args(int argc, char** argv, Options& opt, bool& show_help) {
  show_help = false;
  std::vector<std::string> positional;
  auto take_option_value = [&](const std::string& arg, int& i,
                               std::string& out) -> bool {
    if (i + 1 >= argc) {
      std::cerr << "hex_to_points: error: missing value for " << arg << "\n";
      return false;
    }
    out = argv[++i];
    return true;
  };

  for (int i = 1; i < argc; ++i) {
    std::string arg = argv[i];
    if (arg == "-h" || arg == "--help") {
      show_help = true;
      return true;
    }
    if (arg == "--pair" || arg == "--angle" || arg == "--params" ||
        arg == "-o" || arg == "--out-dir") {
      std::string value;
      if (!take_option_value(arg, i, value)) return false;
      if (arg == "--pair") {
        opt.pair_path = value;
        opt.pair_set = true;
      } else if (arg == "--angle") {
        opt.angle_path = value;
        opt.angle_set = true;
      } else if (arg == "--params") {
        opt.params_path = value;
        opt.params_set = true;
      } else {
        opt.out_dir = value;
        opt.out_dir_set = true;
      }
      continue;
    }
    bool matched_equals = false;
    const std::pair<const char*, std::string*> equals_opts[] = {
        {"--pair=", &opt.pair_path},
        {"--angle=", &opt.angle_path},
        {"--params=", &opt.params_path},
        {"--out-dir=", &opt.out_dir},
    };
    for (const auto& entry : equals_opts) {
      const std::string prefix(entry.first);
      if (arg.rfind(prefix, 0) == 0) {
        *entry.second = arg.substr(prefix.size());
        if (prefix == "--pair=")
          opt.pair_set = true;
        else if (prefix == "--angle=")
          opt.angle_set = true;
        else if (prefix == "--params=")
          opt.params_set = true;
        else
          opt.out_dir_set = true;
        matched_equals = true;
        break;
      }
    }
    if (matched_equals) continue;
    if (!arg.empty() && arg[0] == '-') {
      std::cerr << "hex_to_points: error: unknown option " << arg << "\n";
      return false;
    }
    positional.push_back(arg);
  }

  if (positional.size() > 3) {
    std::cerr << "hex_to_points: error: too many positional arguments\n";
    return false;
  }
  if (!positional.empty()) {
    if (opt.pair_set) {
      std::cerr << "hex_to_points: error: pair input specified twice\n";
      return false;
    }
    opt.pair_path = positional[0];
  }
  if (positional.size() > 1) {
    if (opt.angle_set) {
      std::cerr << "hex_to_points: error: angle input specified twice\n";
      return false;
    }
    opt.angle_path = positional[1];
  }
  if (positional.size() > 2) {
    if (opt.params_set) {
      std::cerr << "hex_to_points: error: params input specified twice\n";
      return false;
    }
    opt.params_path = positional[2];
  }
  if (opt.pair_path.empty() || opt.angle_path.empty() ||
      opt.params_path.empty() || opt.out_dir.empty()) {
    std::cerr << "hex_to_points: error: paths must not be empty\n";
    return false;
  }
  return true;
}

std::map<std::string, double> read_params(const std::string& path) {
  std::ifstream f(path);
  if (!f) throw std::runtime_error("cannot open params CSV: " + path);

  std::map<std::string, double> params;
  std::string line;
  bool header = true;
  long line_no = 0;
  while (std::getline(f, line)) {
    ++line_no;
    std::string s = trim(line);
    if (s.empty()) continue;
    if (header) {
      header = false;
      continue;
    }
    size_t comma = s.find(',');
    if (comma == std::string::npos) {
      throw std::runtime_error(path + ":" + std::to_string(line_no) +
                               ": expected key,value");
    }
    std::string key = trim(s.substr(0, comma));
    std::string val = trim(s.substr(comma + 1));
    if (key.empty() || val.empty()) {
      throw std::runtime_error(path + ":" + std::to_string(line_no) +
                               ": empty key or value");
    }
    size_t pos = 0;
    double v = 0.0;
    try {
      v = std::stod(val, &pos);
    } catch (const std::exception&) {
      throw std::runtime_error(path + ":" + std::to_string(line_no) +
                               ": invalid number '" + val + "'");
    }
    if (pos != val.size() || !std::isfinite(v)) {
      throw std::runtime_error(path + ":" + std::to_string(line_no) +
                               ": invalid number '" + val + "'");
    }
    params[key] = v;
  }
  if (f.bad()) throw std::runtime_error("read failure on " + path);
  if (header) throw std::runtime_error("params CSV is empty: " + path);
  return params;
}

std::vector<uint32_t> read_hex_file(const std::string& path) {
  std::ifstream f(path);
  if (!f) throw std::runtime_error("cannot open hex file: " + path);

  std::vector<uint32_t> words;
  std::string line;
  long line_no = 0;
  while (std::getline(f, line)) {
    ++line_no;
    std::string s = trim(line);
    if (s.empty()) continue;
    uint32_t value = 0;
    if (!parse_hex32(s, value)) {
      throw std::runtime_error(path + ":" + std::to_string(line_no) +
                               ": invalid 32-bit hex word '" + s + "'");
    }
    words.push_back(value);
  }
  if (f.bad()) throw std::runtime_error("read failure on " + path);
  return words;
}

// ---------------------------------------------------------------------------
// AngleFFT writeback accessors (mirror tb_e2e.cpp exactly).
// ---------------------------------------------------------------------------
int16_t unpack_i16(uint32_t u) {
  if (u & 0x8000u) return static_cast<int16_t>(static_cast<int>(u) - 65536);
  return static_cast<int16_t>(u);
}

double wb_power_word(uint32_t v) {
  const int re = static_cast<int>(unpack_i16(v & 0xFFFFu));
  const int im = static_cast<int>(unpack_i16((v >> 16) & 0xFFFFu));
  return static_cast<double>(re) * re + static_cast<double>(im) * im;
}

double wb_row_power(const std::vector<uint32_t>& wb, long buf_off, int row,
                    int bin) {
  if (bin < 0 || bin >= kCh) return 0.0;
  return wb_power_word(wb[static_cast<size_t>(buf_off +
                                             static_cast<long>(row) * kCh +
                                             bin)]);
}

bool wb_mask_bit(const std::vector<uint32_t>& wb, long mask_off, int row,
                 int bit) {
  if (bit < 0 || bit >= kCh) return false;
  const uint32_t w =
      wb[static_cast<size_t>(mask_off + static_cast<long>(row) * 4 +
                             (bit >> 5))];
  return ((w >> (bit & 31)) & 1u) != 0;
}

double corr5_writeback(const std::vector<uint32_t>& wb, long off_a, int row_a,
                       int centre_a, long off_b, int row_b, int centre_b) {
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
double angle_from_wb_bin(const std::vector<uint32_t>& wb, long buf_off, int row,
                         int raw_bin, int M) {
  int s = (raw_bin + M / 2) % M; // shifted 0-based index
  double delta = 0.0;
  if (s > 0 && s < M - 1) {
    double y1 = wb_row_power(wb, buf_off, row, (raw_bin - 1 + M) % M);
    double y2 = wb_row_power(wb, buf_off, row, raw_bin);
    double y3 = wb_row_power(wb, buf_off, row, (raw_bin + 1) % M);
    double den = y1 - 2.0 * y2 + y3;
    if (std::fabs(den) > 1e-300) delta = 0.5 * (y1 - y3) / den;
    if (delta < -0.5) delta = -0.5;
    if (delta > 0.5) delta = 0.5;
  }
  double k_center =
      (raw_bin < M / 2) ? static_cast<double>(raw_bin)
                        : static_cast<double>(raw_bin - M);
  k_center += delta;
  double sn = 2.0 * k_center / static_cast<double>(M);
  if (sn < -1.0) sn = -1.0;
  if (sn > 1.0) sn = 1.0;
  return -std::asin(sn) * 180.0 / kPi;
}

int signed_bin(int raw, int N) {
  return (raw < N / 2) ? raw : raw - N;
}

int run(int argc, char** argv) {
  Options opt;
  bool show_help = false;
  if (!parse_args(argc, argv, opt, show_help)) return 2;
  if (show_help) {
    print_usage(argv[0]);
    return 0;
  }

  // ---------------------------------------------------------------------
  // Parameters.
  // ---------------------------------------------------------------------
  std::map<std::string, double> params = read_params(opt.params_path);
  auto require_param = [&](const char* key) -> double {
    auto it = params.find(key);
    if (it == params.end())
      throw std::runtime_error("missing parameter '" + std::string(key) +
                               "' in " + opt.params_path);
    return it->second;
  };
  const double p_c = require_param("c");
  const double p_lambda = require_param("lambda");
  const double p_fs_up = require_param("fs_adc_up");
  const double p_Nfft = require_param("N_fft");
  const double p_M = require_param("M");
  const double p_B = require_param("B");
  const double p_Tup = require_param("T_up");

  if (p_Nfft != static_cast<double>(kRows) ||
      p_M != static_cast<double>(kCh)) {
    throw std::runtime_error("expected N_fft=" + std::to_string(kRows) +
                             " M=" + std::to_string(kCh) + " in " +
                             opt.params_path);
  }
  const int Nfft = static_cast<int>(p_Nfft);
  const int M = static_cast<int>(p_M);

  // ---------------------------------------------------------------------
  // Pair results (count line, then pair/cost word pairs).
  // ---------------------------------------------------------------------
  std::vector<uint32_t> pair_words = read_hex_file(opt.pair_path);
  if (pair_words.empty())
    throw std::runtime_error("empty pair file: " + opt.pair_path);
  const uint32_t n_accepted = pair_words[0];
  if (n_accepted > static_cast<uint32_t>(kMaxStoredPairs)) {
    throw std::runtime_error("pair count " + std::to_string(n_accepted) +
                             " exceeds maximum " +
                             std::to_string(kMaxStoredPairs) + " in " +
                             opt.pair_path);
  }
  const size_t expected_pair_words = 1u + 2u * static_cast<size_t>(n_accepted);
  if (pair_words.size() != expected_pair_words) {
    throw std::runtime_error(
        "pair file " + opt.pair_path + " has " +
        std::to_string(pair_words.size()) + " words, expected " +
        std::to_string(expected_pair_words) + " for count " +
        std::to_string(n_accepted));
  }

  std::vector<Candidate> cands;
  cands.reserve(n_accepted);
  for (uint32_t i = 0; i < n_accepted; ++i) {
    const uint32_t pair_word = pair_words[1u + 2u * i];
    const uint32_t cost_bits = pair_words[2u + 2u * i];
    Candidate c;
    c.up_raw = static_cast<int>(pair_word & 0xFFFFu);
    c.down_raw = static_cast<int>((pair_word >> 16) & 0xFFFFu);
    if (c.up_raw >= kRows || c.down_raw >= kRows) {
      throw std::runtime_error("pair " + std::to_string(i) +
                               " has out-of-range bins (up=" +
                               std::to_string(c.up_raw) + ", down=" +
                               std::to_string(c.down_raw) + ")");
    }
    float cost = 0.0f;
    std::memcpy(&cost, &cost_bits, sizeof(cost));
    if (!std::isfinite(cost)) {
      char bits_hex[16];
      std::snprintf(bits_hex, sizeof(bits_hex), "%08x", cost_bits);
      throw std::runtime_error("pair " + std::to_string(i) +
                               " has non-finite cost bits 0x" + bits_hex);
    }
    c.cost = cost;
    cands.push_back(c);
  }

  // ---------------------------------------------------------------------
  // AngleFFT writeback image.
  // ---------------------------------------------------------------------
  std::vector<uint32_t> wb = read_hex_file(opt.angle_path);
  if (wb.size() != static_cast<size_t>(kAngleWbWords)) {
    throw std::runtime_error(
        "angle file " + opt.angle_path + " has " + std::to_string(wb.size()) +
        " words, expected " + std::to_string(kAngleWbWords));
  }

  // ---------------------------------------------------------------------
  // Sort by cost ascending, tie-break by UP/DOWN bin.
  // ---------------------------------------------------------------------
  std::sort(cands.begin(), cands.end(),
            [](const Candidate& a, const Candidate& b) {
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
  matched.reserve(cands.size());
  for (size_t i = 0; i < cands.size(); ++i) {
    const Candidate& c = cands[i];
    if (c.up_raw < 0 || c.up_raw >= kRows || c.down_raw < 0 ||
        c.down_raw >= kRows)
      continue;
    if (!used_up[static_cast<size_t>(c.up_raw)] &&
        !used_down[static_cast<size_t>(c.down_raw)]) {
      used_up[static_cast<size_t>(c.up_raw)] = 1;
      used_down[static_cast<size_t>(c.down_raw)] = 1;
      cand_matched[i] = 1;
      matched.push_back(c);
    }
  }

  const double df_up = p_fs_up / p_Nfft;
  const double range_scale = p_c * p_Tup / (2.0 * p_B);

  auto reconstruct_point = [&](const Candidate& c) -> Detection {
    Detection d;
    d.up_raw = c.up_raw;
    d.down_raw = c.down_raw;
    d.cost = static_cast<double>(c.cost);
    double ku = static_cast<double>(signed_bin(c.up_raw, Nfft));
    double kd = static_cast<double>(signed_bin(c.down_raw, Nfft));
    double f_up_hz = ku * df_up;
    double f_down_hz = kd * df_up;
    double f_range_hz = 0.5 * (f_up_hz - f_down_hz);
    d.range_m = range_scale * f_range_hz;
    d.velocity_mps = p_lambda / 4.0 * (f_up_hz + f_down_hz);

    // Recover angle from the AngleFFT writeback masks and buffers.
    std::vector<int> up_peaks, dn_peaks;
    for (int a = 0; a < M; ++a) {
      if (wb_mask_bit(wb, kMaskUpOff, c.up_raw, a)) up_peaks.push_back(a);
      if (wb_mask_bit(wb, kMaskDownOff, c.down_raw, a))
        dn_peaks.push_back(a);
    }

    double best_corr = -1.0;
    double best_sum = -1.0;
    int best_au = -1, best_ad = -1;
    for (size_t iu = 0; iu < up_peaks.size(); ++iu) {
      for (size_t id = 0; id < dn_peaks.size(); ++id) {
        int au = up_peaks[iu];
        int ad = dn_peaks[id];
        if (std::abs(au - ad) > 1) continue;
        double cor = corr5_writeback(wb, kBufUpOff, c.up_raw, au,
                                     kBufDownOff, c.down_raw, ad);
        double sum = wb_row_power(wb, kBufUpOff, c.up_raw, au) +
                     wb_row_power(wb, kBufDownOff, c.down_raw, ad);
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
      // No mask-matched angle peak: fall back to strongest power bin in each row.
      d.angle_fallback = 1;
      best_corr = 0.0;
      best_au = 0;
      best_ad = 0;
      double max_u = -1.0, max_d = -1.0;
      for (int a = 0; a < M; ++a) {
        double pu = wb_row_power(wb, kBufUpOff, c.up_raw, a);
        double pd = wb_row_power(wb, kBufDownOff, c.down_raw, a);
        if (pu > max_u) {
          max_u = pu;
          best_au = a;
        }
        if (pd > max_d) {
          max_d = pd;
          best_ad = a;
        }
      }
    }

    d.angle_bin_up = best_au;
    d.angle_bin_dn = best_ad;
    d.angle_corr = best_corr;
    d.angle_up_deg =
        angle_from_wb_bin(wb, kBufUpOff, c.up_raw, best_au, M);
    d.angle_dn_deg =
        angle_from_wb_bin(wb, kBufDownOff, c.down_raw, best_ad, M);
    d.angle_deg = 0.5 * (d.angle_up_deg + d.angle_dn_deg);
    return d;
  };

  // ---------------------------------------------------------------------
  // Output directory and CSVs.
  // ---------------------------------------------------------------------
  std::error_code ec;
  std::filesystem::create_directories(opt.out_dir, ec);
  if (ec) {
    throw std::runtime_error("cannot create output directory '" + opt.out_dir +
                             "': " + ec.message());
  }
  const std::filesystem::path out_dir(opt.out_dir);
  const std::filesystem::path candidates_csv = out_dir / "e2e_candidates.csv";
  const std::filesystem::path output_csv = out_dir / "e2e_output.csv";

  {
    std::ofstream f(candidates_csv);
    if (!f)
      throw std::runtime_error("cannot write " + candidates_csv.string());
    f << "rank,up_raw_bin,down_raw_bin,cost,range_m,velocity_mps,matched\n";
    f.setf(std::ios::fixed);
    f.precision(6);
    for (size_t i = 0; i < cands.size(); ++i) {
      const Candidate& c = cands[i];
      double ku = static_cast<double>(signed_bin(c.up_raw, Nfft));
      double kd = static_cast<double>(signed_bin(c.down_raw, Nfft));
      double f_up_hz = ku * df_up;
      double f_down_hz = kd * df_up;
      double range_m = range_scale * 0.5 * (f_up_hz - f_down_hz);
      double vel = p_lambda / 4.0 * (f_up_hz + f_down_hz);
      f << (i + 1) << "," << c.up_raw << "," << c.down_raw << "," << c.cost
        << "," << range_m << "," << vel << "," << static_cast<int>(cand_matched[i])
        << "\n";
    }
    f.close();
    if (!f) throw std::runtime_error("write failure on " + candidates_csv.string());
  }

  std::vector<Detection> detections;
  detections.reserve(matched.size());
  for (size_t i = 0; i < matched.size(); ++i)
    detections.push_back(reconstruct_point(matched[i]));

  {
    std::ofstream f(output_csv);
    if (!f) throw std::runtime_error("cannot write " + output_csv.string());
    f << "point_index,up_raw_bin,down_raw_bin,up_signed_bin,down_signed_bin,"
         "cost,range_m,velocity_mps,angle_bin_up,angle_bin_dn,"
         "angle_up_deg,angle_dn_deg,angle_deg,angle_corr,angle_fallback\n";
    f.setf(std::ios::fixed);
    f.precision(6);
    for (size_t i = 0; i < detections.size(); ++i) {
      const Detection& d = detections[i];
      f << (i + 1) << "," << d.up_raw << "," << d.down_raw << ","
        << signed_bin(d.up_raw, Nfft) << ","
        << signed_bin(d.down_raw, Nfft) << "," << d.cost << "," << d.range_m
        << "," << d.velocity_mps << "," << d.angle_bin_up << ","
        << d.angle_bin_dn << "," << d.angle_up_deg << "," << d.angle_dn_deg
        << "," << d.angle_deg << "," << d.angle_corr << ","
        << d.angle_fallback << "\n";
    }
    f.close();
    if (!f) throw std::runtime_error("write failure on " + output_csv.string());
  }

  std::cout << "hex_to_points: " << n_accepted << " accepted pairs -> "
            << matched.size() << " matched pairs\n";
  std::cout << "hex_to_points: wrote " << candidates_csv.string() << " ("
            << cands.size() << " rows)\n";
  std::cout << "hex_to_points: wrote " << output_csv.string() << " ("
            << detections.size() << " rows)\n";
  std::cout << "Detection points: " << detections.size() << "\n";
  for (size_t i = 0; i < detections.size() && i < 12; ++i) {
    const Detection& d = detections[i];
    std::cout << "  pt " << (i + 1) << ": up " << d.up_raw << " dn "
              << d.down_raw << " cost " << d.cost << " range " << d.range_m
              << " m v " << d.velocity_mps << " m/s angle " << d.angle_deg
              << " deg (corr " << d.angle_corr
              << (d.angle_fallback ? " FALLBACK)" : ")") << "\n";
  }
  return 0;
}

} // namespace

int main(int argc, char** argv) {
  std::ios::sync_with_stdio(false);
  try {
    return run(argc, argv);
  } catch (const std::exception& e) {
    std::cerr << "hex_to_points: error: " << e.what() << "\n";
    return 1;
  }
}
