# =============================================================================
# HexHandlers - text <-> hex bridges for the PairProcessor co-simulation flow
#
#   make            build bin/text_to_hex and bin/hex_to_points
#   make mem-hex    convert functional-sim range_input.csv -> cosim mem_input.hex
#   make points     post-process cosim pair_out.hex + angle_out.hex -> CSVs
#   make points-sim same, writing into PairProcessorComponent/sim/out for
#                   plot_output.m (overwrites functional-sim CSVs)
#   make clean      remove bin/ and HexHandlers/out/
#
# Paths can be overridden on the command line, e.g. OUT_DIR=/tmp/points.
# =============================================================================

SHELL := /bin/bash
CXX ?= g++
CXXFLAGS ?= -O2 -std=c++17 -Wall -Wextra -Wpedantic
LDFLAGS ?=

HEX_DIR := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
ROOT_DIR := $(abspath $(HEX_DIR)/..)
BIN_DIR := $(HEX_DIR)/bin
TEXT_TO_HEX := $(BIN_DIR)/text_to_hex
HEX_TO_POINTS := $(BIN_DIR)/hex_to_points

# Project input/output locations
SIM_DATA_DIR ?= $(ROOT_DIR)/PairProcessorComponent/sim/data
SIM_OUT_DIR ?= $(ROOT_DIR)/PairProcessorComponent/sim/out
COSIM_DIR ?= $(ROOT_DIR)/integration_project/cosim
COSIM_DATA_DIR ?= $(COSIM_DIR)/data
COSIM_OUT_DIR ?= $(COSIM_DIR)/out
OUT_DIR ?= $(HEX_DIR)/out

.PHONY: all tools mem-hex points points-sim clean help

all: tools

tools: $(TEXT_TO_HEX) $(HEX_TO_POINTS)

$(BIN_DIR):
	mkdir -p $@

$(TEXT_TO_HEX): $(HEX_DIR)/text_to_hex.cpp | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) $(LDFLAGS) -o $@ $<

$(HEX_TO_POINTS): $(HEX_DIR)/hex_to_points.cpp | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) $(LDFLAGS) -o $@ $<

mem-hex: $(TEXT_TO_HEX)
	$(TEXT_TO_HEX) \
	  --input "$(SIM_DATA_DIR)/range_input.csv" \
	  --output "$(COSIM_DATA_DIR)/mem_input.hex"

points: $(HEX_TO_POINTS)
	$(HEX_TO_POINTS) \
	  --pair "$(COSIM_OUT_DIR)/pair_out.hex" \
	  --angle "$(COSIM_OUT_DIR)/angle_out.hex" \
	  --params "$(SIM_DATA_DIR)/sim_params.csv" \
	  --out-dir "$(OUT_DIR)"

points-sim: $(HEX_TO_POINTS)
	$(HEX_TO_POINTS) \
	  --pair "$(COSIM_OUT_DIR)/pair_out.hex" \
	  --angle "$(COSIM_OUT_DIR)/angle_out.hex" \
	  --params "$(SIM_DATA_DIR)/sim_params.csv" \
	  --out-dir "$(SIM_OUT_DIR)"

clean:
	rm -rf "$(BIN_DIR)" "$(HEX_DIR)/out"

help:
	@echo "HexHandlers"
	@echo ""
	@echo "Targets:"
	@echo "  all / tools   Build bin/text_to_hex and bin/hex_to_points"
	@echo "  mem-hex       Convert $(SIM_DATA_DIR)/range_input.csv"
	@echo "                -> $(COSIM_DATA_DIR)/mem_input.hex"
	@echo "  points        Post-process $(COSIM_OUT_DIR)/{pair_out,angle_out}.hex"
	@echo "                -> $(OUT_DIR)/{e2e_candidates,e2e_output}.csv"
	@echo "  points-sim    Same, writing into $(SIM_OUT_DIR) for plot_output.m"
	@echo "  clean         Remove bin/ and HexHandlers/out/"
	@echo ""
	@echo "Paths can be overridden, e.g.: make points OUT_DIR=/tmp/points"
