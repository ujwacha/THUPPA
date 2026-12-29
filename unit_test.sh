#!/usr/bin/env bash
# End-to-end unit test runner for the THUPPA pipeline.
#
# Runs, in order:
#   1. MATLAB RangeFFT golden synthesis (adc_synth.m -> input.bin/golden.bin)
#   2. RangeFFTComponent HLS csim unit test
#   3. AIE x86simulator range-FFT simulation
#   4. MATLAB PairProcessor + AngleFFT golden generation
#   5. PairProcessorComponent HLS csim unit test
#   6. AngleFFTComponent HLS csim unit test
#   7. app_component no-hardware integration test + golden point-cloud check
#   8. MATLAB golden-vs-app point-cloud plot
#   9. Consolidated point-cloud outputs in ./unit_test_out/
#
# Requirements: MATLAB, Vitis 2026.1 tools (make, vitis-run, x86simulator).
# Override tool locations with MATLAB=/path/to/matlab and VITIS_ROOT=/path/to/Vitis.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

OUT="$ROOT/unit_test_out"
LOGS="$OUT/logs"
mkdir -p "$LOGS"

step() {
  printf '\n===== %s =====\n' "$*"
}

fail() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

# ---- Locate MATLAB ---------------------------------------------------------
if [[ -n "${MATLAB:-}" ]]; then
  MATLAB_BIN="$MATLAB"
elif command -v matlab >/dev/null 2>&1; then
  MATLAB_BIN="$(command -v matlab)"
elif [[ -x /usr/local/bin/matlab ]]; then
  MATLAB_BIN=/usr/local/bin/matlab
else
  fail "MATLAB not found (set MATLAB=/path/to/matlab)"
fi
[[ -x "$MATLAB_BIN" ]] || fail "MATLAB executable not found: $MATLAB_BIN"

# ---- Locate and source Vitis environment -----------------------------------
VITIS_ROOT="${VITIS_ROOT:-}"
if [[ -z "$VITIS_ROOT" ]]; then
  for cand in \
    "/home/utsav/amd/2026.1/Vitis" \
    "${HOME:-}/amd/2026.1/Vitis" \
    "${HOME:-}/FPGA/2026.1/Vitis" \
    "${XILINX_VITIS:-}"; do
    if [[ -n "$cand" && -f "$cand/settings64.sh" ]]; then
      VITIS_ROOT="$cand"
      break
    fi
  done
fi
if [[ -n "$VITIS_ROOT" && -f "$VITIS_ROOT/settings64.sh" ]]; then
  set +u
  # shellcheck disable=SC1090
  source "$VITIS_ROOT/settings64.sh" >/dev/null 2>&1 || true
  set -u
  export LD_LIBRARY_PATH="$VITIS_ROOT/lib/lnx64.o/Ubuntu/24:$VITIS_ROOT/lib/lnx64.o/Ubuntu:$VITIS_ROOT/lib/lnx64.o:${LD_LIBRARY_PATH:-}"
fi

command -v make >/dev/null 2>&1 || fail "make not found"
command -v x86simulator >/dev/null 2>&1 || fail "x86simulator not found (source Vitis settings64.sh or set VITIS_ROOT)"

# ---- Step 1: MATLAB RangeFFT golden synthesis ------------------------------
step "1/9 MATLAB: RangeFFT synthesis + golden point cloud (adc_synth.m)"
"$MATLAB_BIN" -batch "run('RangeFFTComponent/tb/adc_synth.m')"
[[ -s RangeFFTComponent/tb/input.bin ]] || fail "adc_synth.m did not produce input.bin"
[[ -s RangeFFTComponent/tb/golden.bin ]] || fail "adc_synth.m did not produce golden.bin"

# ---- Build/run one HLS csim testbench --------------------------------------
run_csim() {
  local component="$1"
  local label="$2"
  local build="$ROOT/${component}/hls/csim/build"

  step "$label"
  if [[ ! -f "$build/csim.mk" ]]; then
    command -v vitis-run >/dev/null 2>&1 || fail "vitis-run not found for bootstrapping ${component} csim"
    echo "Bootstrapping ${component} HLS csim build..."
    (cd "$ROOT/$component" && \
      vitis-run --mode hls --csim --config hls_config.cfg --work_dir "$component")
  fi
  make -C "$build" -f csim.mk all
  (cd "$build" && ./csim.exe)
}

# ---- Step 2: RangeFFT csim --------------------------------------------------
run_csim "RangeFFTComponent" "2/9 RangeFFTComponent HLS csim unit test"

# ---- Step 3: AIE x86simulator ----------------------------------------------
step "3/9 AIE x86simulator range-FFT simulation"
channels=$(awk -F= '/^[[:space:]]*aie_channels[[:space:]]*=/{gsub(/[[:space:]]/,"",$2); print $2; exit}' RangeFFTComponent/tb/tb_config.txt)
frames=$(awk -F= '/^[[:space:]]*frames[[:space:]]*=/{gsub(/[[:space:]]/,"",$2); print $2; exit}' RangeFFTComponent/tb/tb_config.txt)
channels="${channels:-128}"
frames="${frames:-1}"
expected_lines=$((channels * frames * 512))

