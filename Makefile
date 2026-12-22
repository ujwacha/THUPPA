# Root build orchestration for the TrapezoidAlgorithm project.
#
# Incremental build targets (GNU make checks source/header timestamps):
#   make            build AIE x86sim, RangeFFT csim, PairProcessor e2e csim
#                   (the e2e csim compiles PairProcessor + AngleFFT sources)
#   make aie        build aie_component x86sim (libadf.a / Work) if changed
#   make range      build RangeFFTComponent csim binary if changed
#   make angle      ensure AngleFFTComponent sources are compiled into the
#                   PairProcessor e2e csim binary (tb_e2e.cpp includes them)
#   make pair       build PairProcessorComponent e2e csim binary if changed
#   make e2e        build everything, then run the PairProcessor csim E2E
#   make range-test run the RangeFFTComponent csim testbench
#   make help       show this help
#
# Runtime data comes from PairProcessorComponent/sim/data.  Use
#   ./run_e2e.sh [--regenerate]
# from the project root to optionally regenerate that data from MATLAB before
# running `make e2e`.

ROOT := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
VITIS_ROOT ?= /home/light/FPGA/2026.1/Vitis
VITIS_SETTINGS ?= $(VITIS_ROOT)/settings64.sh

AIE_BUILD   := $(ROOT)/aie_component/build/x86sim
RANGE_DIR   := $(ROOT)/RangeFFTComponent
RANGE_BUILD := $(RANGE_DIR)/RangeFFTComponent/hls/csim/build
PAIR_SIM    := $(ROOT)/PairProcessorComponent/sim
PAIR_BUILD  := $(PAIR_SIM)/build/hls/csim/build

# clang++ from Vitis needs libboost from Vitis/lib/lnx64.o at runtime.
VITIS_ENV := source "$(VITIS_SETTINGS)" >/dev/null 2>&1 || true; \
  export LD_LIBRARY_PATH="$(VITIS_ROOT)/lib/lnx64.o/Ubuntu/24:$(VITIS_ROOT)/lib/lnx64.o/Ubuntu:$(VITIS_ROOT)/lib/lnx64.o:$${LD_LIBRARY_PATH:-}";

.PHONY: all aie range angle pair e2e range-test help

all: aie range angle

help:
	@sed -n '2,16p' "$(firstword $(MAKEFILE_LIST))"

# AIE x86sim graph build.  The generated CMake build already tracks
# aie_component/src/graph.cpp, graph.h and aiecompiler.cfg dependencies.
# Invoke the generated Makefile directly instead of `cmake --build` so the
# cached CMAKE_MAKE_PROGRAM (/bin/gmake) is not required.
aie:
	@echo "==> AIE x86sim (incremental)"
	@$(VITIS_ENV) $(MAKE) -C "$(AIE_BUILD)" all

# RangeFFTComponent csim build.  Vitis generates csim.mk with per-source
# rules and .d header dependencies; invoking it directly keeps the build
# incremental (vitis-run would regenerate csim.mk and force a rebuild).
$(RANGE_BUILD)/csim.mk:
	@echo "==> Bootstrap RangeFFTComponent csim build (one-time)"
	@$(VITIS_ENV) cd "$(RANGE_DIR)" && \
	  vitis-run --mode hls --csim --config hls_config.cfg --work_dir RangeFFTComponent

range: $(RANGE_BUILD)/csim.mk
	@echo "==> RangeFFTComponent csim (incremental)"
	@$(VITIS_ENV) $(MAKE) -C "$(RANGE_BUILD)" -f csim.mk all

range-test: range
	@echo "==> Running RangeFFTComponent csim"
	@$(VITIS_ENV) cd "$(RANGE_BUILD)" && ./sim.sh

# PairProcessor end-to-end csim build.  tb_e2e.cpp textually includes the
# AngleFFTComponent sources, so obj/tb_e2e.d tracks both components and only
# affected object files are recompiled.
$(PAIR_BUILD)/csim.mk:
	@echo "==> Bootstrap PairProcessor csim build (one-time)"
	@$(MAKE) -C "$(ROOT)" aie
	@bash -c 'source "$(VITIS_SETTINGS)" >/dev/null 2>&1 || true; \
	  export LD_LIBRARY_PATH="$(VITIS_ROOT)/lib/lnx64.o/Ubuntu/24:$(VITIS_ROOT)/lib/lnx64.o/Ubuntu:$(VITIS_ROOT)/lib/lnx64.o:$${LD_LIBRARY_PATH:-}"; \
	  export PAIR_SIM_DIR="$(PAIR_SIM)"; \
	  cd "$(PAIR_SIM)" && \
	  vitis-run --mode hls --csim --config hls_config.cfg --work_dir build'

pair: $(PAIR_BUILD)/csim.mk
	@echo "==> PairProcessor + AngleFFT csim (incremental)"
	@$(VITIS_ENV) $(MAKE) -C "$(PAIR_BUILD)" -f csim.mk all

# AngleFFTComponent has no standalone testbench; its sources are compiled in
# the PairProcessor e2e testbench (see PairProcessorComponent/sim/tb_e2e.cpp).
angle: pair

e2e: all
	@echo "==> Running PairProcessor csim E2E"
	@$(VITIS_ENV) export PAIR_SIM_DIR="$(PAIR_SIM)"; \
	  cd "$(PAIR_BUILD)" && ./sim.sh
