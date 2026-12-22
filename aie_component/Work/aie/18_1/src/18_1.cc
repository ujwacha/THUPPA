// Automatically generated Processor driver using MathEngine Tool chain
// Processor File : /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/18_1/src/18_1.cc
// Runs 1 ME kernel#undef DEBUG 
#undef DEBUGLOCKS 

#include <adf.h>
// Initialize sync_buffer[1] with compiler option static test-iterations value or -1
volatile static int sync_buffer[8] = {0, -1};
#include <adf/sync/mesync.h>

#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"
// Define Locks
#define LOCK_18_0_0_PRD 0
#define LOCK_18_0_1_CNS 1
#define LOCK_17_1_0_PRD 16
#define LOCK_17_1_1_CNS 17

// Declare shared memory buffers
v2cint32 buf10[1024];
v2cint32 buf10d[1024];
v2cint32 buf11[1024];
v2cint32 buf11d[1024];

// Declare Kernel functions and initializers

// Declare Kernel objects and external arrays
#include "fft_ifft_dit_1ch.cpp"
xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> i32;

int main(void) {
  sync_buffer[0] = 0; //reset end signal
  adf::_io_buffer< cint32, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf10_buf10d_i[1] = {{(cint32*)buf10, 2048, 0, 2048u}};
  adf::_io_buffer< cint32, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf11_buf11d_o[1] = {{(cint32*)buf11, 2048, 0, 2048u}};
  int32 index = 1;
  while(true)
  {

  int32 proc_18_1_bounds = sync_buffer[1];

  while (proc_18_1_bounds)
  {

    // Kernel call : i32:fftMain
    window_buf10_buf10d_i->setData(*window_buf10_buf10d_i, (cint32*)buf10, (cint32*)buf10d, 1-index, 0);
    window_buf10_buf10d_i->acquire(*window_buf10_buf10d_i, LOCK_18_0_0_PRD, LOCK_18_0_1_CNS, 1-index);
    window_buf11_buf11d_o->setData(*window_buf11_buf11d_o, (cint32*)buf11, (cint32*)buf11d, 1-index, 0);
    window_buf11_buf11d_o->acquire(*window_buf11_buf11d_o, LOCK_17_1_0_PRD, LOCK_17_1_1_CNS, 1-index);
    i32.fftMain(window_buf10_buf10d_i[0],window_buf11_buf11d_o[0]);
    window_buf10_buf10d_i->release(*window_buf10_buf10d_i, LOCK_18_0_0_PRD, LOCK_18_0_1_CNS, 1-index);
    window_buf11_buf11d_o->release(*window_buf11_buf11d_o, LOCK_17_1_0_PRD, LOCK_17_1_1_CNS, 1-index);
    index = 1 - index;

    chess_memory_fence();

    if(proc_18_1_bounds > 0)
      --proc_18_1_bounds;
  }
  done();
  if (sync_buffer[0] > 0) break;
  }
  return 0;
}