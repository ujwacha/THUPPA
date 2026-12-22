// Automatically generated Processor driver using MathEngine Tool chain
// Processor File : /home/utsav/major_project/repos/THUPPA/aie_component/Work/aie/25_0/src/25_0.cc
// Runs 1 ME kernel#undef DEBUG 
#undef DEBUGLOCKS 

#include <adf.h>
// Initialize sync_buffer[1] with compiler option static test-iterations value or -1
volatile static int sync_buffer[8] = {0, -1};
#include <adf/sync/mesync.h>

#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"
// Define Locks
#define LOCK_25_1_0_PRD 32
#define LOCK_25_1_1_CNS 33
#define LOCK_24_0_0_PRD 16
#define LOCK_24_0_1_CNS 17

// Declare shared memory buffers
v2cint32 buf2[1024];
v2cint32 buf2d[1024];
v4cint16 buf4[512];
v4cint16 buf4d[512];

// Declare Kernel functions and initializers

// Declare Kernel objects and external arrays
#include "fft_ifft_dit_1ch.cpp"
xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> i22;

int main(void) {
  sync_buffer[0] = 0; //reset end signal
  adf::_io_buffer< cint32, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf2_buf2d_i[1] = {{(cint32*)buf2, 2048, 0, 2048u}};
  adf::_io_buffer< cint16, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295u>, adf::locking::sync, adf::addressing::linear, adf::margin<0>>> window_buf4_buf4d_o[1] = {{(cint16*)buf4, 2048, 0, 2048u}};
  int32 index = 1;
  while(true)
  {

  int32 proc_25_0_bounds = sync_buffer[1];

  while (proc_25_0_bounds)
  {

    // Kernel call : i22:fftMain
    window_buf2_buf2d_i->setData(*window_buf2_buf2d_i, (cint32*)buf2, (cint32*)buf2d, 1-index, 0);
    window_buf2_buf2d_i->acquire(*window_buf2_buf2d_i, LOCK_25_1_0_PRD, LOCK_25_1_1_CNS, 1-index);
    window_buf4_buf4d_o->setData(*window_buf4_buf4d_o, (cint16*)buf4, (cint16*)buf4d, 1-index, 0);
    window_buf4_buf4d_o->acquire(*window_buf4_buf4d_o, LOCK_24_0_0_PRD, LOCK_24_0_1_CNS, 1-index);
    i22.fftMain(window_buf2_buf2d_i[0],window_buf4_buf4d_o[0]);
    window_buf2_buf2d_i->release(*window_buf2_buf2d_i, LOCK_25_1_0_PRD, LOCK_25_1_1_CNS, 1-index);
    window_buf4_buf4d_o->release(*window_buf4_buf4d_o, LOCK_24_0_0_PRD, LOCK_24_0_1_CNS, 1-index);
    index = 1 - index;

    chess_memory_fence();

    if(proc_25_0_bounds > 0)
      --proc_25_0_bounds;
  }
  done();
  if (sync_buffer[0] > 0) break;
  }
  return 0;
}