SHELL := /bin/bash
#
# Set debug=yes for compiling code with -O0
#
ifeq ($(debug),)
 debug := no
endif
ifeq ($(filter $(debug),yes no),)
 $(error Invalid value '$(debug)' in 'debug=$(debug)', use 'yes' or 'no')
endif
$(info debug=$(debug))
#
# Set debug_lib_x86sim=yes for linking against lnx64.g/libx86sim.so
#
ifeq ($(debug_lib_x86sim),)
 debug_lib_x86sim := no
endif
ifeq ($(filter $(debug_lib_x86sim),yes no),)
 $(error Invalid value '$(debug_lib_x86sim)' in 'debug_lib_x86sim=$(debug_lib_x86sim)', use 'yes' or 'no')
endif
$(info debug_lib_x86sim=$(debug_lib_x86sim))
#
# Set address_sanitizer=yes to detect out of bound memory access in kernel code
# Set ASAN_SYMBOLIZER_PATH=${XILINX_VITIS_AIETOOLS}/lnx64.o/tools/clang/bin/llvm-symbolizer
# to get a better stack trace.
#
ifeq ($(address_sanitizer),)
 address_sanitizer := no
endif
ifeq ($(filter $(address_sanitizer),yes no),)
 $(error Invalid value '$(address_sanitizer)' in 'address_sanitizer=$(address_sanitizer)', use 'yes' or 'no')
endif
$(info address_sanitizer=$(address_sanitizer))
#
# Set verbose=1 to print extra output in x86simopt passes to stderr.
#
ifeq ($(verbose),)
  verbose := 0
endif

KERNEL_FIXUP_OPTS := --thread-local-globals=1
KERNEL_FIXUP_OPTS += --align-globals=1
KERNEL_FIXUP_OPTS += --internalize-global-vars=1
KERNEL_FIXUP_OPTS += --internalize-funcs=1
KERNEL_FIXUP_OPTS += --truncate-vector-load-store-addresses=1 --max-required-vector-alignment=32

GRAPH_FIXUP_OPTS  := --thread-local-globals=0
GRAPH_FIXUP_OPTS  += --internalize-global-vars=0
GRAPH_FIXUP_OPTS  += --internalize-funcs=0
GRAPH_FIXUP_OPTS  += --align-globals=0 --max-required-vector-alignment=32
GRAPH_FIXUP_OPTS  += --define-undefined-luts=1 --define-kernel-stubs=1

#
# set clang_static_analyzer=yes to enable kernel analysis using clang analyzer
#
ifeq ($(clang_static_analyzer),)
 clang_static_analyzer := no
endif
ifeq ($(filter $(clang_static_analyzer),yes no),)
 $(error Invalid value '$(clang_static_analyzer)' in 'clang_static_analyzer=$(clang_static_analyzer)', use 'yes' or 'no')
endif
$(info clang_static_analyzer=$(clang_static_analyzer))

ifeq ($(clang_static_analyzer),yes)
 KERNEL_ANALYSIS := kernelAnalysis
endif

#
# use clang_static_analyzer_args to pass custom arguments to clang static analyzer
#
ANALYZER_FLAGS = --analyze -Xanalyzer -analyzer-output=html -o kernel_analysis_html_reports/$< \
-Xclang -analyzer-disable-checker=deadcode.DeadStores 
ifneq ($(clang_static_analyzer_args),)
    ANALYZER_FLAGS += $(clang_static_analyzer_args) 
    $(info clang_static_analyzer_args=$(clang_static_analyzer_args))
endif

#
ifeq ($(XILINX_VITIS_AIETOOLS),)
XILINX_VITIS_AIETOOLS:=${XILINX_VITIS}/aietools
endif
#

LLVM_OPT    := $(XILINX_VITIS_AIETOOLS)/lnx64.o/tools/clang/bin/opt
X86SIMOPT   := $(XILINX_VITIS_AIETOOLS)/lib/lnx64.o/libLLVMX86SimOpt.so
CLANG       := $(XILINX_VITIS_AIETOOLS)/lnx64.o/tools/clang/bin/clang
AIE_CLANGPP := $(XILINX_VITIS_AIETOOLS)/lnx64.o/tools/clang/bin/clang++
GPP         := $(XILINX_VITIS_AIETOOLS)/tps/lnx64/gcc/bin/g++
LD          := $(XILINX_VITIS_AIETOOLS)/tps/lnx64/gcc/bin/ld
GCC_PATH    := $(XILINX_VITIS_AIETOOLS)/tps/lnx64/gcc/bin

