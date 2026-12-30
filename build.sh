#!/usr/bin/env bash
# Build THUPPA components serially. The default builds the AIE graph for x86sim;
# hardware linking is available with the explicit hw or hw_emu target.
#
# Usage:
#   ./build.sh           # HLS + AIE x86sim + PetaLinux host app
#   ./build.sh x86sim    # same as the default
#   ./build.sh hw        # hardware AIE build + link + host app
#   ./build.sh hw_emu    # hardware-emulation link + host app
#
# Override tool locations with VITIS_ROOT, PLATFORM, or SYSROOT.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-x86sim}"

usage() {
  cat <<'EOF'
Usage: ./build.sh [x86sim|hw|hw_emu]

Builds the HLS components one at a time, then builds the AIE graph. The
x86sim default skips hardware linking; hw and hw_emu also link the accelerator
container. All modes cross-compile the PetaLinux host application.

Environment overrides:
  VITIS_ROOT  Vitis installation directory
  PLATFORM    VEK280 .xpfm platform file
  SYSROOT     PetaLinux cortexa72-cortexa53 sysroot
EOF
}

case "$TARGET" in
  x86sim|hw|hw_emu) ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    echo "ERROR: unsupported target '$TARGET' (expected 'x86sim', 'hw', or 'hw_emu')." >&2
    usage >&2
    exit 2
    ;;
esac

VITIS_ROOT="${VITIS_ROOT:-${XILINX_VITIS:-/home/utsav/amd/2026.1/Vitis}}"
SETTINGS="$VITIS_ROOT/settings64.sh"
PLATFORM="${PLATFORM:-$VITIS_ROOT/base_platforms/xilinx_vek280_base_202610_1/xilinx_vek280_base_202610_1.xpfm}"
SYSROOT="${SYSROOT:-/opt/petalinux/2026.1/sysroots/cortexa72-cortexa53-amd-linux}"
AARCH64_CXX="${AARCH64_CXX:-$VITIS_ROOT/gnu/aarch64/lin/aarch64-linux/bin/aarch64-linux-gnu-g++}"

if [[ ! -f "$SETTINGS" ]]; then
  echo "ERROR: Vitis settings not found: $SETTINGS" >&2
  echo "Set VITIS_ROOT to your Vitis installation." >&2
  exit 1
fi
if [[ ! -f "$PLATFORM" ]]; then
  echo "ERROR: Vitis platform not found: $PLATFORM" >&2
  echo "Set PLATFORM to the VEK280 .xpfm file." >&2
  exit 1
fi
if [[ ! -d "$SYSROOT" ]]; then
  echo "ERROR: PetaLinux sysroot not found: $SYSROOT" >&2
  echo "Set SYSROOT to the cortexa72-cortexa53 sysroot." >&2
  exit 1
fi
if [[ ! -x "$AARCH64_CXX" ]]; then
  echo "ERROR: AArch64 compiler not found: $AARCH64_CXX" >&2
  echo "Set AARCH64_CXX to a PetaLinux-compatible aarch64-linux-gnu-g++ compiler." >&2
  exit 1
fi

# settings64.sh may use unset variables internally.
set +u
# shellcheck disable=SC1090
source "$SETTINGS" >/dev/null 2>&1
set -u

for tool in v++ cmake make; do
  command -v "$tool" >/dev/null 2>&1 || {
    echo "ERROR: '$tool' was not found after sourcing $SETTINGS" >&2
    exit 1
  }
done

export LD_LIBRARY_PATH="$VITIS_ROOT/lib/lnx64.o/Ubuntu/24:$VITIS_ROOT/lib/lnx64.o/Ubuntu:$VITIS_ROOT/lib/lnx64.o:${LD_LIBRARY_PATH:-}"

# HLS kernels are built for a PL target even when the AIE graph uses x86sim.
HLS_TARGET="$TARGET"
if [[ "$TARGET" == x86sim ]]; then
  HLS_TARGET=hw
fi

step() {
  printf '\n========== %s ==========\n' "$*"
}

build_hls_component() {
  local component="$1"

  step "HLS component: $component"
  # v++ is invoked synchronously; the next component starts only after this
  # compile completes. Source/top/package settings come from hls_config.cfg;
  # package.output.file names the .xo in the component directory, and --work_dir
  # is command-line-only in HLS mode.
  (cd "$ROOT_DIR/$component" && \
    v++ --compile --mode hls \
      --config hls_config.cfg \
      --work_dir .)
}

# Build PL components one by one. PairProcessor is built as its own HLS
# component using its configured IP-catalog package format; the active
# thuppa_system_project link config links the four XO kernels listed below.
build_hls_component thuppa_source
build_hls_component RangeFFTComponent
build_hls_component PairProcessorComponent
build_hls_component AngleFFTComponent

for xo in \
  "$ROOT_DIR/RangeFFTComponent/range_fft_kernel.xo" \
  "$ROOT_DIR/AngleFFTComponent/angle_fft_kernel.xo" \
  "$ROOT_DIR/PairProcessorComponent/pair_processor_kernel.xo" \
  "$ROOT_DIR/thuppa_source/thuppa_source.xo"; do
  [[ -s "$xo" ]] || {
    echo "ERROR: expected HLS output was not produced: $xo" >&2
    exit 1
  }
done

# hw_emu uses the hardware AIE archive; the default builds a separate x86sim
# archive and consequently does not run the hardware-container link stage.
if [[ "$TARGET" == x86sim ]]; then
  AIE_TARGET=x86sim
