#include "adf.h"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie/fft_ifft_dit_1ch.cpp"
void b6_kernel_wrapper(void * arg0, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict arg1, adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict arg2)
{
  auto arg0t = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> * >(arg0);
  return arg0t->fftMain(arg1, arg2);
}
void b7_kernel_wrapper(void * arg0, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict arg1, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict arg2)
{
  auto arg0t = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> * >(arg0);
  return arg0t->fftMain(arg1, arg2);
}
void b8_kernel_wrapper(void * arg0, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict arg1, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict arg2)
{
  auto arg0t = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> * >(arg0);
  return arg0t->fftMain(arg1, arg2);
}
void b9_kernel_wrapper(void * arg0, adf::io_buffer<cint16, adf::direction::in, adf::io_buffer_config<>> &__restrict arg1, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict arg2)
{
  auto arg0t = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> * >(arg0);
  return arg0t->fftMain(arg1, arg2);
}
void dtor_Kernel_b6_fftMain(void *arg0)
{
    auto obj = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> *>(arg0);
    delete obj;
}

void dtor_Kernel_b7_fftMain(void *arg0)
{
    auto obj = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> *>(arg0);
    delete obj;
}

void dtor_Kernel_b8_fftMain(void *arg0)
{
    auto obj = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> *>(arg0);
    delete obj;
}

void dtor_Kernel_b9_fftMain(void *arg0)
{
    auto obj = reinterpret_cast< xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> *>(arg0);
    delete obj;
}

extern void *ctor_ker_i10(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i11(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i12(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i13(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i14(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i15(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i16(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i17(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i6(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i7(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i8(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

extern void *ctor_ker_i9(void **userParams)
{
    return new xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0> {  };
}

