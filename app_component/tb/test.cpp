// ---------------------------------------------------------------------------
// Hardware-free integration test for app_component/app.cpp.
//
// Inputs are the actual outputs from the component-level testbenches:
//   PairProcessorComponent/tb/out/mm_f1.txt
//       accepted pairs/costs written by PairProcessor storeback():
//       count, then "pair_word_hex cost_bits_hex" per accepted pair
//   AngleFFTComponent/tb/out/writeback_f1.bin
//       exact AngleFFT mm writeback image:
//       buffer_up, buffer_down, mask_up, mask_down
//
// The PairProcessor text output is converted into the exact 4097-word
// pair_bo DDR image expected by app.cpp's no-hardware CLI.  The test checks
// app.cpp's reconstruction against an independent reference derived from the
// component outputs, validates range/velocity/angle/mask metadata, and runs
// the standalone no-hardware app CLI on the same two DDR images.
//
// Build/run:
//   app_component/tb/run_tb.sh
// ---------------------------------------------------------------------------

#ifndef THUPPA_APP_NO_HW
#define THUPPA_APP_NO_HW
#endif

#define main thuppa_app_cli_main
#include "../app.cpp"
#undef main

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <map>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

struct PairEntry {
  uint16_t up;
  uint16_t down;
  float cost;
  uint32_t pair_word;
  uint32_t cost_bits;
};

struct RefPoint {
  uint16_t up;
  uint16_t down;
  int angle_bin_up;
  int angle_bin_down;
  double range_m;
  double velocity_mps;
  double angle_deg;
  double cost;
};

int ref_signed_bin(uint16_t raw, int n) {
  return (raw < n / 2) ? static_cast<int>(raw)
                       : static_cast<int>(raw) - n;
}

int ref_signed16(uint32_t u) {
  u &= 0xFFFFu;
  return (u & 0x8000u) ? static_cast<int>(u) - 65536
                       : static_cast<int>(u);
}

int ref_shifted_pos(int raw_bin) {
  return (raw_bin + kAngleBins / 2) % kAngleBins;
}

bool ref_mask_bit(const std::vector<uint32_t> &angle, size_t mask_off,
                  int row, int raw_bin) {
  const size_t idx = mask_off + static_cast<size_t>(row) * 4u +
                     static_cast<size_t>(raw_bin >> 5);
  return ((angle[idx] >> (raw_bin & 31)) & 1u) != 0u;
}

double ref_word_power(const std::vector<uint32_t> &angle, size_t buf_off,
                      int row, int raw_bin) {
  raw_bin %= kAngleBins;
  if (raw_bin < 0)
    raw_bin += kAngleBins;
  const uint32_t w =
      angle[buf_off + static_cast<size_t>(row) * kAngleBins + raw_bin];
  const int re = ref_signed16(w & 0xFFFFu);
  const int im = ref_signed16((w >> 16) & 0xFFFFu);
  return static_cast<double>(re) * re + static_cast<double>(im) * im;
}

double ref_angle_from_raw(const std::vector<uint32_t> &angle, size_t buf_off,
                          int row, int raw_bin) {
  const int s = ref_shifted_pos(raw_bin);
  double delta = 0.0;
  if (s > 0 && s < kAngleBins - 1) {
    const double y1 = ref_word_power(
        angle, buf_off, row, (raw_bin - 1 + kAngleBins) % kAngleBins);
    const double y2 = ref_word_power(angle, buf_off, row, raw_bin);
    const double y3 = ref_word_power(
        angle, buf_off, row, (raw_bin + 1) % kAngleBins);
    const double den = y1 - 2.0 * y2 + y3;
    if (std::fabs(den) > 1e-300)
      delta = 0.5 * (y1 - y3) / den;
    delta = std::max(-0.5, std::min(0.5, delta));
  }
  const double k_center =
      static_cast<double>(ref_signed_bin(static_cast<uint16_t>(raw_bin),
                                         kAngleBins)) +
      delta;
  double arg = 2.0 * k_center / static_cast<double>(kAngleBins);
  arg = std::max(-1.0, std::min(1.0, arg));
  return -std::asin(arg) * 180.0 / kPi;
}

