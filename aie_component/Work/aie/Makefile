SHELL=/bin/bash 
.PHONY: all 10_0 12_0 14_0 15_0 15_1 16_0 17_1 18_0 18_1 20_0 21_0 22_0 22_1 22_2 24_0 25_0 25_1 25_2 26_0 28_0 clean

ifeq ($(XILINX_VITIS_AIETOOLS),)
XILINX_VITIS_AIETOOLS := ${XILINX_VITIS}/aietools
endif

ifeq ($(CARDANO_AIE_ARCH_MODEL_DIR),)
CARDANO_AIE_ARCH_MODEL_DIR := ${XILINX_VITIS_AIETOOLS}/data/aie_ml/lib
endif

ts := $(shell date "+%Y-%m-%d-%H-%M-%S")

XCHESSMK := xchessmk -aiearch aie-ml
XCHESSCC := xchesscc -aiearch aie-ml
CHESSLLVMLink := ${XILINX_VITIS_AIETOOLS}/tps/${RDI_PLATFORM}/target_aie_ml/bin/LNa64bin/chess-llvm-link
INCLUDE_PATH := -I /home/utsav/major_project/repos/THUPPA/aie_component/. -I ${XILINX_VITIS_AIETOOLS}/include -I /home/utsav/major_project/repos/THUPPA/aie_component/../.. -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime_cxx/libcxx-lite/include -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime_cxx/libs/libcxx-16/include-lite -I ${CARDANO_AIE_ARCH_MODEL_DIR}/runtime/include

.EXPORT_ALL_VARIABLES:
export XILINX_CARDANO_XLOPT_OPTIONS=-xlopt=1 -mapped-json=graph_mapped.json -max-required-vector-alignment=32

all: 10_0 12_0 14_0 15_0 15_1 16_0 17_1 18_0 18_1 20_0 21_0 22_0 22_1 22_2 24_0 25_0 25_1 25_2 26_0 28_0 

10_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/10_0/src/10_0.cc -o ir/10_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/10_0_orig.ll -o ir/10_0.ll 2> 10_0/xlopt.log
10_0_llopt: 10_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/10_0.ll -o ir/10_0.ll 2>/dev/null

16_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/16_0/src/16_0.cc -o ir/16_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/16_0_orig.ll -o ir/16_0.ll 2> 16_0/xlopt.log
16_0_llopt: 16_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/16_0.ll -o ir/16_0.ll 2>/dev/null

17_1_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/17_1/src/17_1.cc -o ir/17_1_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/17_1_orig.ll -o ir/17_1.ll 2> 17_1/xlopt.log
17_1_llopt: 17_1_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/17_1.ll -o ir/17_1.ll 2>/dev/null

18_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/18_0/src/18_0.cc -o ir/18_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/18_0_orig.ll -o ir/18_0.ll 2> 18_0/xlopt.log
18_0_llopt: 18_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/18_0.ll -o ir/18_0.ll 2>/dev/null

18_1_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/18_1/src/18_1.cc -o ir/18_1_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/18_1_orig.ll -o ir/18_1.ll 2> 18_1/xlopt.log
18_1_llopt: 18_1_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/18_1.ll -o ir/18_1.ll 2>/dev/null

21_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/21_0/src/21_0.cc -o ir/21_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/21_0_orig.ll -o ir/21_0.ll 2> 21_0/xlopt.log
21_0_llopt: 21_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/21_0.ll -o ir/21_0.ll 2>/dev/null

22_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/22_0/src/22_0.cc -o ir/22_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/22_0_orig.ll -o ir/22_0.ll 2> 22_0/xlopt.log
22_0_llopt: 22_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/22_0.ll -o ir/22_0.ll 2>/dev/null

22_1_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/22_1/src/22_1.cc -o ir/22_1_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/22_1_orig.ll -o ir/22_1.ll 2> 22_1/xlopt.log
22_1_llopt: 22_1_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/22_1.ll -o ir/22_1.ll 2>/dev/null

22_2_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/22_2/src/22_2.cc -o ir/22_2_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/22_2_orig.ll -o ir/22_2.ll 2> 22_2/xlopt.log
22_2_llopt: 22_2_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/22_2.ll -o ir/22_2.ll 2>/dev/null

24_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/24_0/src/24_0.cc -o ir/24_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/24_0_orig.ll -o ir/24_0.ll 2> 24_0/xlopt.log
24_0_llopt: 24_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/24_0.ll -o ir/24_0.ll 2>/dev/null