ifeq ($(XILINX_VITIS_AIETOOLS),)
XILINX_VITIS_AIETOOLS:=${XILINX_VITIS}/aietools
endif

ifeq ($(address_sanitizer),yes)
 ASAN_CFLAGS := -fsanitize=address
 ASAN_LFLAGS := -L${XILINX_VITIS_AIETOOLS}/lnx64.o/tools/clang/lib/clang/20/lib/linux/ -lclang_rt.asan-x86_64
 ASAN_SUPPORT_FLAGS := -ldl 
endif

CFLAGS := -D__X86SIM__ -D__PTHREAD_API__
CFLAGS += -fvisibility=hidden
ifeq ($(debug),yes)
  CFLAGS +=  -O0
endif
CFLAGS += -D__AIE_ARCH__=20 
CFLAGS += -D__LOCK_FENCE_MODE__=2
CFLAGS += -DAIE_OPTION_SCALAR_FLOAT_ON_VECTOR
CFLAGS += -DAIE2_FP32_EMULATION_ACCURACY_FAST
CFLAGS += -D__AIE_DEVICE_MEM_TILE_ROWS__=2
CFLAGS += -D__AIE_DEVICE_SHIM_ROWS__=1

CFLAGS += -I ../..
CFLAGS += -I ${XILINX_VITIS_AIETOOLS}/include
CFLAGS += -I ${XILINX_VITIS_AIETOOLS}/data/osci_systemc/include
CFLAGS += -I ${XILINX_VITIS_AIETOOLS}/tps/boost_1_72_0
CFLAGS += -I /home/utsav/major_project/repos/THUPPA/aie_component/../..
CFLAGS += -I /home/utsav/major_project/repos/THUPPA/aie_component/../../src
CFLAGS += -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie
CFLAGS += -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie
CFLAGS += -I /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie

CFLAGS += -I ${XILINX_VITIS_AIETOOLS}/data/aie_ml/lib/runtime_cxx/libcxx-lite/include
GPP_CFLAGS := $(CFLAGS) -std=c++17
AIE_CFLAGS := -I ${XILINX_VITIS_AIETOOLS}/data/aie_ml/lib/runtime_cxx/libs/libcxx-16/include
AIE_CFLAGS += -I ${XILINX_VITIS_AIETOOLS}/data/aie_ml/lib
AIE_CFLAGS += -I /home/utsav/amd/2026.1/Vitis/aietools/data/x86_chess_headers/aie_ml/chessdir
AIE_CFLAGS += -I /home/utsav/amd/2026.1/Vitis/aietools/tps/lnx64/gcc/include 
AIE_CFLAGS += -include /home/utsav/amd/2026.1/Vitis/aietools/include/adf/x86sim/aieNative.h
AIE_CFLAGS += $(CFLAGS) -fconstexpr-steps=2000000 -Wno-vla-cxx-extension -D_X86SIM_LIBCPP_16 -D__AIENGINE__ -D__AIE_ARCH__=20
AIE_CFLAGS += -g -std=c++2a -stdlib=libc++ -gdwarf-4
AIE_CFLAGS += -Wno-error=missing-template-arg-list-after-template-kw -Wno-missing-template-arg-list-after-template-kw

CLANG_CFLAGS := $(CFLAGS)

CLANG_CFLAGS += -I/home/utsav/amd/2026.1/Vitis/aietools/include -I/home/utsav/amd/2026.1/Vitis/aietools/tps/lnx64/gcc/include/c++/8.3.0 -I/home/utsav/amd/2026.1/Vitis/aietools/tps/lnx64/gcc/include/c++/8.3.0/x86_64-pc-linux-gnu -I/home/utsav/amd/2026.1/Vitis/aietools/tps/lnx64/gcc/include 
CLANG_CFLAGS += -Wno-error=reserved-user-defined-literal -Wno-inconsistent-missing-override -Wno-switch
CLANG_CFLAGS += -std=c++17
SDF_EXTRA_CFLAGS := 

