#!/usr/bin/env bash
# End-to-end csim functional test for PairProcessorComponent.
#   1. MATLAB export of the current processing.m input (range FFTs).
#   2. Vitis HLS csim testbench: runs AngleFFTComponent (with real AIE x86sim
#      128-point angle FFTs via run_aie_angle_fft.py) and PairProcessor kernel.
#   3. MATLAB plot of the output CSVs.
set -euo pipefail

SIM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SIM_DIR"
mkdir -p data out

echo "=== [1/3] MATLAB input export ==="
matlab -batch "run('${SIM_DIR}/export_input.m')"

echo "=== [2/3] Vitis HLS csim E2E ==="
set +u
source /home/light/FPGA/2026.1/Vitis/settings64.sh >/dev/null 2>&1 || true
set -u
export PAIR_SIM_DIR="${SIM_DIR}"
rm -rf "${SIM_DIR}/build"
vitis-run --mode hls --csim --config hls_config.cfg --work_dir build

echo "=== [3/3] MATLAB output plot ==="
matlab -batch "run('${SIM_DIR}/plot_output.m')"

echo "=== E2E complete ==="
echo "Outputs: ${SIM_DIR}/out/e2e_output.csv"
echo "         ${SIM_DIR}/out/e2e_candidates.csv"
echo "         ${SIM_DIR}/out/e2e_plot.png"