25_0_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/25_0/src/25_0.cc -o ir/25_0_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/25_0_orig.ll -o ir/25_0.ll 2> 25_0/xlopt.log
25_0_llopt: 25_0_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/25_0.ll -o ir/25_0.ll 2>/dev/null

10_0: 10_0_xlopt 10_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 10_0/scripts/10_0.prx) 2>&1 |& tee -a 10_0/10_0.log 10_0/timestamped_log/10_0-${ts}.log
	(readelf --debug-dump=decodedline 10_0/Release/10_0 >> 10_0/Release/10_0.txt)
16_0: 16_0_xlopt 16_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 16_0/scripts/16_0.prx) 2>&1 |& tee -a 16_0/16_0.log 16_0/timestamped_log/16_0-${ts}.log
	(readelf --debug-dump=decodedline 16_0/Release/16_0 >> 16_0/Release/16_0.txt)
17_1: 17_1_xlopt 17_1_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 17_1/scripts/17_1.prx) 2>&1 |& tee -a 17_1/17_1.log 17_1/timestamped_log/17_1-${ts}.log
	(readelf --debug-dump=decodedline 17_1/Release/17_1 >> 17_1/Release/17_1.txt)
18_0: 18_0_xlopt 18_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_0/scripts/18_0.prx) 2>&1 |& tee -a 18_0/18_0.log 18_0/timestamped_log/18_0-${ts}.log
	(readelf --debug-dump=decodedline 18_0/Release/18_0 >> 18_0/Release/18_0.txt)
18_1: 18_1_xlopt 18_1_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_1/scripts/18_1.prx) 2>&1 |& tee -a 18_1/18_1.log 18_1/timestamped_log/18_1-${ts}.log
	(readelf --debug-dump=decodedline 18_1/Release/18_1 >> 18_1/Release/18_1.txt)
21_0: 21_0_xlopt 21_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 21_0/scripts/21_0.prx) 2>&1 |& tee -a 21_0/21_0.log 21_0/timestamped_log/21_0-${ts}.log
	(readelf --debug-dump=decodedline 21_0/Release/21_0 >> 21_0/Release/21_0.txt)
22_0: 22_0_xlopt 22_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 22_0/scripts/22_0.prx) 2>&1 |& tee -a 22_0/22_0.log 22_0/timestamped_log/22_0-${ts}.log
	(readelf --debug-dump=decodedline 22_0/Release/22_0 >> 22_0/Release/22_0.txt)
22_1: 22_1_xlopt 22_1_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 22_1/scripts/22_1.prx) 2>&1 |& tee -a 22_1/22_1.log 22_1/timestamped_log/22_1-${ts}.log
	(readelf --debug-dump=decodedline 22_1/Release/22_1 >> 22_1/Release/22_1.txt)
22_2: 22_2_xlopt 22_2_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 22_2/scripts/22_2.prx) 2>&1 |& tee -a 22_2/22_2.log 22_2/timestamped_log/22_2-${ts}.log
	(readelf --debug-dump=decodedline 22_2/Release/22_2 >> 22_2/Release/22_2.txt)
24_0: 24_0_xlopt 24_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 24_0/scripts/24_0.prx) 2>&1 |& tee -a 24_0/24_0.log 24_0/timestamped_log/24_0-${ts}.log
	(readelf --debug-dump=decodedline 24_0/Release/24_0 >> 24_0/Release/24_0.txt)
25_0: 25_0_xlopt 25_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 25_0/scripts/25_0.prx) 2>&1 |& tee -a 25_0/25_0.log 25_0/timestamped_log/25_0-${ts}.log
	(readelf --debug-dump=decodedline 25_0/Release/25_0 >> 25_0/Release/25_0.txt)

12_0: 10_0
	mkdir -p 12_0/Release
	cp 10_0/Release/10_0.o 12_0/Release/12_0.o 
	set -o pipefail; (rm -f "12_0/Release/12_0.##") 2>&1 |& tee -a 12_0/12_0.log 12_0/timestamped_log/12_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 12_0/scripts/12_0.prx) 2>&1 |& tee -a 12_0/12_0.log 12_0/timestamped_log/12_0-${ts}.log