else
  AIE_TARGET=hw
fi
step "AIE graph: $AIE_TARGET"
AIE_BUILD="$ROOT_DIR/aie_component/build/$AIE_TARGET"
cmake -S "$ROOT_DIR/aie_component" -B "$AIE_BUILD" \
  -DVITIS_TARGET="$AIE_TARGET" \
  -DVITIS_PLATFORM_PATH="$PLATFORM"
cmake --build "$AIE_BUILD" --parallel 1
[[ -s "$AIE_BUILD/libadf.a" ]] || {
  echo "ERROR: AIE build did not produce $AIE_BUILD/libadf.a" >&2
  exit 1
}

LINK_BUILD=""
if [[ "$TARGET" == x86sim ]]; then
  step "Skipping hardware link for x86sim"
  echo "The x86sim AIE archive is for simulation and cannot be linked into a hardware container."
else
  # Link after every hardware kernel and the AIE archive have finished.
  # Active connectivity is in thuppa_system_project/hw_link/*.cfg.
  step "Link accelerator container: $TARGET"
  LINK_BUILD="$ROOT_DIR/thuppa_system_project/build/$TARGET"
  mkdir -p "$LINK_BUILD"
  (
    cd "$LINK_BUILD"
    # Vitis 2026.1 embedded/PetaLinux flow links the PL kernels and AIE archive
    # into an extensible XSA; v++ rejects .xclbin as the link output here.
    v++ --link \
      --platform "$PLATFORM" \
      --target "$TARGET" \
      --config "$ROOT_DIR/thuppa_system_project/hw_link/binary_container_1-link.cfg" \
      "$ROOT_DIR/RangeFFTComponent/range_fft_kernel.xo" \
      "$ROOT_DIR/AngleFFTComponent/angle_fft_kernel.xo" \
      "$ROOT_DIR/PairProcessorComponent/pair_processor_kernel.xo" \
      "$ROOT_DIR/thuppa_source/thuppa_source.xo" \
      "$ROOT_DIR/aie_component/build/$AIE_TARGET/libadf.a" \
      -o "$LINK_BUILD/binary_container_1.xsa"
  )
  [[ -s "$LINK_BUILD/binary_container_1.xsa" ]] || {
    echo "ERROR: linker did not produce $LINK_BUILD/binary_container_1.xsa" >&2
    exit 1
  }
fi

# Build the embedded ARM host executable last, using the matching PetaLinux
# sysroot. This does not execute the binary on the development machine.
step "PetaLinux host application"
APP_BUILD="$ROOT_DIR/app_component/build"
mkdir -p "$APP_BUILD"
"$AARCH64_CXX" \
  -std=c++17 -O2 -Wall -Wextra \
  -I"$ROOT_DIR/common" \
  --sysroot="$SYSROOT" \
  "$ROOT_DIR/app_component/app.cpp" \
  -L"$SYSROOT/usr/lib" \
  -Wl,-rpath-link,"$SYSROOT/usr/lib" \
  -lxrt_coreutil -lpthread -lrt -lstdc++ \
  -o "$APP_BUILD/app"

# Package the linked XSA and AIE archive into a bootable SD-card image.
# The host executable and input frame are copied onto the card so the app can
# be launched directly on the VEK280 once it boots from the image.
if [[ -n "$LINK_BUILD" ]]; then
  step "Package SD card image: $TARGET"
  PKG_CFG="$ROOT_DIR/thuppa_system_project/package/package.cfg"
  PKG_RUN_CFG="$LINK_BUILD/package_run.cfg"
  # Vitis IDE-only metadata is not accepted by the v++ package config parser.
  sed '/^enable_aie_debug=/d' "$PKG_CFG" > "$PKG_RUN_CFG"
  printf '\n' >> "$PKG_RUN_CFG"
  (
    cd "$LINK_BUILD"
    v++ --platform "$PLATFORM" \
      --target "$TARGET" \
      --package \
      --config "$PKG_RUN_CFG" \
      --package.generate_sdcard \
      --package.sd_file "$APP_BUILD/app" \
      --package.sd_file "$ROOT_DIR/RangeFFTComponent/tb/input.bin" \
      "$LINK_BUILD/binary_container_1.xsa" \
      "$ROOT_DIR/aie_component/build/$AIE_TARGET/libadf.a" \
      -o "$LINK_BUILD/binary_container_1.xclbin"
  )
  [[ -s "$LINK_BUILD/binary_container_1.xclbin" ]] || {
    echo "ERROR: packager did not produce $LINK_BUILD/binary_container_1.xclbin" >&2
    exit 1
  }
  [[ -s "$LINK_BUILD/package/sd_card.img" || -s "$LINK_BUILD/sd_card.img" ]] || {
    echo "ERROR: packager did not produce an SD card image under $LINK_BUILD" >&2
    exit 1
  }
fi

cat <<EOF

Build complete ($TARGET).
  AIE archive: $AIE_BUILD/libadf.a
EOF
if [[ -n "$LINK_BUILD" ]]; then
  echo "  Accelerator: $LINK_BUILD/binary_container_1.xsa"
  echo "  XCLBIN:      $LINK_BUILD/binary_container_1.xclbin"
  echo "  SD card:     $LINK_BUILD/package/sd_card.img"
fi
echo "  Host app:    $APP_BUILD/app"
