#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie/fft_ifft_dit_1ch.cpp"
#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"

template void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict);

xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> i22;
void* i22_user() {return &i22;}
