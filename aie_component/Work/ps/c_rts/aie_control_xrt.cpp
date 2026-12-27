#include <iostream>
#include "adf/new_frontend/adf.h"
#include "adf/adf_api/X86SimConfig.h"
#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"


/************************** Graph Configurations  *****************************/

  adf::X86SimGraphConfig GraphConfigurations[] = {
  // {id, name, runForIter, x86SimPtr}
    {0, "mygraph", -1, nullptr},
  };
  const int NUM_GRAPH = 1;

/************************** PLIO Configurations  *****************************/

  adf::X86SimPLIOConfig PLIOConfigurations[] = {
  //{id, name, loginal_name}
    {0, "mygraph.tempout0", "mygraph_tempout0"},
    {1, "mygraph.tempin0", "mygraph_tempin0"},
    {2, "mygraph.tempout1", "mygraph_tempout1"},
    {3, "mygraph.tempin1", "mygraph_tempin1"},
    {4, "mygraph.tempout2", "mygraph_tempout2"},
    {5, "mygraph.tempin2", "mygraph_tempin2"},
    {6, "mygraph.tempout3", "mygraph_tempout3"},
    {7, "mygraph.tempin3", "mygraph_tempin3"},
    {8, "mygraph.tempout4", "mygraph_tempout4"},
    {9, "mygraph.tempin4", "mygraph_tempin4"},
    {10, "mygraph.tempout5", "mygraph_tempout5"},
    {11, "mygraph.tempin5", "mygraph_tempin5"},
    {12, "mygraph.tempout6", "mygraph_tempout6"},
    {13, "mygraph.tempin6", "mygraph_tempin6"},
    {14, "mygraph.tempout7", "mygraph_tempout7"},
    {15, "mygraph.tempin7", "mygraph_tempin7"},
    {16, "mygraph.tempout8", "mygraph_tempout8"},
    {17, "mygraph.tempin8", "mygraph_tempin8"},
    {18, "mygraph.tempout9", "mygraph_tempout9"},
    {19, "mygraph.tempin9", "mygraph_tempin9"},
    {20, "mygraph.tempout10", "mygraph_tempout10"},
    {21, "mygraph.tempin10", "mygraph_tempin10"},
  };
  const int NUM_PLIO = 22;


/************************** ADF API initializer *****************************/

  class InitializeAIEControlXRT
  {
  public:
    InitializeAIEControlXRT()
    {
      std::cout<<"Initializing ADF API..."<<std::endl;
      adf::initializeX86SimConfigurations(GraphConfigurations, NUM_GRAPH,
                                    nullptr, 0,
                                    nullptr, 0,
                                    PLIOConfigurations, NUM_PLIO,
                                    nullptr, 0, nullptr, 0);
    }
  } initAIEControlXRT;


  using namespace adf;

// Kernel Stub Definition
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint16, cint16, 128, 1, 7, 0, 8, 0, 128, 1, 1, 0, 4, 1, 0>::fftMain(input_stream<cint16> *__restrict,output_stream<cint16> *__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint16, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
