SHELL=/bin/bash 
.PHONY: all 18_0 18_1 18_2 18_3 19_0 19_1 19_2 19_3 20_0 20_1 20_2 20_3 clean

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

all: 18_0 18_1 18_2 18_3 19_0 19_1 19_2 19_3 20_0 20_1 20_2 20_3 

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

18_2_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/18_2/src/18_2.cc -o ir/18_2_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/18_2_orig.ll -o ir/18_2.ll 2> 18_2/xlopt.log
18_2_llopt: 18_2_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/18_2.ll -o ir/18_2.ll 2>/dev/null

18_3_xlopt:
	${XCHESSCC} +f +s -p me -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  +Wllvm,-O2,-fno-jump-tables,-fno-discard-value-names,-Xclang,-chess-only-info-critical-passes,-g -D_LIBCPP_LIMITS_H -D_LIBCPP_STDIO_H -D_LIBCPP_STDINT_H -D__AIENGINE__ -D__AIE_ARCH__=20 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1 ${INCLUDE_PATH} /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/18_3/src/18_3.cc -o ir/18_3_orig.ll
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S -load-pass-plugin=/home/utsav/amd/2026.1/Vitis/aietools/lib/lnx64.o/libLLVMXLOpt.so -passes=xlopt ir/18_3_orig.ll -o ir/18_3.ll 2> 18_3/xlopt.log
18_3_llopt: 18_3_xlopt
	/home/utsav/amd/2026.1/Vitis/aietools/lnx64.o/tools/clang/bin/opt -S ir/18_3.ll -o ir/18_3.ll 2>/dev/null

18_0: 18_0_xlopt 18_0_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_0/scripts/18_0.prx) 2>&1 |& tee -a 18_0/18_0.log 18_0/timestamped_log/18_0-${ts}.log
	(readelf --debug-dump=decodedline 18_0/Release/18_0 >> 18_0/Release/18_0.txt)
18_1: 18_1_xlopt 18_1_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_1/scripts/18_1.prx) 2>&1 |& tee -a 18_1/18_1.log 18_1/timestamped_log/18_1-${ts}.log
	(readelf --debug-dump=decodedline 18_1/Release/18_1 >> 18_1/Release/18_1.txt)
18_2: 18_2_xlopt 18_2_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_2/scripts/18_2.prx) 2>&1 |& tee -a 18_2/18_2.log 18_2/timestamped_log/18_2-${ts}.log
	(readelf --debug-dump=decodedline 18_2/Release/18_2 >> 18_2/Release/18_2.txt)
18_3: 18_3_xlopt 18_3_llopt
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +w  +o ../Release 18_3/scripts/18_3.prx) 2>&1 |& tee -a 18_3/18_3.log 18_3/timestamped_log/18_3-${ts}.log
	(readelf --debug-dump=decodedline 18_3/Release/18_3 >> 18_3/Release/18_3.txt)

19_0: 18_0
	mkdir -p 19_0/Release
	cp 18_0/Release/18_0.o 19_0/Release/19_0.o 
	set -o pipefail; (rm -f "19_0/Release/19_0.##") 2>&1 |& tee -a 19_0/19_0.log 19_0/timestamped_log/19_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 19_0/scripts/19_0.prx) 2>&1 |& tee -a 19_0/19_0.log 19_0/timestamped_log/19_0-${ts}.log

20_0: 18_0
	mkdir -p 20_0/Release
	cp 18_0/Release/18_0.o 20_0/Release/20_0.o 
	set -o pipefail; (rm -f "20_0/Release/20_0.##") 2>&1 |& tee -a 20_0/20_0.log 20_0/timestamped_log/20_0-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 20_0/scripts/20_0.prx) 2>&1 |& tee -a 20_0/20_0.log 20_0/timestamped_log/20_0-${ts}.log

19_1: 18_1
	mkdir -p 19_1/Release
	cp 18_1/Release/18_1.o 19_1/Release/19_1.o 
	set -o pipefail; (rm -f "19_1/Release/19_1.##") 2>&1 |& tee -a 19_1/19_1.log 19_1/timestamped_log/19_1-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 19_1/scripts/19_1.prx) 2>&1 |& tee -a 19_1/19_1.log 19_1/timestamped_log/19_1-${ts}.log

20_1: 18_1
	mkdir -p 20_1/Release
	cp 18_1/Release/18_1.o 20_1/Release/20_1.o 
	set -o pipefail; (rm -f "20_1/Release/20_1.##") 2>&1 |& tee -a 20_1/20_1.log 20_1/timestamped_log/20_1-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 20_1/scripts/20_1.prx) 2>&1 |& tee -a 20_1/20_1.log 20_1/timestamped_log/20_1-${ts}.log

19_2: 18_2
	mkdir -p 19_2/Release
	cp 18_2/Release/18_2.o 19_2/Release/19_2.o 
	set -o pipefail; (rm -f "19_2/Release/19_2.##") 2>&1 |& tee -a 19_2/19_2.log 19_2/timestamped_log/19_2-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 19_2/scripts/19_2.prx) 2>&1 |& tee -a 19_2/19_2.log 19_2/timestamped_log/19_2-${ts}.log

20_2: 18_2
	mkdir -p 20_2/Release
	cp 18_2/Release/18_2.o 20_2/Release/20_2.o 
	set -o pipefail; (rm -f "20_2/Release/20_2.##") 2>&1 |& tee -a 20_2/20_2.log 20_2/timestamped_log/20_2-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 20_2/scripts/20_2.prx) 2>&1 |& tee -a 20_2/20_2.log 20_2/timestamped_log/20_2-${ts}.log

19_3: 18_3
	mkdir -p 19_3/Release
	cp 18_3/Release/18_3.o 19_3/Release/19_3.o 
	set -o pipefail; (rm -f "19_3/Release/19_3.##") 2>&1 |& tee -a 19_3/19_3.log 19_3/timestamped_log/19_3-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 19_3/scripts/19_3.prx) 2>&1 |& tee -a 19_3/19_3.log 19_3/timestamped_log/19_3-${ts}.log

20_3: 18_3
	mkdir -p 20_3/Release
	cp 18_3/Release/18_3.o 20_3/Release/20_3.o 
	set -o pipefail; (rm -f "20_3/Release/20_3.##") 2>&1 |& tee -a 20_3/20_3.log 20_3/timestamped_log/20_3-${ts}.log
	set -o pipefail; (${XCHESSMK}  -C Release_LLVM -P ${CARDANO_AIE_ARCH_MODEL_DIR} +P 4 -v  -DDEPLOYMENT_ELF=1 -D__LOCK_FENCE_MODE__=2 -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR -DAIE2_FP32_EMULATION_ACCURACY_FAST -D__AIE_DEVICE_MEM_TILE_ROWS__=2 -D__AIE_DEVICE_SHIM_ROWS__=1  +o ../Release 20_3/scripts/20_3.prx) 2>&1 |& tee -a 20_3/20_3.log 20_3/timestamped_log/20_3-${ts}.log

clean:
	(rm -rf 18_0/Release)
	(rm -rf 18_1/Release)
	(rm -rf 18_2/Release)
	(rm -rf 18_3/Release)
	(rm -rf 19_0/Release)
	(rm -rf 19_1/Release)
	(rm -rf 19_2/Release)
	(rm -rf 19_3/Release)
	(rm -rf 20_0/Release)
	(rm -rf 20_1/Release)
	(rm -rf 20_2/Release)
	(rm -rf 20_3/Release)