ifeq ($(debug_lib_x86sim),yes)
EXT_LIB_X86SIM := g
else
EXT_LIB_X86SIM := o
endif
LFLAGS := -lx86simStreamApiAIE20 -lx86sim -L${XILINX_VITIS_AIETOOLS}/lib/lnx64.$(EXT_LIB_X86SIM) -Wl,-R${XILINX_VITIS_AIETOOLS}/lib/lnx64.$(EXT_LIB_X86SIM)
LFLAGS += -Wl,-R${XILINX_VITIS_AIETOOLS}/tps/lnx64/gcc/lib64
LFLAGS += -L /home/utsav/amd/2026.1/Vitis/aietools/data/aie_ml/lib
DEPFLAGS = -MT $@ -MMD -MP -MF $(<F).Td
POSTCOMPILE = @mv -f $(<F).Td $(<F).d && touch $@

all:	${KERNEL_ANALYSIS} sim.out libsim.so libxmcsim.so 
vmc:	libxmcsim.so wrap_graph.cpp.d


wrap_graph.cpp.d:	 wrap_graph.cpp
	$(CLANG) -S -emit-llvm -fPIC -E -MT -M -MM -MP -MF $(<F).d $(CLANG_CFLAGS) $(SDF_EXTRA_CFLAGS) wrap_graph.cpp

wrap_graph.cpp.ll:	 wrap_graph.cpp wrap_graph.cpp.d
	$(CLANG) -S -emit-llvm -fPIC -c -o wrap_graph.cpp.ll $(CLANG_CFLAGS) $(SDF_EXTRA_CFLAGS) $(DEPFLAGS) $(ASAN_CFLAGS) wrap_graph.cpp
	$(POSTCOMPILE)

wrap_graph.cpp.opt.ll:	 wrap_graph.cpp.ll
	set -o pipefail; \
export XILINX_VITIS_AIETOOLS_X86SIM_OPT_OPTIONS="$(GRAPH_FIXUP_OPTS)"; $(LLVM_OPT) -S -load-pass-plugin=$(X86SIMOPT) -passes=x86simopt --x86simopt-log wrap_graph.cpp.opt.ll.log --verbose=$(verbose) $< -o $@ 2> >(tee -a wrap_graph.cpp.opt.ll.log >&2)

wrap_graph.cpp.o:	 wrap_graph.cpp.opt.ll 
	$(CLANG) -O1 -fpic -fvisibility=hidden -c -o $@  $<

PthreadSim.cpp.o: PthreadSim.cpp PthreadSim.cpp.d
	$(CLANG) -fPIC -c -o PthreadSim.cpp.o $(DEPFLAGS) $(CLANG_CFLAGS) PthreadSim.cpp
	$(POSTCOMPILE)

PthreadSimBasic.cpp.o: PthreadSimBasic.cpp PthreadSimBasic.cpp.d
	$(CLANG) -fPIC -c -o PthreadSimBasic.cpp.o $(DEPFLAGS) $(CLANG_CFLAGS) PthreadSimBasic.cpp
	$(POSTCOMPILE)

PthreadSimSwemu.cpp.o: PthreadSimSwemu.cpp PthreadSimSwemu.cpp.d
	$(GPP) -fPIC -c -o PthreadSimSwemu.cpp.o -I ${XILINX_HLS}/include $(DEPFLAGS) $(GPP_CFLAGS) PthreadSimSwemu.cpp
	$(POSTCOMPILE)

PthreadSimXmc.cpp.o: PthreadSimXmc.cpp PthreadSimXmc.cpp.d
	$(GPP) -fPIC -c -o PthreadSimXmc.cpp.o $(DEPFLAGS) $(GPP_CFLAGS) PthreadSimXmc.cpp
	$(POSTCOMPILE)


wrap_fft_ifft_dit_1ch.cpp.ll:	 wrap_fft_ifft_dit_1ch.cpp wrap_fft_ifft_dit_1ch.cpp.d
	$(AIE_CLANGPP) -S -emit-llvm -fPIC -c -o wrap_fft_ifft_dit_1ch.cpp.ll $(AIE_CFLAGS) \
