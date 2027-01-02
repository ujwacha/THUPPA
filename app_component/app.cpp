#include <sys/types.h>
#ifndef THUPPA_APP_NO_HW
#include <xrt/experimental/xrt_xclbin.h>
#include <xrt/xrt_bo.h>
#include <xrt/xrt_device.h>
#include <xrt/xrt_graph.h>
#include <xrt/xrt_hw_context.h>
#include <xrt/xrt_kernel.h>
#endif

#include "thuppa_protocol.h"

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

constexpr int kNfft = thuppa_cfg::kNfft;
constexpr int kAngleBins = thuppa_cfg::kAngleFftLen;

// Physical parameters matching PairProcessorComponent/sim/data/sim_params.csv
// and main.m. Update these if the hardware configuration changes.
constexpr double kPi = 3.14159265358979323846;
constexpr double kSpeedOfLight = 300000000.0;
constexpr double kLambda = 1.55e-6;
constexpr double kFsAdcUp = 1000000000.0;
constexpr double kBandwidth = 2477050781.25;
constexpr double kTup = 3.382e-6;

struct Candidate {
  uint16_t up;
  uint16_t down;
  float cost;
  bool matched;
};

struct Point {
  uint16_t up_raw_bin;
  uint16_t down_raw_bin;
  int angle_bin_up;
  int angle_bin_down;
  double range_m;
  double velocity_mps;
  double angle_deg;
  double cost;
};

int signed_bin(uint16_t raw, int N) {
  return (raw < N / 2) ? static_cast<int>(raw) : static_cast<int>(raw) - N;
}

int signed16(uint32_t u) {
  u &= 0xFFFFu;
  return (u & 0x8000u) ? static_cast<int>(u) - 65536 : static_cast<int>(u);
}

// Shifted 0-based position used by MATLAB fftshift on an angle-FFT row.
int shifted_pos(int raw_bin) { return (raw_bin + kAngleBins / 2) % kAngleBins; }

// Linear power of one packed cint16 angle-FFT word:
// real in bits [15:0], imag in bits [31:16].
double angle_word_power(const uint32_t *angle, size_t buf_off, int row,
                        int raw_bin) {
  raw_bin %= kAngleBins;
  if (raw_bin < 0)
    raw_bin += kAngleBins;

  const uint32_t w =
      angle[buf_off + static_cast<size_t>(row) * kAngleBins + raw_bin];

  const int re = signed16(w & 0xFFFFu);
  const int im = signed16((w >> 16) & 0xFFFFu);

  return static_cast<double>(re) * re + static_cast<double>(im) * im;
}

// Hardware AngleFFT mask bit for (row, raw angle bin).
bool angle_mask_bit(const uint32_t *angle, size_t mask_off, int row,
                    int raw_bin) {
  const size_t idx = mask_off +
                     static_cast<size_t>(row) * thuppa::kMaskWordsPerRow +
                     static_cast<size_t>(raw_bin >> 5);

  const uint32_t word = angle[idx];
  return ((word >> (raw_bin & 31)) & 1u) != 0u;
}

// Parabolic interpolation on the hardware angle-FFT buffer power row,
// following main.m / tb_e2e.cpp angle conversion.
double angle_from_raw_bin(const uint32_t *angle, size_t buf_off, int row,
                          int raw_bin) {
  const int s = shifted_pos(raw_bin); // shifted 0-based index

  double delta = 0.0;
  if (s > 0 && s < kAngleBins - 1) {
    const double y1 = angle_word_power(angle, buf_off, row,
                                       (raw_bin - 1 + kAngleBins) % kAngleBins);
    const double y2 = angle_word_power(angle, buf_off, row, raw_bin);
    const double y3 =
        angle_word_power(angle, buf_off, row, (raw_bin + 1) % kAngleBins);

    const double den = y1 - 2.0 * y2 + y3;
    if (std::fabs(den) > 1e-300)
      delta = 0.5 * (y1 - y3) / den;

    delta = std::max(-0.5, std::min(0.5, delta));
  }

  double k_center = static_cast<double>(signed_bin(
                        static_cast<uint16_t>(raw_bin), kAngleBins)) +
                    delta;

  double arg = 2.0 * k_center / static_cast<double>(kAngleBins);
  arg = std::max(-1.0, std::min(1.0, arg));

  return -std::asin(arg) * 180.0 / kPi;
}

