#!/usr/bin/env bash
set -euo pipefail

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
OUT="$HERE/out"
CXX="${CXX:-g++}"

# Actual component testbench outputs consumed by the no-HW app.
PAIR_MM="${PAIR_MM:-$ROOT/PairProcessorComponent/tb/out/mm_f1.txt}"
ANGLE_WB="${ANGLE_WB:-$ROOT/AngleFFTComponent/tb/out/writeback_f1.bin}"
GOLDEN_BIN="${GOLDEN_BIN:-$ROOT/RangeFFTComponent/tb/golden.bin}"

if [[ ! -f "$PAIR_MM" ]]; then
  echo "ERROR: missing PairProcessor output: $PAIR_MM" >&2
  echo "Run PairProcessorComponent/tb/test.cpp first." >&2
  exit 1
fi
if [[ ! -f "$ANGLE_WB" ]]; then
  echo "ERROR: missing AngleFFT writeback: $ANGLE_WB" >&2
  echo "Run AngleFFTComponent/tb/test.cpp first." >&2
  exit 1
fi
if [[ ! -f "$GOLDEN_BIN" ]]; then
  echo "ERROR: missing golden point cloud: $GOLDEN_BIN" >&2
  echo "Run RangeFFTComponent/tb/adc_synth.m first." >&2
  exit 1
fi

mkdir -p "$OUT"

# No-hardware app binary: same app.cpp source, XRT path excluded by ifdef.
"$CXX" -std=c++17 -O2 -Wall -Wextra \
  -DTHUPPA_APP_NO_HW -I"$ROOT/common" \
  "$ROOT/app_component/app.cpp" -o "$OUT/app_nohw"

# Testbench includes app.cpp (no-HW path), converts PairProcessor mm output
# to pair_bo, reads AngleFFT writeback directly, and checks reconstruction.
"$CXX" -std=c++17 -O2 -Wall -Wextra \
  -I"$ROOT/common" \
  "$HERE/test.cpp" -o "$OUT/test_app"

"$OUT/test_app" \
  --pair-mm "$PAIR_MM" \
  --angle-wb "$ANGLE_WB" \
  --golden-bin "$GOLDEN_BIN" \
  --out-dir "$OUT" \
  --cli-app "$OUT/app_nohw"
