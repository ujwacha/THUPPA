# =============================================================================
# THUPPA integration_platform VSS co-simulation
#
#   make cosim   - smoke test (AXI-Lite registers/pointers, no kernel start)
#   make full    - load data/mem_input.hex and run one full frame (+FULL)
#   make crts    - force rebuild of the AIE C_RTS shared object for XSIM
#   make clean   - remove the Vivado simulation project and build products
#
# The pre-built VSS archive is imported once into build/vivado/ and reused on
# later runs. Run "make clean" to force a fresh import.
# =============================================================================

SHELL := /bin/bash
.DEFAULT_GOAL := cosim

# -----------------------------------------------------------------------------
# Distrobox handling
# -----------------------------------------------------------------------------
# Vitis/Vivado live in the 'myubuntu' distrobox. If make is invoked from the
# host, re-enter the distrobox automatically (same pattern as run_e2e.sh).
DISTROBOX_CONTAINER ?= myubuntu
ifeq ($(strip $(CONTAINER_ID)$(DISTROBOX_ENTER_PATH)),)
INSIDE_DISTROBOX := 0
else
INSIDE_DISTROBOX := 1
endif

# -----------------------------------------------------------------------------
# User-configurable settings (override on the make command line)
# -----------------------------------------------------------------------------
VITIS_SETTINGS ?= /home/light/FPGA/2026.1/Vitis/settings64.sh

# AIE work directory containing ps/c_rts/systemC/Makefile.xsim
AIE_WORK_DIR ?= $(abspath $(CURDIR)/../../aie_component/build/hw/Work)

# Optional AIE simulator options file
AIESIM_OPTIONS ?= $(abspath $(CURDIR)/src/aiesim.txt)

# Input frame for full mode: 786432 32-bit hex words, one per line
INPUT_HEX ?= $(abspath $(CURDIR)/data/mem_input.hex)

# Output directory for pair_out.hex, angle_out.hex and timings.txt
OUT_DIR ?= $(abspath $(CURDIR)/out)

# NoC NSU register side file required by noc_nsu_sim at time 0
NOCATTRS_FILE ?= $(abspath $(CURDIR)/data/nocattrs.dat)

# Full-mode timeout in 300 MHz cycles
MAX_CYCLES ?= 20000000

# Pre-built VSS archive and target part
VSS_FILE ?= $(abspath $(CURDIR)/../build/hw/hw_link/integration_platform_vss/integration_platform.vss)
PART     ?= xcve2802-vsvh1760-2MP-e-S

# -----------------------------------------------------------------------------
# Derived paths
# -----------------------------------------------------------------------------
BUILD_DIR := $(abspath $(CURDIR)/build)
COSIM_TCL := $(abspath $(CURDIR)/src/cosim_proj.tcl)

# -----------------------------------------------------------------------------
# Environment passed to Vivado and to the AIE model inside XSIM
# -----------------------------------------------------------------------------
export AIE_WORK_DIR
export AIESIM_OPTIONS
export COSIM_VSS_FILE   = $(VSS_FILE)
export COSIM_PART       = $(PART)
export COSIM_INPUT_HEX  = $(INPUT_HEX)
export COSIM_OUT_DIR    = $(OUT_DIR)
export COSIM_MAX_CYCLES = $(MAX_CYCLES)
export COSIM_NOCATTRS_FILE = $(NOCATTRS_FILE)

# Full-mode target gets +FULL; smoke mode does not.
cosim: export COSIM_FULL = 0
full:  export COSIM_FULL = 1

.PHONY: help crts cosim full clean distclean check-vss check-aie check-input

help:
	@echo "THUPPA integration_platform VSS co-simulation"
	@echo ""
	@echo "Targets:"
	@echo "  cosim      Rebuild AIE C_RTS, then run smoke co-simulation"
	@echo "  full       Rebuild AIE C_RTS, then run one full frame (+FULL)"
	@echo "  crts       Force rebuild of AIE C_RTS for XSIM"
	@echo "  clean      Remove build/ (Vivado project, wrapper, sims) and temp files"
	@echo "  distclean  clean + remove OUT_DIR"
	@echo ""
	@echo "Settings (current values):"
	@echo "  VITIS_SETTINGS = $(VITIS_SETTINGS)"
	@echo "  AIE_WORK_DIR   = $(AIE_WORK_DIR)"
	@echo "  AIESIM_OPTIONS = $(AIESIM_OPTIONS)"
	@echo "  VSS_FILE       = $(VSS_FILE)"
	@echo "  PART           = $(PART)"
	@echo "  INPUT_HEX      = $(INPUT_HEX)"
	@echo "  NOCATTRS_FILE  = $(NOCATTRS_FILE)"
	@echo "  OUT_DIR        = $(OUT_DIR)"
	@echo "  MAX_CYCLES     = $(MAX_CYCLES)"
	@echo "  DISTROBOX      = $(DISTROBOX_CONTAINER) (inside=$(INSIDE_DISTROBOX))"