// Convert the pair_bo and angle_bo DDR images written by the hardware
// pipeline into the host point cloud.  This is shared by the hardware path
// and the no-hardware simulation path.
std::vector<Point> reconstruct_point_cloud(const uint32_t *pair_bo,
                                           const uint32_t *angle_bo) {
  const uint32_t n_pairs = pair_bo[0];
  if (n_pairs > thuppa::kMaxStoredPairs)
    throw std::runtime_error("pair_bo count exceeds kMaxStoredPairs");

  std::vector<Candidate> cands;
  cands.reserve(n_pairs);

  for (uint32_t i = 0; i < n_pairs; ++i) {
    uint32_t pair_word = pair_bo[1 + 2 * i];
    uint32_t cost_bits = pair_bo[2 + 2 * i];

    Candidate c;
    c.up = static_cast<uint16_t>(pair_word & 0xFFFFu);
    c.down = static_cast<uint16_t>((pair_word >> 16) & 0xFFFFu);

    std::memcpy(&c.cost, &cost_bits, sizeof(c.cost));
    c.matched = false;
    cands.push_back(c);
  }

  std::sort(cands.begin(), cands.end(),
            [](const Candidate &a, const Candidate &b) {
              if (a.cost != b.cost)
                return a.cost < b.cost;
              if (a.up != b.up)
                return a.up < b.up;
              return a.down < b.down;
            });

  std::vector<uint8_t> used_up(kNfft, 0);
  std::vector<uint8_t> used_down(kNfft, 0);

  std::vector<Candidate> matched;
  matched.reserve(cands.size());

  for (size_t i = 0; i < cands.size(); ++i) {
    Candidate &c = cands[i];

    if (c.up >= kNfft || c.down >= kNfft) {
      // optionally reject malformed entries
      continue;
    }

    if (!used_up[c.up] && !used_down[c.down]) {
      used_up[c.up] = 1;
      used_down[c.down] = 1;
      c.matched = true;
      matched.push_back(c);
    }
  }

  // ---------------------------------------------------------------------
  // Convert each matched range pair into point-cloud points using the
  // hardware AngleFFT masks and buffers.
  //
  // - Range/velocity come from the matched raw UP/DOWN range bins.
  // - Angle peaks come from angle_bo mask_up / mask_down bits.
  // - Fractional angle comes from parabolic interpolation on the linear
  //   power of the corresponding angle buffer row.
  // ---------------------------------------------------------------------
  const double df = kFsAdcUp / static_cast<double>(kNfft);
  const double range_scale = kSpeedOfLight * kTup / (2.0 * kBandwidth);

  std::vector<Point> point_cloud;
  point_cloud.reserve(matched.size());

  for (size_t im = 0; im < matched.size(); ++im) {
    const Candidate &cand = matched[im];
    const int up_row = static_cast<int>(cand.up);
    const int down_row = static_cast<int>(cand.down);

    const int ku = signed_bin(cand.up, kNfft);
    const int kd = signed_bin(cand.down, kNfft);

    const double f_up_hz = static_cast<double>(ku) * df;
    const double f_down_hz = static_cast<double>(kd) * df;

    const double f_range_hz = 0.5 * (f_up_hz - f_down_hz);
    const double range_m = range_scale * f_range_hz;
    const double velocity_mps = (kLambda / 4.0) * (f_up_hz + f_down_hz);

    // Collect hardware-detected angle peaks for this UP/DOWN range pair.
    std::vector<int> up_angle_peaks;
    std::vector<int> dn_angle_peaks;

    for (int bin = 0; bin < kAngleBins; ++bin) {
      if (angle_mask_bit(angle_bo, thuppa::kAngleWbMaskUpOffset, up_row, bin)) {
        up_angle_peaks.push_back(bin);
      }

      if (angle_mask_bit(angle_bo, thuppa::kAngleWbMaskDownOffset, down_row,
                         bin)) {
        dn_angle_peaks.push_back(bin);
      }
    }

    // Match UP/DOWN angle peaks within +/- 1 shifted angle bin, same
    // closeness rule as main.m after fftshift.
    for (size_t iu = 0; iu < up_angle_peaks.size(); ++iu) {
      const int up_bin = up_angle_peaks[iu];
      const int up_shifted = shifted_pos(up_bin);

      for (size_t id = 0; id < dn_angle_peaks.size(); ++id) {
        const int dn_bin = dn_angle_peaks[id];
        const int dn_shifted = shifted_pos(dn_bin);

        if (std::abs(dn_shifted - up_shifted) > 1)
          continue;

        const double ang_up = angle_from_raw_bin(
            angle_bo, thuppa::kAngleWbBufferUpOffset, up_row, up_bin);

        const double ang_dn = angle_from_raw_bin(
            angle_bo, thuppa::kAngleWbBufferDownOffset, down_row, dn_bin);

        const double ang_avg = 0.5 * (ang_up + ang_dn);

        Point pt;
        pt.up_raw_bin = cand.up;
        pt.down_raw_bin = cand.down;
        pt.angle_bin_up = up_bin;
        pt.angle_bin_down = dn_bin;
        pt.range_m = range_m;
        pt.velocity_mps = velocity_mps;
        pt.angle_deg = ang_avg;
        pt.cost = static_cast<double>(cand.cost);

        point_cloud.push_back(pt);
      }
    }
  }

  return point_cloud;
}