bool read_pair_mm(const std::string &path, std::vector<PairEntry> &pairs) {
  std::ifstream f(path);
  if (!f) {
    std::cerr << "ERROR: cannot open PairProcessor output " << path << "\n";
    return false;
  }

  std::string line;
  if (!std::getline(f, line)) {
    std::cerr << "ERROR: empty PairProcessor output " << path << "\n";
    return false;
  }

  unsigned long long count = 0;
  {
    std::istringstream iss(line);
    if (!(iss >> count)) {
      std::cerr << "ERROR: malformed pair count in " << path << "\n";
      return false;
    }
  }
  if (count > thuppa::kMaxStoredPairs) {
    std::cerr << "ERROR: PairProcessor count " << count
              << " exceeds kMaxStoredPairs=" << thuppa::kMaxStoredPairs
              << "\n";
    return false;
  }

  pairs.clear();
  pairs.reserve(static_cast<size_t>(count));
  size_t line_no = 1;
  while (std::getline(f, line)) {
    ++line_no;
    if (line.find_first_not_of(" \t\r\n") == std::string::npos)
      continue;
    std::istringstream iss(line);
    std::string pair_hex, cost_hex;
    if (!(iss >> pair_hex >> cost_hex)) {
      std::cerr << "ERROR: malformed PairProcessor line " << line_no
                << " in " << path << "\n";
      return false;
    }
    unsigned long long pw = 0, cb = 0;
    try {
      pw = std::stoull(pair_hex, nullptr, 16);
      cb = std::stoull(cost_hex, nullptr, 16);
    } catch (const std::exception &) {
      std::cerr << "ERROR: invalid hex on line " << line_no << " in " << path
                << "\n";
      return false;
    }
    if (pw > 0xFFFFFFFFull || cb > 0xFFFFFFFFull) {
      std::cerr << "ERROR: hex word overflow on line " << line_no << " in "
                << path << "\n";
      return false;
    }

    PairEntry e{};
    e.pair_word = static_cast<uint32_t>(pw);
    e.cost_bits = static_cast<uint32_t>(cb);
    e.up = static_cast<uint16_t>(e.pair_word & 0xFFFFu);
    e.down = static_cast<uint16_t>((e.pair_word >> 16) & 0xFFFFu);
    std::memcpy(&e.cost, &e.cost_bits, sizeof(e.cost));
    pairs.push_back(e);
  }

  if (pairs.size() != static_cast<size_t>(count)) {
    std::cerr << "ERROR: PairProcessor count says " << count
              << " but file contains " << pairs.size() << " pair line(s)\n";
    return false;
  }
  return true;
}

bool read_angle_writeback(const std::string &path,
                          std::vector<uint32_t> &words) {
  std::ifstream f(path, std::ios::binary | std::ios::ate);
  if (!f) {
    std::cerr << "ERROR: cannot open AngleFFT writeback " << path << "\n";
    return false;
  }
  const std::streamsize bytes = f.tellg();
  const size_t expected_bytes =
      static_cast<size_t>(thuppa::kAngleWritebackWords) * sizeof(uint32_t);
  if (bytes < 0 || static_cast<size_t>(bytes) != expected_bytes) {
    std::cerr << "ERROR: AngleFFT writeback " << path << " has "
              << static_cast<long long>(bytes) << " bytes, expected "
              << expected_bytes << "\n";
    return false;
  }
  f.seekg(0, std::ios::beg);
  words.resize(thuppa::kAngleWritebackWords);
  f.read(reinterpret_cast<char *>(words.data()),
         static_cast<std::streamsize>(expected_bytes));
  if (!f) {
    std::cerr << "ERROR: failed reading AngleFFT writeback " << path << "\n";
    return false;
  }
  return true;
}

