// Automatically generated Processor driver using MathEngine Tool chain
// Processor File : /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/24_0/src/24_0.cc
// Runs 1 ME kernel#undef DEBUG 
#undef DEBUGLOCKS 

#include <adf.h>
// Initialize sync_buffer[1] with compiler option static test-iterations value or -1
volatile static int sync_buffer[8] = {0, -1};
#include <adf/sync/mesync.h>

#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"
// Define Locks
#define LOCK_23_0_0_PRD 16
#define LOCK_23_0_1_CNS 17
#define LOCK_24_1_0_PRD 32
#define LOCK_24_1_1_CNS 33

// Declare shared memory buffers
v4cint16 buf3[512];
v4cint16 buf3d[512];
v2cint32 buf0[1024];
v2cint32 buf0d[1024];

// Declare Kernel functions and initializers

// Declare Kernel objects and external arrays
#include "fft_ifft_dit_1ch.cpp"
xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> i25;

int main(void) {
  sync_buffer[0] = 0; //reset end signal
  adf::_io_buffer< cint16, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf3_buf3d_i[1] = {{(cint16*)buf3, 2048, 0, 2048u}};
  adf::_io_buffer< cint32, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf0_buf0d_o[1] = {{(cint32*)buf0, 2048, 0, 2048u}};
  int32 index = 1;
  while(true)
  {

  int32 proc_24_0_bounds = sync_buffer[1];

  while (proc_24_0_bounds)
  {

    // Kernel call : i25:fftMain
    window_buf3_buf3d_i->setData(*window_buf3_buf3d_i, (cint16*)buf3, (cint16*)buf3d, 1-index, 0);
    window_buf3_buf3d_i->acquire(*window_buf3_buf3d_i, LOCK_23_0_0_PRD, LOCK_23_0_1_CNS, 1-index);
    window_buf0_buf0d_o->setData(*window_buf0_buf0d_o, (cint32*)buf0, (cint32*)buf0d, 1-index, 0);
    window_buf0_buf0d_o->acquire(*window_buf0_buf0d_o, LOCK_24_1_0_PRD, LOCK_24_1_1_CNS, 1-index);
    i25.fftMain(window_buf3_buf3d_i[0],window_buf0_buf0d_o[0]);
    window_buf3_buf3d_i->release(*window_buf3_buf3d_i, LOCK_23_0_0_PRD, LOCK_23_0_1_CNS, 1-index);
    window_buf0_buf0d_o->release(*window_buf0_buf0d_o, LOCK_24_1_0_PRD, LOCK_24_1_1_CNS, 1-index);
    index = 1 - index;

    chess_memory_fence();

    if(proc_24_0_bounds > 0)
      --proc_24_0_bounds;
  }
  done();
  if (sync_buffer[0] > 0) break;
  }
  return 0;
}