void write_point_cloud_csv(const std::string &path,
                           const std::vector<Point> &points) {
  std::ofstream out(path);
  if (!out)
    throw std::runtime_error("cannot open output CSV: " + path);

  out << "point_index,up_raw_bin,down_raw_bin,angle_bin_up,angle_bin_down,"
         "range_m,velocity_mps,angle_deg,cost\n";
  out << std::fixed << std::setprecision(6);
  for (size_t i = 0; i < points.size(); ++i) {
    const Point &p = points[i];
    out << (i + 1) << "," << p.up_raw_bin << "," << p.down_raw_bin << ","
        << p.angle_bin_up << "," << p.angle_bin_down << "," << p.range_m << ","
        << p.velocity_mps << "," << p.angle_deg << "," << p.cost << "\n";
  }
  if (!out)
    throw std::runtime_error("failed writing output CSV: " + path);
}

std::vector<uint32_t> read_u32_file(const std::string &path,
                                    size_t expected_words) {
  std::ifstream f(path, std::ios::binary | std::ios::ate);
  if (!f)
    throw std::runtime_error("cannot open " + path);

  const std::streamsize bytes = f.tellg();
  const size_t expected_bytes = expected_words * sizeof(uint32_t);
  if (bytes < 0 || static_cast<size_t>(bytes) != expected_bytes)
    throw std::runtime_error(path + " size mismatch");

  f.seekg(0, std::ios::beg);
  std::vector<uint32_t> words(expected_words);
  f.read(reinterpret_cast<char *>(words.data()),
         static_cast<std::streamsize>(expected_bytes));
  if (!f)
    throw std::runtime_error("failed reading " + path);
  return words;
}

