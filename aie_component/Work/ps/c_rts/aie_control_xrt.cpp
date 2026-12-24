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
  };
  const int NUM_PLIO = 6;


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
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint16, cint32, cint16, 2048, 1, 11, 0, 4, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint16, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint16, cint16, 2048, 1, 11, 10, 12, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 4, 8, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
template<> void xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch<cint32, cint32, cint16, 2048, 1, 11, 8, 10, 0, 2048, 0, 0, 0, 4, 1, 0>::fftMain(adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict,adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict) { /* Stub */ } 