bool write_pair_bo(const std::string &path, const std::vector<PairEntry> &pairs) {
  std::vector<uint32_t> words(thuppa::kPairsBufSize, 0u);
  words[0] = static_cast<uint32_t>(pairs.size());
  for (size_t i = 0; i < pairs.size(); ++i) {
    words[1 + 2 * i] = pairs[i].pair_word;
    words[2 + 2 * i] = pairs[i].cost_bits;
  }
  std::ofstream f(path, std::ios::binary);
  if (!f) {
    std::cerr << "ERROR: cannot write " << path << "\n";
    return false;
  }
  f.write(reinterpret_cast<const char *>(words.data()),
          static_cast<std::streamsize>(words.size() * sizeof(uint32_t)));
  if (!f) {
    std::cerr << "ERROR: failed writing " << path << "\n";
    return false;
  }
  return true;
}

std::vector<RefPoint> build_reference(
    const std::vector<PairEntry> &pairs,
    const std::vector<uint32_t> &angle_words, size_t &matched_pair_count) {
  std::vector<PairEntry> sorted = pairs;
  std::sort(sorted.begin(), sorted.end(),
            [](const PairEntry &a, const PairEntry &b) {
              if (a.cost != b.cost)
                return a.cost < b.cost;
              if (a.up != b.up)
                return a.up < b.up;
              return a.down < b.down;
            });

  std::vector<uint8_t> used_up(kNfft, 0);
  std::vector<uint8_t> used_down(kNfft, 0);
  std::vector<PairEntry> matched;
  for (const PairEntry &e : sorted) {
    if (e.up >= kNfft || e.down >= kNfft)
      continue;
    if (!used_up[e.up] && !used_down[e.down]) {
      used_up[e.up] = 1;
      used_down[e.down] = 1;
      matched.push_back(e);
    }
  }
  matched_pair_count = matched.size();

  const double df = kFsAdcUp / static_cast<double>(kNfft);
  const double range_scale =
      kSpeedOfLight * kTup / (2.0 * kBandwidth);

  std::vector<RefPoint> out;
  for (const PairEntry &e : matched) {
    const int up_row = static_cast<int>(e.up);
    const int down_row = static_cast<int>(e.down);
    const int ku = ref_signed_bin(e.up, kNfft);
    const int kd = ref_signed_bin(e.down, kNfft);
    const double f_up = static_cast<double>(ku) * df;
    const double f_down = static_cast<double>(kd) * df;
    const double range_m = range_scale * 0.5 * (f_up - f_down);
    const double velocity_mps = (kLambda / 4.0) * (f_up + f_down);

    std::vector<int> up_peaks;
    std::vector<int> dn_peaks;
    for (int bin = 0; bin < kAngleBins; ++bin) {
      if (ref_mask_bit(angle_words, thuppa::kAngleWbMaskUpOffset, up_row,
                       bin))
        up_peaks.push_back(bin);
      if (ref_mask_bit(angle_words, thuppa::kAngleWbMaskDownOffset, down_row,
                       bin))
        dn_peaks.push_back(bin);
    }

    for (int up_bin : up_peaks) {
      const int up_shifted = ref_shifted_pos(up_bin);
      for (int dn_bin : dn_peaks) {
        const int dn_shifted = ref_shifted_pos(dn_bin);
        if (std::abs(dn_shifted - up_shifted) > 1)
          continue;

        const double ang_up = ref_angle_from_raw(
            angle_words, thuppa::kAngleWbBufferUpOffset, up_row, up_bin);
        const double ang_dn = ref_angle_from_raw(
            angle_words, thuppa::kAngleWbBufferDownOffset, down_row, dn_bin);

        RefPoint p{};
        p.up = e.up;
        p.down = e.down;
        p.angle_bin_up = up_bin;
        p.angle_bin_down = dn_bin;
        p.range_m = range_m;
        p.velocity_mps = velocity_mps;
        p.angle_deg = 0.5 * (ang_up + ang_dn);
        p.cost = static_cast<double>(e.cost);
        out.push_back(p);
      }
    }
  }
  return out;
}

