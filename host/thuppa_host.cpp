// THUPPA VEK280 (xcve2802) XRT host application.
//
// Loads binary_container_1.xclbin, stages a synthetic (or file-supplied) raw
// range frame plus valid_in/request work lists in DDR, starts the four PL
// kernels plus the AIE graph, waits for completion, and reads back the
// AngleFFT writeback buffers/masks and sink captures.
//
// Build with the PetaLinux 2026.1 SDK (see host/Makefile) and copy this
// binary plus binary_container_1.xclbin to the target.

#include <xrt/xrt_device.h>
#include <xrt/xrt_bo.h>
#include <xrt/xrt_kernel.h>
#include <xrt/detail/ert.h>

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
#include <vector>

namespace {

constexpr double kTwoPi = 6.283185307179586476925286766559;

void print_usage(const char *argv0) {
  std::cerr
      << "Usage: " << argv0 << " [xclbin] [options]\n"
      << "Options:\n"
      << "  --xclbin PATH       xclbin to load (default /usr/share/thuppa/binary_container_1.xclbin)\n"
      << "  --input FILE        raw binary: 3 x 262144 little-endian uint32 words (UP, CW, DOWN)\n"
      << "                      If omitted, a synthetic range/angle tone frame is generated.\n"
      << "  --bin N             range bin used for valid_in/queries (default 64, range 0..2047)\n"
      << "  --no-query          do not issue mask/values queries (only the end request)\n"
      << "  --dump-prefix PATH  write PATH_angle.bin, PATH_sink.bin, PATH_source.bin\n"
      << "  --help              show this help\n";
}

void wait_run(xrt::run &r, const char *name) {
  const auto state = r.wait(std::chrono::milliseconds(60000));
  if (state != ERT_CMD_STATE_COMPLETED) {
    r.abort();
    throw std::runtime_error(std::string(name) + " did not complete (state=" +
                             std::to_string(static_cast<int>(state)) + ")");
  }
  const auto final_state = r.state();
  if (final_state != ERT_CMD_STATE_COMPLETED) {
    throw std::runtime_error(std::string(name) + " finished with state=" +
                             std::to_string(static_cast<int>(final_state)));
  }
}

std::vector<uint32_t> read_u32_file(const std::string &path, size_t expected) {
  std::ifstream f(path, std::ios::binary | std::ios::ate);
  if (!f)
    throw std::runtime_error("cannot open input file: " + path);
  const std::streamsize bytes = f.tellg();
  const size_t expected_bytes = expected * sizeof(uint32_t);
  if (bytes < 0 || static_cast<size_t>(bytes) != expected_bytes) {
    throw std::runtime_error("input file " + path + " has " +
                             std::to_string(bytes) + " bytes, expected " +
                             std::to_string(expected_bytes));
  }
  f.seekg(0, std::ios::beg);
  std::vector<uint32_t> words(expected);
  f.read(reinterpret_cast<char *>(words.data()), expected_bytes);
  if (!f)
    throw std::runtime_error("failed reading input file: " + path);
  return words;
}

void write_u32_file(const std::string &path, const std::vector<uint32_t> &words) {
  std::ofstream f(path, std::ios::binary);
  if (!f)
    throw std::runtime_error("cannot open output file: " + path);
  f.write(reinterpret_cast<const char *>(words.data()),
          static_cast<std::streamsize>(words.size() * sizeof(uint32_t)));
  if (!f)
    throw std::runtime_error("failed writing output file: " + path);
}

// Generate a deterministic frame: one complex range tone per channel plus an
// angle phase ramp across the 128 RX channels.  All three segments carry the
// same tone so UP/CW/DOWN take the same datapath.
std::vector<uint32_t> make_synthetic_frame(uint32_t range_bin,
                                           uint32_t angle_bin) {
  std::vector<uint32_t> raw(3u * thuppa::kWordsPerSegment);
  for (uint32_t seg = 0; seg < 3u; ++seg) {
    for (uint32_t ch = 0; ch < thuppa::kRxChannels; ++ch) {
      for (uint32_t n = 0; n < thuppa::kRangeFftLen; ++n) {
        const double phase =
            -kTwoPi * (static_cast<double>(range_bin) * n /
                           thuppa::kRangeFftLen +
                       static_cast<double>(angle_bin) * ch /
                           thuppa::kAngleFftLen);
        const int16_t re =
            static_cast<int16_t>(std::lround(12000.0 * std::cos(phase)));
        const int16_t im =
            static_cast<int16_t>(std::lround(12000.0 * std::sin(phase)));
        raw[seg * thuppa::kWordsPerSegment + ch * thuppa::kRangeFftLen + n] =
            thuppa::pack_cint16(re, im);
      }
    }
  }
  return raw;
}

size_t count_nonzero(const std::vector<uint32_t> &v, size_t begin, size_t end) {
  size_t n = 0;
  for (size_t i = begin; i < end; ++i)
    if (v[i] != 0)
      ++n;
  return n;
}

} // namespace

