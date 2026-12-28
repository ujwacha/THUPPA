// text_to_hex.cpp - convert PairProcessor functional-simulation text input
// (PairProcessorComponent/sim/data/range_input.csv) into the co-simulation
// memory image (integration_project/cosim/data/mem_input.hex).
//
// Input CSV layout (header + 128*2048 rows):
//   ch,bin,up_word,cw_word,down_word
//   - ch   : RX channel, 0..127
//   - bin  : range bin, 0..2047
//   - words: 32-bit packed cint16 (real [15:0], imag [31:16]), hex
//
// Output hex layout (786432 lines, one 32-bit word per line):
//   word_index = ((ch * 2048) + bin) * 3 + segment
//   segment: 0 = UP, 1 = CW, 2 = DOWN
// The order is channel-major: ch 0 bins 0..2047, then ch 1, etc.

#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

namespace {

constexpr int kRows = 2048;
constexpr int kCh = 128;
constexpr long kSamples = static_cast<long>(kRows) * kCh; // 262144
constexpr long kSegments = 3;
constexpr long kTotalWords = kSamples * kSegments; // 786432

struct Options {
  std::string input = "PairProcessorComponent/sim/data/range_input.csv";
  std::string output = "integration_project/cosim/data/mem_input.hex";
  bool input_set = false;
  bool output_set = false;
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

std::vector<std::string> split_csv(const std::string& line) {
  std::vector<std::string> fields;
  size_t start = 0;
  while (true) {
    size_t comma = line.find(',', start);
    if (comma == std::string::npos) {
      fields.push_back(trim(line.substr(start)));
      break;
    }
    fields.push_back(trim(line.substr(start, comma - start)));
    start = comma + 1;
  }
  return fields;
}

bool parse_uint_dec(const std::string& s, int& out) {
  if (s.empty()) return false;
  long value = 0;
  for (char c : s) {
    if (c < '0' || c > '9') return false;
    value = value * 10 + (c - '0');
    if (value > 1000000) return false;
  }
  out = static_cast<int>(value);
  return true;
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
      << "Usage: " << argv0 << " [options] [input_csv] [output_hex]\n"
      << "\n"
      << "Convert PairProcessor functional-simulation range_input.csv into the\n"
      << "co-simulation mem_input.hex image (786432 32-bit words, one per line).\n"
      << "Word index = ((ch * 2048) + bin) * 3 + segment (0=UP, 1=CW, 2=DOWN).\n"
      << "\n"
      << "Options:\n"
      << "  -i, --input PATH    input CSV\n"
      << "                      (default: PairProcessorComponent/sim/data/range_input.csv)\n"
      << "  -o, --output PATH   output hex\n"
      << "                      (default: integration_project/cosim/data/mem_input.hex)\n"
      << "  -h, --help          show this help\n"
      << "\n"
      << "Defaults are relative to the project root.\n";
}

// Returns false on --help (caller exits 0) or on error (after printing error).
bool parse_args(int argc, char** argv, Options& opt, bool& show_help) {
  show_help = false;
  std::vector<std::string> positional;
  for (int i = 1; i < argc; ++i) {
    std::string arg = argv[i];
    if (arg == "-h" || arg == "--help") {
      show_help = true;
      return true;
    }
    if (arg == "-i" || arg == "--input" || arg == "-o" || arg == "--output") {
      if (i + 1 >= argc) {
        std::cerr << "text_to_hex: error: missing value for " << arg << "\n";
        return false;
      }
      std::string value = argv[++i];
      if (arg == "-i" || arg == "--input") {
        opt.input = value;
        opt.input_set = true;
      } else {
        opt.output = value;
        opt.output_set = true;
      }
      continue;
    }
    if (arg.rfind("--input=", 0) == 0) {
      opt.input = arg.substr(std::string("--input=").size());
      opt.input_set = true;
      continue;
    }
    if (arg.rfind("--output=", 0) == 0) {
      opt.output = arg.substr(std::string("--output=").size());
      opt.output_set = true;
      continue;
    }
    if (!arg.empty() && arg[0] == '-') {
      std::cerr << "text_to_hex: error: unknown option " << arg << "\n";
      return false;
    }
    positional.push_back(arg);
  }
  if (positional.size() > 2) {
    std::cerr << "text_to_hex: error: too many positional arguments\n";
    return false;
  }
  if (!positional.empty()) {
    if (opt.input_set) {
      std::cerr << "text_to_hex: error: input specified twice\n";
      return false;
    }
    opt.input = positional[0];
  }
  if (positional.size() > 1) {
    if (opt.output_set) {
      std::cerr << "text_to_hex: error: output specified twice\n";
      return false;
    }
    opt.output = positional[1];
  }
  if (opt.input.empty() || opt.output.empty()) {
    std::cerr << "text_to_hex: error: paths must not be empty\n";
    return false;
  }
  return true;
}

} // namespace

int main(int argc, char** argv) {
  std::ios::sync_with_stdio(false);

  Options opt;
  bool show_help = false;
  if (!parse_args(argc, argv, opt, show_help)) return 2;
  if (show_help) {
    print_usage(argv[0]);
    return 0;
  }

  std::ifstream in(opt.input, std::ios::binary);
  if (!in) {
    std::cerr << "text_to_hex: error: cannot open input CSV: " << opt.input
              << "\n";
    return 1;
  }

  std::vector<uint32_t> up(static_cast<size_t>(kSamples));
  std::vector<uint32_t> cw(static_cast<size_t>(kSamples));
  std::vector<uint32_t> down(static_cast<size_t>(kSamples));
  std::vector<uint8_t> seen(static_cast<size_t>(kSamples), 0);

  bool have_header = false;
  long line_no = 0;
  long row_count = 0;
  std::string line;
  while (std::getline(in, line)) {
    ++line_no;
    std::string trimmed = trim(line);
    if (trimmed.empty()) continue;

    if (!have_header) {
      std::vector<std::string> fields = split_csv(trimmed);
      if (fields.size() != 5 || fields[0] != "ch" || fields[1] != "bin" ||
          fields[2] != "up_word" || fields[3] != "cw_word" ||
          fields[4] != "down_word") {
        std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                  << ": expected CSV header "
                     "'ch,bin,up_word,cw_word,down_word'\n";
        return 1;
      }
      have_header = true;
      continue;
    }

    std::vector<std::string> fields = split_csv(trimmed);
    if (fields.size() != 5) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": expected 5 CSV fields, got " << fields.size() << "\n";
      return 1;
    }

    int ch = 0;
    int bin = 0;
    uint32_t up_word = 0;
    uint32_t cw_word = 0;
    uint32_t down_word = 0;
    if (!parse_uint_dec(fields[0], ch) || ch < 0 || ch >= kCh) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": invalid channel '" << fields[0] << "' (expected 0.."
                << (kCh - 1) << ")\n";
      return 1;
    }
    if (!parse_uint_dec(fields[1], bin) || bin < 0 || bin >= kRows) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": invalid range bin '" << fields[1] << "' (expected 0.."
                << (kRows - 1) << ")\n";
      return 1;
    }
    if (!parse_hex32(fields[2], up_word)) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": invalid up_word '" << fields[2] << "'\n";
      return 1;
    }
    if (!parse_hex32(fields[3], cw_word)) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": invalid cw_word '" << fields[3] << "'\n";
      return 1;
    }
    if (!parse_hex32(fields[4], down_word)) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": invalid down_word '" << fields[4] << "'\n";
      return 1;
    }

    const long idx = static_cast<long>(ch) * kRows + bin;
    if (seen[static_cast<size_t>(idx)]) {
      std::cerr << "text_to_hex: error: " << opt.input << ":" << line_no
                << ": duplicate row for ch=" << ch << " bin=" << bin << "\n";
      return 1;
    }
    seen[static_cast<size_t>(idx)] = 1;
    up[static_cast<size_t>(idx)] = up_word;
    cw[static_cast<size_t>(idx)] = cw_word;
    down[static_cast<size_t>(idx)] = down_word;
    ++row_count;
  }

  if (in.bad()) {
    std::cerr << "text_to_hex: error: read failure on " << opt.input << "\n";
    return 1;
  }
  if (!have_header) {
    std::cerr << "text_to_hex: error: " << opt.input << " is empty\n";
    return 1;
  }
  if (row_count != kSamples) {
    long missing = 0;
    for (uint8_t flag : seen)
      if (!flag) ++missing;
    std::cerr << "text_to_hex: error: " << opt.input << " has " << row_count
              << " data rows, expected " << kSamples << " (missing " << missing
              << " channel/bin positions)\n";
    return 1;
  }

  std::filesystem::path out_path(opt.output);
  if (out_path.has_parent_path()) {
    std::error_code ec;
    std::filesystem::create_directories(out_path.parent_path(), ec);
    if (ec) {
      std::cerr << "text_to_hex: error: cannot create output directory '"
                << out_path.parent_path().string() << "': " << ec.message()
                << "\n";
      return 1;
    }
  }

  std::ofstream out(opt.output, std::ios::binary);
  if (!out) {
    std::cerr << "text_to_hex: error: cannot open output hex: " << opt.output
              << "\n";
    return 1;
  }

  char buf[16];
  for (long idx = 0; idx < kSamples; ++idx) {
    const uint32_t words[3] = {
        up[static_cast<size_t>(idx)],
        cw[static_cast<size_t>(idx)],
        down[static_cast<size_t>(idx)],
    };
    for (int seg = 0; seg < 3; ++seg) {
      std::snprintf(buf, sizeof(buf), "%08x\n", words[seg]);
      out << buf;
    }
  }
  out.close();
  if (!out) {
    std::cerr << "text_to_hex: error: write failure on " << opt.output << "\n";
    return 1;
  }

  std::cout << "text_to_hex: read " << row_count << " rows from " << opt.input
            << "\n";
  std::cout << "text_to_hex: wrote " << kTotalWords << " words to "
            << opt.output << "\n";
  return 0;
}