$(DEPFLAGS) $(ASAN_CFLAGS) $(MY_KERNEL_CFLAGS) wrap_fft_ifft_dit_1ch.cpp
	$(POSTCOMPILE)

wrap_fft_ifft_dit_1ch.cpp.opt.ll:	 wrap_fft_ifft_dit_1ch.cpp.ll
	set -o pipefail; \
export XILINX_VITIS_AIETOOLS_X86SIM_OPT_OPTIONS="$(KERNEL_FIXUP_OPTS)"; $(LLVM_OPT) -S -load-pass-plugin=$(X86SIMOPT) -passes=x86simopt --x86simopt-log $@.log --verbose=$(verbose) $< -o $@ 2> >(tee -a $@.log >&2)

wrap_fft_ifft_dit_1ch.cpp.o:	 wrap_fft_ifft_dit_1ch.cpp.opt.ll 
	$(CLANG) -fpic -fvisibility=hidden -c -o $@  $<

wrap_fft_ifft_dit_1ch.cpp.analysis:	 wrap_fft_ifft_dit_1ch.cpp 
	$(AIE_CLANGPP) -fPIC $(ANALYZER_FLAGS) -c $(AIE_CFLAGS) wrap_fft_ifft_dit_1ch.cpp 2>&1 | tee Kernel_analysis_report.log -a

aie_kernels_obj.o: wrap_fft_ifft_dit_1ch.cpp.o
	$(LD) -o aie_kernels_obj.o -r wrap_fft_ifft_dit_1ch.cpp.o -L${XILINX_VITIS_AIETOOLS}/lib/lnx64.o -lc++ -lc++abi ${ASAN_LFLAGS} ${MY_KERNEL_LFLAGS}

cleanKernelAnalysisReports:
	rm -rf Kernel_analysis_report.log kernel_analysis_html_reports

kernelAnalysis:	cleanKernelAnalysisReports	wrap_fft_ifft_dit_1ch.cpp.analysis	

sim.out: aie_kernels_obj.o  PthreadSimBasic.cpp.o PthreadSim.cpp.o wrap_graph.cpp.o
	$(GPP) -B $(GCC_PATH) -o sim.out aie_kernels_obj.o  PthreadSimBasic.cpp.o PthreadSim.cpp.o wrap_graph.cpp.o -lpthread -ladf_api_x86sim -lx86simSocketUtil -lsystemc ${LFLAGS} ${ASAN_SUPPORT_FLAGS} -lnative

libsim.so: aie_kernels_obj.o  PthreadSimSwemu.cpp.o PthreadSim.cpp.o
	$(GPP) -shared -o libsim.so aie_kernels_obj.o  PthreadSimSwemu.cpp.o PthreadSim.cpp.o -lc++ -lpthread -ladf_api_x86sim -lx86simDummySocketUtil -lsystemc ${LFLAGS} ${ASAN_SUPPORT_FLAGS} -lnative

libxmcsim.so: aie_kernels_obj.o  PthreadSimXmc.cpp.o PthreadSim.cpp.o
	$(GPP) -shared -o libxmcsim.so aie_kernels_obj.o  PthreadSimXmc.cpp.o PthreadSim.cpp.o -lc++ -lpthread -ladf_api_x86sim -lx86simDummySocketUtil -lsystemc ${LFLAGS} ${ASAN_SUPPORT_FLAGS} -lnative

clean: 
	rm -f  wrap_fft_ifft_dit_1ch.cpp.o wrap_graph.cpp.ll wrap_graph.cpp.opt.ll wrap_fft_ifft_dit_1ch.cpp.ll wrap_fft_ifft_dit_1ch.cpp.opt.ll aie_kernels_obj.o PthreadSim.cpp.o PthreadSimBasic.cpp.o PthreadSimSwemu.cpp.o wrap_graph.cpp.o sim.out  libsim.so

%.d: ;
.PRECIOUS: %.d

include  $(wildcard wrap_graph.cpp.d) $(wildcard PthreadSim.cpp.d) $(wildcard PthreadSimBasic.cpp.d) $(wildcard PthreadSimSwemu.cpp.d) $(wildcard PthreadSimXmc.cpp.d) $(wildcard wrap_fft_ifft_dit_1ch.cpp.d)