bool compare_points(const std::vector<Point> &got,
                    const std::vector<RefPoint> &expected,
                    const std::vector<uint32_t> &angle_words) {
  if (got.size() != expected.size()) {
    std::cerr << "FAIL: app produced " << got.size()
              << " point(s), reference produced " << expected.size() << "\n";
    return false;
  }

  for (size_t i = 0; i < got.size(); ++i) {
    const Point &g = got[i];
    const RefPoint &e = expected[i];
    if (g.up_raw_bin != e.up || g.down_raw_bin != e.down ||
        g.angle_bin_up != e.angle_bin_up ||
        g.angle_bin_down != e.angle_bin_down) {
      std::cerr << "FAIL: point " << (i + 1) << " bin metadata mismatch: got ("
                << g.up_raw_bin << "," << g.down_raw_bin << ","
                << g.angle_bin_up << "," << g.angle_bin_down
                << "), expected (" << e.up << "," << e.down << ","
                << e.angle_bin_up << "," << e.angle_bin_down << ")\n";
      return false;
    }
    const double eps = 1e-9;
    if (std::fabs(g.range_m - e.range_m) > eps ||
        std::fabs(g.velocity_mps - e.velocity_mps) > eps ||
        std::fabs(g.angle_deg - e.angle_deg) > eps ||
        std::fabs(g.cost - e.cost) > eps) {
      std::cerr << "FAIL: point " << (i + 1)
                << " numeric mismatch: got R=" << std::setprecision(12)
                << g.range_m << " v=" << g.velocity_mps
                << " ang=" << g.angle_deg << " cost=" << g.cost
                << ", expected R=" << e.range_m << " v=" << e.velocity_mps
                << " ang=" << e.angle_deg << " cost=" << e.cost << "\n";
      return false;
    }
    // Independent hardware-visible checks: both angle mask bits must be set,
    // and each source buffer row must contain a nonzero peak word.
    if (!ref_mask_bit(angle_words, thuppa::kAngleWbMaskUpOffset,
                      g.up_raw_bin, g.angle_bin_up) ||
        !ref_mask_bit(angle_words, thuppa::kAngleWbMaskDownOffset,
                      g.down_raw_bin, g.angle_bin_down)) {
      std::cerr << "FAIL: point " << (i + 1)
                << " references an unset AngleFFT mask bit\n";
      return false;
    }
    const double up_power = ref_word_power(
        angle_words, thuppa::kAngleWbBufferUpOffset, g.up_raw_bin,
        g.angle_bin_up);
    const double dn_power = ref_word_power(
        angle_words, thuppa::kAngleWbBufferDownOffset, g.down_raw_bin,
        g.angle_bin_down);
    if (!(up_power > 0.0) || !(dn_power > 0.0)) {
      std::cerr << "FAIL: point " << (i + 1)
                << " has zero AngleFFT buffer power\n";
      return false;
    }
  }
  return true;
}

bool read_cli_csv(const std::string &path, std::vector<Point> &out) {
  std::ifstream f(path);
  if (!f) {
    std::cerr << "ERROR: cannot open CLI CSV " << path << "\n";
    return false;
  }
  out.clear();
  std::string line;
  bool first = true;
  while (std::getline(f, line)) {
    if (line.empty())
      continue;
    if (first) {
      first = false;
      continue;
    }
    std::istringstream iss(line);
    std::string field;
    std::vector<std::string> fields;
    while (std::getline(iss, field, ','))
      fields.push_back(field);
    if (fields.size() != 9) {
      std::cerr << "ERROR: malformed CSV row: " << line << "\n";
      return false;
    }
    Point p{};
    try {
      const int idx = std::stoi(fields[0]);
      if (idx != static_cast<int>(out.size()) + 1) {
        std::cerr << "ERROR: nonsequential point_index in CSV: " << line
                  << "\n";
        return false;
      }
      p.up_raw_bin = static_cast<uint16_t>(std::stoul(fields[1]));
      p.down_raw_bin = static_cast<uint16_t>(std::stoul(fields[2]));
      p.angle_bin_up = std::stoi(fields[3]);
      p.angle_bin_down = std::stoi(fields[4]);
      p.range_m = std::stod(fields[5]);
      p.velocity_mps = std::stod(fields[6]);
      p.angle_deg = std::stod(fields[7]);
      p.cost = std::stod(fields[8]);
    } catch (const std::exception &) {
      std::cerr << "ERROR: unparsable CSV row: " << line << "\n";
      return false;
    }
    out.push_back(p);
  }
  return true;
}