marker="$LOGS/.aie_x86sim_marker"
: >"$marker"
aie_log="$LOGS/aie_x86sim.log"
x86_rc=0
(cd "$ROOT/aie_component" && x86simulator --pkg-dir=./Work) >"$aie_log" 2>&1 || x86_rc=$?
tail -n 25 "$aie_log"
if (( x86_rc != 0 )); then
  fail "AIE x86simulator failed with exit code $x86_rc (see $aie_log)"
fi

for n in 0 1 2; do
  out_file="$ROOT/aie_component/x86simulator_output/data/temp_output${n}.txt"
  [[ -s "$out_file" ]] || fail "missing AIE range output: $out_file"
  [[ "$out_file" -nt "$marker" ]] || fail "stale AIE range output (not rewritten): $out_file"
  lines=$(wc -l <"$out_file")
  if (( lines < expected_lines )); then
    fail "$out_file has $lines line(s), expected at least $expected_lines"
  fi
done
echo "AIE range outputs refreshed: temp_output0..2.txt (${expected_lines} lines each expected)"

# ---- Step 4: MATLAB downstream golden generation ---------------------------
step "4/9 MATLAB: PairProcessor + AngleFFT golden generation"
"$MATLAB_BIN" -batch "addpath(fullfile(pwd,'PairProcessorComponent','tb')); pair_golden; addpath(fullfile(pwd,'AngleFFTComponent','tb')); angle_golden;"

# ---- Step 5: PairProcessor csim --------------------------------------------
run_csim "PairProcessorComponent" "5/9 PairProcessorComponent HLS csim unit test"

# ---- Step 6: AngleFFT csim --------------------------------------------------
run_csim "AngleFFTComponent" "6/9 AngleFFTComponent HLS csim unit test"

# ---- Step 7: app integration test ------------------------------------------
step "7/9 app_component no-HW integration test"
set +e
"$ROOT/app_component/tb/run_tb.sh"
app_rc=$?
set -e
if (( app_rc != 0 )); then
  echo "WARNING: app_component test returned $app_rc; continuing to emit point clouds."
fi

# Always regenerate the CLI point-cloud CSV from the fresh component outputs.
if [[ -x "$ROOT/app_component/tb/out/app_nohw" && \
      -f "$ROOT/app_component/tb/out/component_pair_bo_f1.bin" && \
      -f "$ROOT/AngleFFTComponent/tb/out/writeback_f1.bin" ]]; then
  "$ROOT/app_component/tb/out/app_nohw" \
    "$ROOT/app_component/tb/out/component_pair_bo_f1.bin" \
    "$ROOT/AngleFFTComponent/tb/out/writeback_f1.bin" \
    "$ROOT/app_component/tb/out/component_points_f1.csv"
fi

# ---- Step 8: MATLAB point-cloud plot ---------------------------------------
step "8/9 MATLAB: golden vs app point-cloud plot"
"$MATLAB_BIN" -batch "addpath(fullfile(pwd,'app_component','tb')); plot_golden_vs_app('RangeFFTComponent/tb/golden.bin','app_component/tb/out/component_points_f1.csv',1);"

# ---- Step 9: Collect point-cloud outputs -----------------------------------
step "9/9 Point-cloud outputs"
cp -f "$ROOT/RangeFFTComponent/tb/golden.bin" "$OUT/golden.bin"
cp -f "$ROOT/app_component/tb/out/component_points_f1.csv" "$OUT/app_points_f1.csv"
if [[ -f "$ROOT/app_component/tb/out/golden_vs_app_f1.png" ]]; then
  cp -f "$ROOT/app_component/tb/out/golden_vs_app_f1.png" "$OUT/golden_vs_app_f1.png"
fi
if [[ -f "$ROOT/RangeFFTComponent/tb/truth.mat" ]]; then
  cp -f "$ROOT/RangeFFTComponent/tb/truth.mat" "$OUT/truth.mat"
fi
awk 'BEGIN{print "frame,range_m,velocity_mps,angle_deg,level_db"}
     !/^#/ && NF >= 5 {print $1","$2","$3","$4","$5}' \
  "$ROOT/RangeFFTComponent/tb/golden.bin" >"$OUT/golden_points.csv"

golden_count=$(awk '!/^#/ && NF >= 4 {n++} END{print n+0}' "$OUT/golden.bin")
app_count=$(awk 'NR > 1 {n++} END{print n+0}' "$OUT/app_points_f1.csv")

cat <<EOF

Point-cloud summary:
  Golden points      : $golden_count
  App points         : $app_count
  Golden point cloud : $OUT/golden.bin
  Golden CSV         : $OUT/golden_points.csv
  App point cloud    : $OUT/app_points_f1.csv
  Side-by-side plot  : $OUT/golden_vs_app_f1.png
  AIE simulator log  : $LOGS/aie_x86sim.log
EOF

if (( app_rc != 0 )); then
  echo "UNIT TEST RESULT: FAIL (app_component test exit code $app_rc)" >&2
  exit "$app_rc"
fi
echo "UNIT TEST RESULT: PASS"
