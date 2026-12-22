ifeq ($(XILINX_VITIS_AIETOOLS),)
XILINX_VITIS_AIETOOLS:=${XILINX_VITIS}/aietools
endif
.PHONY: all clean
.NOTPARALLEL: 
all: clean run 

compile: 
	(${XILINX_VITIS_AIETOOLS}/tps/lnx64/gcc/bin/g++ -fPIC -std=c++17 -Wno-deprecated-declarations -Og -flto -D__AIE_ARCH__=20 -D__CDO__ -D__PS_INIT_AIE__ -I ${XILINX_VITIS_AIETOOLS}/include -I ${XILINX_VITIS_AIETOOLS}/include/adf -I . -I . -I ${XILINX_VITIS_AIETOOLS}/include/drivers/aiengine -I ../../.. -I /home/utsav/major_project/repos/THUPPA/aie_component/../.. -I /home/utsav/major_project/repos/THUPPA/aie_component/../../src -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie -I /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie  -o "generated-objects/cdo_main.out" generated-source/gen_cdo.cpp generated-source/cdo_main.cpp  -Wl,--allow-shlib-undefined  -laiecompiler_runtime -l stdc++fs -L ${XILINX_VITIS_AIETOOLS}/lib/lnx64.o ) 

run: compile 
	 generated-objects/cdo_main.out --work-dir-path /home/utsav/major_project/repos/THUPPA/aie_component/Work 
clean: 
	(rm -rf generated-objects/* *.bin ../../config/aie_resources.bin) 