bool verify_cli_csv(const std::string &csv_path,
                    const std::vector<Point> &expected) {
  std::vector<Point> got;
  if (!read_cli_csv(csv_path, got))
    return false;
  if (got.size() != expected.size()) {
    std::cerr << "FAIL: CLI CSV has " << got.size() << " point(s), expected "
              << expected.size() << "\n";
    return false;
  }
  for (size_t i = 0; i < got.size(); ++i) {
    const Point &a = got[i];
    const Point &e = expected[i];
    if (a.up_raw_bin != e.up_raw_bin ||
        a.down_raw_bin != e.down_raw_bin ||
        a.angle_bin_up != e.angle_bin_up ||
        a.angle_bin_down != e.angle_bin_down ||
        std::fabs(a.range_m - e.range_m) > 1e-5 ||
        std::fabs(a.velocity_mps - e.velocity_mps) > 1e-5 ||
        std::fabs(a.angle_deg - e.angle_deg) > 1e-5 ||
        std::fabs(a.cost - e.cost) > 1e-5) {
      std::cerr << "FAIL: CLI CSV point " << (i + 1)
                << " differs from in-process reconstruction\n";
      return false;
    }
  }
  return true;
}

std::string find_existing(const std::vector<std::string> &candidates) {
  for (const std::string &p : candidates) {
    if (std::filesystem::is_regular_file(p))
      return p;
  }
  return "";
}

} // namespace

