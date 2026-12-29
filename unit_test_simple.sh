#!/usr/bin/env bash
set -euo pipefail

cd /home/utsav/major_project/repos/THUPPA/RangeFFTComponent/tb
matlab -nosplash -batch adc_synth

cd ..
vitis-run --mode hls --csim --config ./hls_config.cfg --work_dir .

cd ../aie_component
x86simulator --pkg-dir=./Work

cd data
matlab -nosplash -batch verify_range_fft

cd ../../PairProcessorComponent/tb
matlab -nosplash -batch pair_golden

cd ..
vitis-run --mode hls --csim --config ./hls_config.cfg --work_dir .

cd ../AngleFFTComponent/tb
matlab -nosplash -batch angle_golden

cd ..
vitis-run --mode hls --csim --config ./hls_config.cfg --work_dir .

cd ../app_component/tb
tb_status=0
./run_tb.sh || tb_status=$?

matlab -nosplash -nodesktop -r plot_golden_vs_app
exit "$tb_status"