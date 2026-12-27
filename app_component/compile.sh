#!/usr/bin/env bash

cd /home/utsav/major_project/repos/THUPPA/

VITIS=/home/utsav/amd/2026.1/Vitis
SYSROOT=/opt/petalinux/2026.1/sysroots/cortexa72-cortexa53-amd-linux

$VITIS/gnu/aarch64/lin/aarch64-linux/bin/aarch64-linux-gnu-g++ \
  -std=c++17 -O2 -Wall -Wextra \
  -Icommon \
  --sysroot=$SYSROOT \
  app_component/app.cpp \
  -L$SYSROOT/usr/lib \
  -Wl,-rpath-link,$SYSROOT/usr/lib \
  -lxrt_coreutil -lpthread -lrt -lstdc++ \
  -o app_component/build/app

cd -
