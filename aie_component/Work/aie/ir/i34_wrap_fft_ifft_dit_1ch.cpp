#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie/fft_ifft_dit_1ch.cpp"
#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"

template void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>::fftMain(input_stream<cint16> *__restrict,output_stream<cint16> *__restrict);

extern cint16 i34_inBuff[128];
extern cint16 i34_outBuff[128];
xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0> i34(i34_inBuff, i34_outBuff);
void* i34_user() {return &i34;}
