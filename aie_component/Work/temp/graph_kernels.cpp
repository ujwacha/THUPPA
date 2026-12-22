
#include <type_traits>

template <typename T>
struct RemoveRef { using type = std::remove_reference_t<T>; };

template <typename T>
struct RemoveRef<T __restrict> : public RemoveRef<T> {};

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wnull-dereference"
template <typename T>
T &dummyRef() { return *static_cast<RemoveRef<T>::type*>(nullptr); }
#pragma clang diagnostic pop

template <typename ElemT>
struct DummyArray {
  template <size_t N>
  using Arr = ElemT[N];

  template <size_t N>
  operator Arr<N>&() {
    return dummyRef<Arr<N>>();
  }
};
#if __SRCIDX__ == 0
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/src/aie/fft_ifft_dit_1ch.cpp"
static void conswrapper_0(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_1(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_2(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_3(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_4(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_5(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_6(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void conswrapper_7(){xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>(DummyArray<cint16>{},DummyArray<cint16>{});} // kernel::create_object at /home/utsav/amd/2026.1/tps/xf_dsp/L2/include/aie/fft_ifft_dit_1ch_graph.hpp:378:41
static void funwrapper_0(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_1(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_2(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_3(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_4(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_5(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_6(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
static void funwrapper_7(){dummyRef<xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>>().fftMain(dummyRef<input_stream<cint16> *__restrict>(),dummyRef<output_stream<cint16> *__restrict>());}
#endif
