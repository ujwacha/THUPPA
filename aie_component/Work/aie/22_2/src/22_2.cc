// Automatically generated Processor driver using MathEngine Tool chain
// Processor File : /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/22_2/src/22_2.cc
// Runs 1 ME kernel#undef DEBUG 
#undef DEBUGLOCKS 

#include <adf.h>
// Initialize sync_buffer[1] with compiler option static test-iterations value or -1
volatile static int sync_buffer[8] = {0, -1};
#include <adf/sync/mesync.h>

#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"
// Define Locks
#define LOCK_22_2_0_PRD 48
#define LOCK_22_2_1_CNS 49
#define LOCK_22_1_0_PRD 0
#define LOCK_22_1_1_CNS 1

// Declare shared memory buffers
v2cint32 buf6[1024];
v2cint32 buf6d[1024];
v2cint32 buf7[1024];
v2cint32 buf7d[1024];

// Declare Kernel functions and initializers

// Declare Kernel objects and external arrays
#include "fft_ifft_dit_1ch.cpp"
xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> i27;

int main(void) {
  sync_buffer[0] = 0; //reset end signal
  adf::_io_buffer< cint32, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf6_buf6d_i[1] = {{(cint32*)buf6, 2048, 0, 2048u}};
  adf::_io_buffer< cint32, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf7_buf7d_o[1] = {{(cint32*)buf7, 2048, 0, 2048u}};
  int32 index = 1;
  while(true)
  {

  int32 proc_22_2_bounds = sync_buffer[1];

  while (proc_22_2_bounds)
  {

    // Kernel call : i27:fftMain
    window_buf6_buf6d_i->setData(*window_buf6_buf6d_i, (cint32*)buf6, (cint32*)buf6d, 1-index, 0);
    window_buf6_buf6d_i->acquire(*window_buf6_buf6d_i, LOCK_22_2_0_PRD, LOCK_22_2_1_CNS, 1-index);
    window_buf7_buf7d_o->setData(*window_buf7_buf7d_o, (cint32*)buf7, (cint32*)buf7d, 1-index, 0);
    window_buf7_buf7d_o->acquire(*window_buf7_buf7d_o, LOCK_22_1_0_PRD, LOCK_22_1_1_CNS, 1-index);
    i27.fftMain(window_buf6_buf6d_i[0],window_buf7_buf7d_o[0]);
    window_buf6_buf6d_i->release(*window_buf6_buf6d_i, LOCK_22_2_0_PRD, LOCK_22_2_1_CNS, 1-index);
    window_buf7_buf7d_o->release(*window_buf7_buf7d_o, LOCK_22_1_0_PRD, LOCK_22_1_1_CNS, 1-index);
    index = 1 - index;

    chess_memory_fence();

    if(proc_22_2_bounds > 0)
      --proc_22_2_bounds;
  }
  done();
  if (sync_buffer[0] > 0) break;
  }
  return 0;
}