check-vss:
	@test -f "$(VSS_FILE)" || { \
	  echo "ERROR: VSS archive not found: $(VSS_FILE)"; \
	  echo "       Build the VSS first or pass VSS_FILE=/path/to/integration_platform.vss"; \
	  exit 1; }

check-aie:
	@test -f "$(AIE_WORK_DIR)/ps/c_rts/systemC/Makefile.xsim" || { \
	  echo "ERROR: AIE C_RTS Makefile not found under $(AIE_WORK_DIR)"; \
	  echo "       Build the AIE graph first or pass AIE_WORK_DIR=/path/to/Work"; \
	  exit 1; }
	@test -f "$(VITIS_SETTINGS)" || { \
	  echo "ERROR: Vitis settings not found: $(VITIS_SETTINGS)"; \
	  exit 1; }

check-input:
	@test -f "$(INPUT_HEX)" || { \
	  echo "ERROR: input hex not found: $(INPUT_HEX)"; \
	  echo "       Put the 786432-word frame at $(CURDIR)/data/mem_input.hex"; \
	  echo "       or pass INPUT_HEX=/path/to/mem_input.hex"; \
	  exit 1; }

ifeq ($(INSIDE_DISTROBOX),0)
# Host side: re-exec the requested target inside the distrobox, preserving
# command-line overrides and resolved settings.
.PHONY: crts cosim full
crts cosim full:
	@command -v distrobox >/dev/null 2>&1 || { \
	  echo "ERROR: outside distrobox '$(DISTROBOX_CONTAINER)' and 'distrobox' not found." >&2; \
	  echo "       Enter it manually: distrobox enter $(DISTROBOX_CONTAINER)" >&2; \
	  exit 1; }
	@echo "INFO: outside distrobox; entering '$(DISTROBOX_CONTAINER)'"
	@exec distrobox enter "$(DISTROBOX_CONTAINER)" -- \
	  bash -lc 'cd "$$1" || exit 1; shift; \
	    if ! command -v make >/dev/null 2>&1 && [ -x "$$HOME/FPGA/2026.1/tps/lnx64/make-4.2.1/bin/make" ]; then \
	      export PATH="$$HOME/FPGA/2026.1/tps/lnx64/make-4.2.1/bin:$$PATH"; \
	    fi; \
	    exec make -C "$$PWD" "$$@"' _ "$(CURDIR)" \
	  "VITIS_SETTINGS=$(VITIS_SETTINGS)" \
	  "AIE_WORK_DIR=$(AIE_WORK_DIR)" \
	  "AIESIM_OPTIONS=$(AIESIM_OPTIONS)" \
	  "INPUT_HEX=$(INPUT_HEX)" \
	  "NOCATTRS_FILE=$(NOCATTRS_FILE)" \
	  "OUT_DIR=$(OUT_DIR)" \
	  "MAX_CYCLES=$(MAX_CYCLES)" \
	  "VSS_FILE=$(VSS_FILE)" \
	  "PART=$(PART)" \
	  "DISTROBOX_CONTAINER=$(DISTROBOX_CONTAINER)" \
	  $(MAKEOVERRIDES) "$@"
else
crts: check-aie
	@echo "INFO: Building AIE C_RTS for XSIM"
	source "$(VITIS_SETTINGS)" && \
	  cd "$(AIE_WORK_DIR)/ps/c_rts/systemC" && \
	  make -f Makefile.xsim

cosim: crts check-vss
	@mkdir -p "$(OUT_DIR)" "$(BUILD_DIR)"
	@echo "INFO: Running smoke co-simulation (no kernel start)"
	source "$(VITIS_SETTINGS)" && \
	  vivado -mode batch \
	    -log "$(BUILD_DIR)/vivado.log" \
	    -journal "$(BUILD_DIR)/vivado.jou" \
	    -source "$(COSIM_TCL)"

full: crts check-vss check-input
	@mkdir -p "$(OUT_DIR)" "$(BUILD_DIR)"
	@echo "INFO: Running full-frame co-simulation (+FULL)"
	source "$(VITIS_SETTINGS)" && \
	  vivado -mode batch \
	    -log "$(BUILD_DIR)/vivado.log" \
	    -journal "$(BUILD_DIR)/vivado.jou" \
	    -source "$(COSIM_TCL)"
	@echo "INFO: Results written to $(OUT_DIR)"
endif

clean:
	rm -rf "$(BUILD_DIR)" "$(CURDIR)/.Xil" "$(CURDIR)/.crash"* \
	  "$(CURDIR)/vivado.log" "$(CURDIR)/vivado.jou" "$(CURDIR)/vivado_pid"*.str

distclean: clean
	rm -rf "$(OUT_DIR)"