int main(int argc, char **argv) {
  std::string pair_mm_path;
  std::string angle_wb_path;
  std::string out_dir = "app_component/tb/out";
  std::string cli_app;

  if (const char *env = std::getenv("THUPPA_APP_PAIR_MM"))
    pair_mm_path = env;
  if (const char *env = std::getenv("THUPPA_APP_ANGLE_WB"))
    angle_wb_path = env;

  for (int i = 1; i < argc; ++i) {
    const std::string arg = argv[i];
    if (arg == "--pair-mm" && i + 1 < argc) {
      pair_mm_path = argv[++i];
    } else if (arg == "--angle-wb" && i + 1 < argc) {
      angle_wb_path = argv[++i];
    } else if (arg == "--out-dir" && i + 1 < argc) {
      out_dir = argv[++i];
    } else if (arg == "--cli-app" && i + 1 < argc) {
      cli_app = argv[++i];
    } else if (arg == "--help" || arg == "-h") {
      std::cerr
          << "usage: " << argv[0]
          << " [--pair-mm mm_f1.txt] [--angle-wb writeback_f1.bin]"
             " [--out-dir dir] [--cli-app app_nohw]\n";
      return 0;
    } else {
      std::cerr << "ERROR: unknown argument: " << arg << "\n";
      return 2;
    }
  }

  if (pair_mm_path.empty()) {
    pair_mm_path = find_existing({
        "PairProcessorComponent/tb/out/mm_f1.txt",
        "../../PairProcessorComponent/tb/out/mm_f1.txt",
        "../PairProcessorComponent/tb/out/mm_f1.txt",
    });
  }
  if (angle_wb_path.empty()) {
    angle_wb_path = find_existing({
        "AngleFFTComponent/tb/out/writeback_f1.bin",
        "../../AngleFFTComponent/tb/out/writeback_f1.bin",
        "../AngleFFTComponent/tb/out/writeback_f1.bin",
    });
  }
  if (pair_mm_path.empty()) {
    std::cerr << "ERROR: cannot locate PairProcessorComponent/tb/out/mm_f1.txt; "
                 "run PairProcessorComponent/tb/test.cpp first or pass "
                 "--pair-mm\n";
    return 2;
  }
  if (angle_wb_path.empty()) {
    std::cerr << "ERROR: cannot locate AngleFFTComponent/tb/out/writeback_f1.bin; "
                 "run AngleFFTComponent/tb/test.cpp first or pass --angle-wb\n";
    return 2;
  }

  std::vector<PairEntry> pairs;
  if (!read_pair_mm(pair_mm_path, pairs))
    return 1;
  std::vector<uint32_t> angle_words;
  if (!read_angle_writeback(angle_wb_path, angle_words))
    return 1;

  std::error_code ec;
  std::filesystem::create_directories(out_dir, ec);
  if (ec) {
    std::cerr << "ERROR: cannot create " << out_dir << ": " << ec.message()
              << "\n";
    return 1;
  }

  const std::string pair_bo_path =
      (std::filesystem::path(out_dir) / "component_pair_bo_f1.bin").string();
  if (!write_pair_bo(pair_bo_path, pairs))
    return 1;

  std::vector<uint32_t> pair_words(thuppa::kPairsBufSize, 0u);
  pair_words[0] = static_cast<uint32_t>(pairs.size());
  for (size_t i = 0; i < pairs.size(); ++i) {
    pair_words[1 + 2 * i] = pairs[i].pair_word;
    pair_words[2 + 2 * i] = pairs[i].cost_bits;
  }

  std::cout << "=== app_component component-integration no-HW test ===\n";
  std::cout << "PairProcessor input : " << pair_mm_path << " (" << pairs.size()
            << " accepted pairs)\n";
  std::cout << "AngleFFT input      : " << angle_wb_path << " ("
            << angle_words.size() << " words)\n";

  if (pairs.empty()) {
    std::cerr << "FAIL: PairProcessor output contains no accepted pairs\n";
    return 1;
  }

  size_t matched_pair_count = 0;
  const std::vector<RefPoint> expected =
      build_reference(pairs, angle_words, matched_pair_count);

  std::vector<Point> got;
  try {
    got = reconstruct_point_cloud(pair_words.data(), angle_words.data());
  } catch (const std::exception &e) {
    std::cerr << "FAIL: reconstruct_point_cloud threw: " << e.what() << "\n";
    return 1;
  }

  if (matched_pair_count == 0) {
    std::cerr << "FAIL: greedy matcher retained no pairs\n";
    return 1;
  }
  if (expected.empty()) {
    std::cerr << "FAIL: component outputs contain no matching angle peaks\n";
    return 1;
  }
  if (!compare_points(got, expected, angle_words))
    return 1;

  std::cout << "matched pairs       : " << matched_pair_count << " / "
            << pairs.size() << "\n";
  std::cout << "reconstructed points: " << got.size()
            << " (matches independent reference)\n";

  if (!cli_app.empty()) {
    const std::string csv_path =
        (std::filesystem::path(out_dir) / "component_points_f1.csv").string();
    const std::string cmd = "\"" + cli_app + "\" \"" + pair_bo_path + "\" \"" +
                            angle_wb_path + "\" \"" + csv_path +
                            "\" > /dev/null";
    const int rc = std::system(cmd.c_str());
    if (rc != 0) {
      std::cerr << "FAIL: no-HW app CLI failed on component outputs\n";
      return 1;
    }
    if (!verify_cli_csv(csv_path, got)) {
      std::cerr << "FAIL: CLI verification failed\n";
      return 1;
    }
    std::cout << "CLI verification    : " << got.size() << " points OK ("
              << csv_path << ")\n";
  }

  std::cout << "OVERALL: PASS\n";
  return 0;
}