int main(int argc, char **argv) {
  if (argc < 3) {
#ifdef THUPPA_APP_NO_HW
    std::cerr << "usage: " << argv[0]
              << " <pair_bo.bin> <angle_bo.bin> [point_cloud.csv]\n";
#else
    std::cerr << "usage: " << argv[0]
              << " <xclbin> <input.bin> [point_cloud.csv]\n";
#endif
    return 1;
  }

  const std::string csv_path = (argc >= 4) ? argv[3] : "";

#ifdef THUPPA_APP_NO_HW
  // Hardware-free simulation: load pair_bo and angle_bo DDR images produced
  // by the PairProcessor and AngleFFT component testbenches and run the same
  // host reconstruction.
  try {
    const std::vector<uint32_t> pair_words =
        read_u32_file(argv[1], thuppa::kPairsBufSize);
    const std::vector<uint32_t> angle_words =
        read_u32_file(argv[2], thuppa::kAngleWritebackWords);

    const std::vector<Point> points =
        reconstruct_point_cloud(pair_words.data(), angle_words.data());

    std::cout << "point_cloud: " << points.size() << " points\n";
    if (!csv_path.empty()) {
      write_point_cloud_csv(csv_path, points);
      std::cout << "wrote " << csv_path << "\n";
    }
    return 0;
  } catch (const std::exception &e) {
    std::cerr << "error: " << e.what() << "\n";
    return 1;
  }
#else
  char *xclbinFile = argv[1];
  try {
    auto device = xrt::device(0);
    xrt::xclbin xclbin_obj{std::string{xclbinFile}};
    auto uuid = device.register_xclbin(xclbin_obj);
    xrt::hw_context hw_ctx(device, uuid);

    const std::string input_path = argv[2];
    std::ifstream f(input_path, std::ios::binary | std::ios::ate);
    if (!f)
      throw std::runtime_error("cannot open input.bin");

    const size_t bytes = static_cast<size_t>(f.tellg());
    const size_t expected_words = thuppa::kSrcBufSize;
    const size_t expected_bytes = expected_words * sizeof(uint32_t);

    if (bytes != expected_bytes)
      throw std::runtime_error("input.bin size mismatch");

    f.seekg(0, std::ios::beg);

    std::vector<uint32_t> source_words(expected_words);
    f.read(reinterpret_cast<char *>(source_words.data()), expected_bytes);
    if (!f)
      throw std::runtime_error("failed reading input.bin");

    xrt::kernel source_k(hw_ctx, "thuppa_source");
    xrt::kernel range_k(hw_ctx, "range_fft_kernel");
    xrt::kernel angle_k(hw_ctx, "angle_fft_kernel");
    xrt::kernel pair_k(hw_ctx, "pair_processor_kernel");

    xrt::bo source_bo(hw_ctx, thuppa::kSrcBufSize * sizeof(uint32_t),
                      xrt::bo::flags::normal, source_k.group_id(0));

    auto source_map = source_bo.map<uint32_t *>();
    std::memcpy(source_map, source_words.data(),
                source_words.size() * sizeof(uint32_t));
    source_bo.sync(XCL_BO_SYNC_BO_TO_DEVICE);

    xrt::bo angle_bo(hw_ctx, thuppa::kAngleWritebackWords * sizeof(uint32_t),
                     xrt::bo::flags::normal, angle_k.group_id(2));
    auto angle_bo_mapped = angle_bo.map<uint32_t *>();

    xrt::bo pair_bo(hw_ctx, thuppa::kPairsBufSize * sizeof(uint32_t),
                    xrt::bo::flags::normal, pair_k.group_id(6));
    auto pair_bo_mapped = pair_bo.map<uint32_t *>();

    // The AIE graph runs all 3 range FFTs for kRxChannels RX channels
    // (32 channels = 32 windows per channel for the 32/32 configuration).
    // The 8 angle FFT lanes consume whatever batches the AngleFFT controller
    // sends through their PLIO streams; extra graph iterations simply stay
    // blocked on empty input until reset below.
    // Set only the AXI-MM arguments explicitly. The kernels expose AXIS
    // stream ports as additional arguments, so calling kernel(bo) would
    // assign the BO to argument 0 (a stream port) instead of mm at argument
    // index 2 (angle) / 6 (pair). XRT then validates connectivity at the
    // wrong index and clones the BO into bank 65535, while mm stays 0.
    xrt::run run_source(source_k);
    run_source.set_arg(0, source_bo);
    xrt::run run_angle(angle_k);
    run_angle.set_arg(2, angle_bo);
    xrt::run run_pair(pair_k);
    run_pair.set_arg(6, pair_bo);
    xrt::run run_range(range_k);

    xrt::graph graph(hw_ctx, "mygraph");
    graph.run(thuppa::kRxChannels);

    std::cout << "running graph\n";

    // Start consumers before the producer so all PLIO/AXIS streams are
    // ready before thuppa_source emits the frame.
    run_angle.start();
    std::cout << "running angle\n";
    run_pair.start();
    std::cout << "running pair\n";
    run_range.start();
    std::cout << "running range\n";
    run_source.start();
    std::cout << "running source\n";

    // run_source.wait();
    // run_pair.wait();
    // run_angle.wait();
    // run_range.wait();

    auto name = [](ert_cmd_state s) -> const char * {
      switch (s) {
      case ERT_CMD_STATE_NEW:
        return "NEW";
      case ERT_CMD_STATE_QUEUED:
        return "QUEUED";
      case ERT_CMD_STATE_RUNNING:
        return "RUNNING";
      case ERT_CMD_STATE_COMPLETED:
        return "COMPLETED";
      case ERT_CMD_STATE_ERROR:
        return "ERROR";
      case ERT_CMD_STATE_ABORT:
        return "ABORT";
      case ERT_CMD_STATE_SUBMITTED:
        return "SUBMITTED";
      case ERT_CMD_STATE_TIMEOUT:
        return "TIMEOUT";
      default:
        return "OTHER";
      }
    };

    for (int i = 0; i < 60; ++i) {
      std::this_thread::sleep_for(std::chrono::seconds(1));
      std::cout << "t=" << (i + 1) << " source=" << name(run_source.state())
                << " range=" << name(run_range.state())
                << " angle=" << name(run_angle.state())
                << " pair=" << name(run_pair.state()) << std::endl;
    }

    graph.reset();

    pair_bo.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    angle_bo.sync(XCL_BO_SYNC_BO_FROM_DEVICE);

    const std::vector<Point> points =
        reconstruct_point_cloud(pair_bo_mapped, angle_bo_mapped);

    std::cout << "point_cloud: " << points.size() << " points\n";
    if (!csv_path.empty()) {
      write_point_cloud_csv(csv_path, points);
      std::cout << "wrote " << csv_path << "\n";
    }
    return 0;
  } catch (const std::exception &e) {
    std::cerr << "error: " << e.what() << "\n";
    return 1;
  }
#endif
}