int main(int argc, char **argv) {
  std::string xclbin_path = "/usr/share/thuppa/binary_container_1.xclbin";
  std::string input_path;
  std::string dump_prefix;
  uint32_t range_bin = 64u;
  bool do_query = true;

  try {
    for (int i = 1; i < argc; ++i) {
      const std::string arg = argv[i];
      if (arg == "--help" || arg == "-h") {
        print_usage(argv[0]);
        return 0;
      } else if (arg == "--xclbin" && i + 1 < argc) {
        xclbin_path = argv[++i];
      } else if (arg == "--input" && i + 1 < argc) {
        input_path = argv[++i];
      } else if (arg == "--bin" && i + 1 < argc) {
        range_bin = static_cast<uint32_t>(std::stoul(argv[++i]));
      } else if (arg == "--no-query") {
        do_query = false;
      } else if (arg == "--dump-prefix" && i + 1 < argc) {
        dump_prefix = argv[++i];
      } else if (!arg.empty() && arg[0] != '-' && xclbin_path ==
                     "/usr/share/thuppa/binary_container_1.xclbin") {
        xclbin_path = arg;
      } else {
        std::cerr << "unknown or incomplete argument: " << arg << "\n";
        print_usage(argv[0]);
        return 2;
      }
    }
    if (range_bin >= thuppa::kRangeBins) {
      std::cerr << "--bin must be in [0, " << (thuppa::kRangeBins - 1)
                << "]\n";
      return 2;
    }

    // 1. Build the DDR source image (raw frame + valid_in list + requests).
    std::vector<uint32_t> raw_words;
    if (!input_path.empty()) {
      raw_words = read_u32_file(input_path, 3u * thuppa::kWordsPerSegment);
      std::cout << "input: loaded " << input_path << "\n";
    } else {
      raw_words = make_synthetic_frame(range_bin, 8u);
      std::cout << "input: generated synthetic tone range_bin=" << range_bin
                << " angle_bin=8\n";
    }

    std::vector<uint32_t> source_words(thuppa::kSourceWords, 0u);
    std::copy(raw_words.begin(), raw_words.end(), source_words.begin());

    std::vector<uint16_t> valid_items;
    valid_items.push_back(thuppa::valid_up(range_bin));
    valid_items.push_back(thuppa::valid_down(range_bin));
    if (valid_items.size() > thuppa::kMaxValidEntries)
      throw std::runtime_error("valid list exceeds source buffer");
    for (size_t i = 0; i < valid_items.size(); ++i)
      source_words[thuppa::kSrcValidOffset + i] = valid_items[i];

    std::vector<uint32_t> requests;
    if (do_query) {
      // UP mask request (4 response words), DOWN 5-value request around
      // angle bin 8 (5 response words).
      requests.push_back(
          thuppa::pack_request(false, false, true, range_bin, 0u));
      requests.push_back(
          thuppa::pack_request(true, false, false, range_bin, 8u));
    }
    requests.push_back(thuppa::pack_request(false, true, false, 0u, 0u));

    unsigned int response_word_count = 0;
    for (uint32_t word : requests) {
      if ((word >> thuppa::kReqEndBit) & 1u)
        break;
      const bool mask_or_values =
          ((word >> thuppa::kReqMaskOrValBit) & 1u) != 0;
      response_word_count += mask_or_values ? 4u : 5u;
    }
    if (requests.size() > thuppa::kMaxRequestWords)
      throw std::runtime_error("request list exceeds source buffer");
    for (size_t i = 0; i < requests.size(); ++i)
      source_words[thuppa::kSrcRequestOffset + i] = requests[i];

    // 2. Open device and load the xclbin.
    xrt::device device(0);
    const auto uuid = device.load_xclbin(xclbin_path);
    std::cout << "xclbin: loaded " << xclbin_path << "\n";

    xrt::kernel source_k(device, uuid, "thuppa_source");
    xrt::kernel range_k(device, uuid, "range_fft_kernel");
    xrt::kernel angle_k(device, uuid, "angle_fft_kernel");
    xrt::kernel sink_k(device, uuid, "thuppa_sink");

    // 3. Allocate DDR BOs on each kernel's memory group.
    xrt::bo source_bo(device, thuppa::kSourceWords * sizeof(uint32_t),
                      xrt::bo::flags::normal, source_k.group_id(0));
    xrt::bo angle_bo(device, thuppa::kAngleWritebackWords * sizeof(uint32_t),
                     xrt::bo::flags::normal, angle_k.group_id(0));
    xrt::bo sink_bo(device, thuppa::kSinkWords * sizeof(uint32_t),
                    xrt::bo::flags::normal, sink_k.group_id(0));

    source_bo.write(source_words.data(), source_words.size() * sizeof(uint32_t),
                    0);
    source_bo.sync(XCL_BO_SYNC_BO_TO_DEVICE);

    // 4. Start downstream consumers first, then source, and wait for all.
    auto run_sink = sink_k(sink_bo, response_word_count);
    auto run_angle = angle_k(angle_bo);
    xrt::run run_range(range_k);
    run_range.start();
    auto run_source = source_k(source_bo,
                               static_cast<unsigned int>(valid_items.size()),
                               static_cast<unsigned int>(requests.size()));

    wait_run(run_source, "thuppa_source");
    wait_run(run_range, "range_fft_kernel");
    wait_run(run_angle, "angle_fft_kernel");
    wait_run(run_sink, "thuppa_sink");
    std::cout << "kernels: all four completed\n";

    // 5. Read back AngleFFT writeback and sink captures.
    angle_bo.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    sink_bo.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    std::vector<uint32_t> angle_words(thuppa::kAngleWritebackWords);
    std::vector<uint32_t> sink_words(thuppa::kSinkWords);
    angle_bo.read(angle_words.data(), angle_words.size() * sizeof(uint32_t),
                  0);
    sink_bo.read(sink_words.data(), sink_words.size() * sizeof(uint32_t), 0);

    const size_t up_base = thuppa::kAngleWbBufferUpOffset;
    const size_t dn_base = thuppa::kAngleWbBufferDownOffset;
    const size_t mu_base = thuppa::kAngleWbMaskUpOffset;
    const size_t md_base = thuppa::kAngleWbMaskDownOffset;
    std::cout << "angle: buffer_up nonzero="
              << count_nonzero(angle_words, up_base,
                               up_base + thuppa::kAngleBufferLen)
              << "/" << thuppa::kAngleBufferLen
              << " buffer_down nonzero="
              << count_nonzero(angle_words, dn_base,
                               dn_base + thuppa::kAngleBufferLen)
              << "/" << thuppa::kAngleBufferLen
              << " mask_up nonzero="
              << count_nonzero(angle_words, mu_base,
                               mu_base + thuppa::kMaskWordsPerDir)
              << "/" << thuppa::kMaskWordsPerDir
              << " mask_down nonzero="
              << count_nonzero(angle_words, md_base,
                               md_base + thuppa::kMaskWordsPerDir)
              << "/" << thuppa::kMaskWordsPerDir << "\n";

    std::cout << "sink: range captures nonzero up="
              << count_nonzero(sink_words, thuppa::kSinkRangeUpOffset,
                               thuppa::kSinkRangeUpOffset +
                                   thuppa::kWordsPerSegment)
              << " cw0="
              << count_nonzero(sink_words, thuppa::kSinkRangeCw0Offset,
                               thuppa::kSinkRangeCw0Offset +
                                   thuppa::kWordsPerSegment)
              << " cw1="
              << count_nonzero(sink_words, thuppa::kSinkRangeCw1Offset,
                               thuppa::kSinkRangeCw1Offset +
                                   thuppa::kWordsPerSegment)
              << " down="
              << count_nonzero(sink_words, thuppa::kSinkRangeDownOffset,
                               thuppa::kSinkRangeDownOffset +
                                   thuppa::kWordsPerSegment)
              << "\n";

    if (response_word_count != 0u) {
      std::cout << "response: " << response_word_count << " words";
      const size_t n_print = std::min<size_t>(response_word_count, 16u);
      for (size_t i = 0; i < n_print; ++i) {
        std::cout << " 0x" << std::hex << std::setw(8) << std::setfill('0')
                  << sink_words[thuppa::kSinkResponseOffset + i] << std::dec;
      }
      std::cout << "\n";
    } else {
      std::cout << "response: no queries issued\n";
    }

    if (!dump_prefix.empty()) {
      write_u32_file(dump_prefix + "_angle.bin", angle_words);
      write_u32_file(dump_prefix + "_sink.bin", sink_words);
      write_u32_file(dump_prefix + "_source.bin", source_words);
      std::cout << "dump: wrote " << dump_prefix << "_{angle,sink,source}.bin\n";
    }

    std::cout << "THUPPA RUN COMPLETE\n";
    return 0;
  } catch (const std::exception &e) {
    std::cerr << "error: " << e.what() << "\n";
    return 1;
  }
}
