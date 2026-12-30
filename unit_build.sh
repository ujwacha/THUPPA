#!/usr/bin/env bash

set -euo pipefail

cd /home/utsav/major_project/repos/THUPPA/RangeFFTComponent
v++ -c --mode hls --config ./hls_config.cfg --work_dir .

# cd ../aie_component
# x86simulator --pkg-dir=./Work

cd ../PairProcessorComponent
v++ -c --mode hls --config ./hls_config.cfg --work_dir .

cd ../AngleFFTComponent
v++ -c --mode hls --config ./hls_config.cfg --work_dir .

cd ../thuppa_source
v++ -c --mode hls --config ./hls_config.cfg --work_dir .
