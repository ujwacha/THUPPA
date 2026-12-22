.PHONY: all  i22_wrap_fft_ifft_dit_1ch.rule i23_wrap_fft_ifft_dit_1ch.rule i24_wrap_fft_ifft_dit_1ch.rule i25_wrap_fft_ifft_dit_1ch.rule i34_wrap_fft_ifft_dit_1ch.rule clean

ifeq ($(XILINX_VITIS_AIETOOLS),)
XILINX_VITIS_AIETOOLS:=${XILINX_VITIS}/aietools
endif
ifeq ($(CARDANO_AIE_ARCH_MODEL_DIR),)
CARDANO_AIE_ARCH_MODEL_DIR := ${XILINX_VITIS_AIETOOLS}/data/aie_ml/lib
endif
XCHESSCC := xchesscc -aiearch aie-ml

INCLUDE_PATH := -I ../../.. -I ${XILINX_VITIS_AIETOOLS}/include -I /home/utsav/major_project/repos/THUPPA/aie_component/../.. -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime_cxx/libcxx-lite/include -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime_cxx/libs/libcxx-16/include-lite -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime/include

all:  i22_wrap_fft_ifft_dit_1ch.rule i23_wrap_fft_ifft_dit_1ch.rule i24_wrap_fft_ifft_dit_1ch.rule i25_wrap_fft_ifft_dit_1ch.rule i34_wrap_fft_ifft_dit_1ch.rule

i22_wrap_fft_ifft_dit_1ch.rule:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/ir/i22_wrap_fft_ifft_dit_1ch.cpp -o i22_wrap_fft_ifft_dit_1ch.ll

i23_wrap_fft_ifft_dit_1ch.rule:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/ir/i23_wrap_fft_ifft_dit_1ch.cpp -o i23_wrap_fft_ifft_dit_1ch.ll

i24_wrap_fft_ifft_dit_1ch.rule:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/ir/i24_wrap_fft_ifft_dit_1ch.cpp -o i24_wrap_fft_ifft_dit_1ch.ll

i25_wrap_fft_ifft_dit_1ch.rule:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/ir/i25_wrap_fft_ifft_dit_1ch.cpp -o i25_wrap_fft_ifft_dit_1ch.ll

i34_wrap_fft_ifft_dit_1ch.rule:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/ir/i34_wrap_fft_ifft_dit_1ch.cpp -o i34_wrap_fft_ifft_dit_1ch.ll

clean:
	rm -rf  i22_wrap_fft_ifft_dit_1ch.ll i23_wrap_fft_ifft_dit_1ch.ll i24_wrap_fft_ifft_dit_1ch.ll i25_wrap_fft_ifft_dit_1ch.ll i34_wrap_fft_ifft_dit_1ch.ll