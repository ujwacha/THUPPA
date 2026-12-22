#!/usr/bin/env bash
# End-to-end csim functional test for the TrapezoidAlgorithm project (PairProcessorComponent).
#
# Usage:
#   ./run_e2e.sh                # reuse existing data/ CSVs, incremental build+csim
#   ./run_e2e.sh --regenerate   # re-export data/ from MATLAB first, then build+csim
#
# Run from project root. Incremental build is driven by the root Makefile (make e2e).
# The script re-enters the 'myubuntu' distrobox and sources the Vitis settings
# when run from the host (same pattern as serious-aie-fft/hls.sh).
# After it finishes, run PairProcessorComponent/sim/plot_output.m in MATLAB to
# display and save out/e2e_plot.png.
set -euo pipefail

REGENERATE=0
for arg in "$@"; do
  case "$arg" in
    --regenerate)
      REGENERATE=1
      ;;
    -h|--help)
      sed -n '2,12p' "${BASH_SOURCE[0]}"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Usage: $0 [--regenerate]" >&2
      exit 2
      ;;
  esac
done

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SIM_DIR="${ROOT_DIR}/PairProcessorComponent/sim"
CONTAINER="myubuntu"
VITIS_ROOT="${HOME}/FPGA/2026.1/Vitis"
SETTINGS="${VITIS_ROOT}/settings64.sh"

# ---- always run inside the distrobox ---------------------------------------
# CONTAINER_ID / DISTROBOX_ENTER_PATH are set by distrobox-enter; if neither is
# present we are on the host (where CMake/Distro make may be missing or use an
# old libstdc++) and need to hop in first.
if [ -z "${CONTAINER_ID:-}" ] && [ -z "${DISTROBOX_ENTER_PATH:-}" ]; then
  if command -v distrobox >/dev/null 2>&1; then
    echo "==> entering distrobox '${CONTAINER}'"
    exec distrobox enter "${CONTAINER}" -- bash -lc \
      'cd "$1" || exit 1; shift; exec bash ./run_e2e.sh "$@"' _ "${ROOT_DIR}" "$@"
  fi
  echo "ERROR: not inside distrobox '${CONTAINER}' and 'distrobox' not found." >&2
  exit 1
fi

# ---- make sure the Vitis tools are on PATH (inside the container) ----------
if [ -f "${SETTINGS}" ]; then
  # settings64.sh is not nounset-clean; relax -u around it.
  set +u
  # shellcheck disable=SC1090
  source "${SETTINGS}" >/dev/null 2>&1 || true
  set -u
fi

if ! command -v vitis-run >/dev/null 2>&1 || ! command -v aiecompiler >/dev/null 2>&1; then
  echo "ERROR: vitis-run/aiecompiler not found after sourcing ${SETTINGS}" >&2
  exit 1
fi

# Vitis ships its own GNU make but settings64.sh does not put it on PATH, and a
# bare distrobox image often has none. Use the bundled one if the container is
# missing make.
VITIS_MAKE_DIR="${HOME}/FPGA/2026.1/tps/lnx64/make-4.2.1/bin"
if ! command -v make >/dev/null 2>&1 && [ -x "${VITIS_MAKE_DIR}/make" ]; then
  export PATH="${VITIS_MAKE_DIR}:${PATH}"
fi

mkdir -p "${SIM_DIR}/data" "${SIM_DIR}/out"

if [[ "${REGENERATE}" == "1" ]]; then
  echo "=== MATLAB input export ==="
  matlab -batch "run('${SIM_DIR}/export_input.m')"
else
  echo "=== Using existing inputs in data/ ==="
  if [[ ! -f "${SIM_DIR}/data/range_input.csv" || ! -f "${SIM_DIR}/data/sim_params.csv" ]]; then
    echo "ERROR: missing PairProcessorComponent/sim/data/range_input.csv or sim_params.csv." >&2
    echo "Run with --regenerate first." >&2
    exit 1
  fi
fi

echo "=== Incremental build + Vitis HLS csim E2E ==="
make -C "${ROOT_DIR}" e2e

echo "=== E2E complete ==="
echo "Outputs: ${SIM_DIR}/out/e2e_output.csv"
echo "         ${SIM_DIR}/out/e2e_candidates.csv"
echo "Run PairProcessorComponent/sim/plot_output.m in MATLAB to display and save out/e2e_plot.png."