14_0: 10_0
	mkdir -p 14_0/Release
	cp 10_0/Release/10_0.o 14_0/Release/14_0.o 
	set -o pipefail; (rm -f "14_0/Release/14_0.##") 2>&1 |& tee -a 14_0/14_0.log 14_0/timestamped_log/14_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 14_0/scripts/14_0.prx) 2>&1 |& tee -a 14_0/14_0.log 14_0/timestamped_log/14_0-${ts}.log

15_0: 10_0
	mkdir -p 15_0/Release
	cp 10_0/Release/10_0.o 15_0/Release/15_0.o 
	set -o pipefail; (rm -f "15_0/Release/15_0.##") 2>&1 |& tee -a 15_0/15_0.log 15_0/timestamped_log/15_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 15_0/scripts/15_0.prx) 2>&1 |& tee -a 15_0/15_0.log 15_0/timestamped_log/15_0-${ts}.log

15_1: 10_0
	mkdir -p 15_1/Release
	cp 10_0/Release/10_0.o 15_1/Release/15_1.o 
	set -o pipefail; (rm -f "15_1/Release/15_1.##") 2>&1 |& tee -a 15_1/15_1.log 15_1/timestamped_log/15_1-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 15_1/scripts/15_1.prx) 2>&1 |& tee -a 15_1/15_1.log 15_1/timestamped_log/15_1-${ts}.log

20_0: 10_0
	mkdir -p 20_0/Release
	cp 10_0/Release/10_0.o 20_0/Release/20_0.o 
	set -o pipefail; (rm -f "20_0/Release/20_0.##") 2>&1 |& tee -a 20_0/20_0.log 20_0/timestamped_log/20_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 20_0/scripts/20_0.prx) 2>&1 |& tee -a 20_0/20_0.log 20_0/timestamped_log/20_0-${ts}.log

26_0: 10_0
	mkdir -p 26_0/Release
	cp 10_0/Release/10_0.o 26_0/Release/26_0.o 
	set -o pipefail; (rm -f "26_0/Release/26_0.##") 2>&1 |& tee -a 26_0/26_0.log 26_0/timestamped_log/26_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 26_0/scripts/26_0.prx) 2>&1 |& tee -a 26_0/26_0.log 26_0/timestamped_log/26_0-${ts}.log

28_0: 10_0
	mkdir -p 28_0/Release
	cp 10_0/Release/10_0.o 28_0/Release/28_0.o 
	set -o pipefail; (rm -f "28_0/Release/28_0.##") 2>&1 |& tee -a 28_0/28_0.log 28_0/timestamped_log/28_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 28_0/scripts/28_0.prx) 2>&1 |& tee -a 28_0/28_0.log 28_0/timestamped_log/28_0-${ts}.log

25_1: 22_1
	mkdir -p 25_1/Release
	cp 22_1/Release/22_1.o 25_1/Release/25_1.o 
	set -o pipefail; (rm -f "25_1/Release/25_1.##") 2>&1 |& tee -a 25_1/25_1.log 25_1/timestamped_log/25_1-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 25_1/scripts/25_1.prx) 2>&1 |& tee -a 25_1/25_1.log 25_1/timestamped_log/25_1-${ts}.log

25_2: 22_2
	mkdir -p 25_2/Release
	cp 22_2/Release/22_2.o 25_2/Release/25_2.o 
	set -o pipefail; (rm -f "25_2/Release/25_2.##") 2>&1 |& tee -a 25_2/25_2.log 25_2/timestamped_log/25_2-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 25_2/scripts/25_2.prx) 2>&1 |& tee -a 25_2/25_2.log 25_2/timestamped_log/25_2-${ts}.log

clean:
	(rm -rf 10_0/Release)
	(rm -rf 12_0/Release)
	(rm -rf 14_0/Release)
	(rm -rf 15_0/Release)
	(rm -rf 15_1/Release)
	(rm -rf 16_0/Release)
	(rm -rf 17_1/Release)
	(rm -rf 18_0/Release)
	(rm -rf 18_1/Release)
	(rm -rf 20_0/Release)
	(rm -rf 21_0/Release)
	(rm -rf 22_0/Release)
	(rm -rf 22_1/Release)
	(rm -rf 22_2/Release)
	(rm -rf 24_0/Release)
	(rm -rf 25_0/Release)
	(rm -rf 25_1/Release)
	(rm -rf 25_2/Release)
	(rm -rf 26_0/Release)
	(rm -rf 28_0/Release)
