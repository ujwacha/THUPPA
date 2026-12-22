#include "systemc.h"
#include <map>
#include <unordered_map>
#include <thread>
#include <variant>
#include "adf/new_frontend/adf.h"
#include "adf/x86sim/x86sim.h"
#include "adf/x86sim/x86simStreamHelper.h"
#include "adf/io_buffer/io_buffer.h"
#include "adf/adf_api/X86SimConfig.h"
// adf::headers of all kernels
#include "fft_ifft_dit_1ch.hpp"
#include "/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp"

////// Kernel function Wrapper declarations //////
void b6_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b7_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b8_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b9_kernel_wrapper(void *, adf::io_buffer<cint16, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);

////// Class kernel dtor wrapper extern declaration //////
void dtor_Kernel_b6_fftMain(void*);
void dtor_Kernel_b7_fftMain(void*);
void dtor_Kernel_b8_fftMain(void*);
void dtor_Kernel_b9_fftMain(void*);

////// Class kernel ctor wrapper extern declaration //////
extern void *ctor_ker_i10(void **userParams);
extern void *ctor_ker_i11(void **userParams);
extern void *ctor_ker_i12(void **userParams);
extern void *ctor_ker_i13(void **userParams);
extern void *ctor_ker_i14(void **userParams);
extern void *ctor_ker_i15(void **userParams);
extern void *ctor_ker_i16(void **userParams);
extern void *ctor_ker_i17(void **userParams);
extern void *ctor_ker_i6(void **userParams);
extern void *ctor_ker_i7(void **userParams);
extern void *ctor_ker_i8(void **userParams);
extern void *ctor_ker_i9(void **userParams);

////// Kernel Inits extern declaration //////

namespace {
    using _Ty0 = adf::_io_buffer<cint32, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295>, adf::locking::sync, adf::addressing::linear, adf::margin<0> >>;
    using _Ty1 = adf::_io_buffer<cint16, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295>, adf::locking::sync, adf::addressing::linear, adf::margin<0> >>;
    using _Ty2 = adf::_io_buffer<cint32, adf::direction::out, adf::io_buffer_config< adf::extents<4294967295>, adf::locking::sync, adf::addressing::linear, adf::margin<0> >>;
    using _Ty3 = adf::_io_buffer<cint16, adf::direction::in, adf::io_buffer_config< adf::extents<4294967295>, adf::locking::sync, adf::addressing::linear, adf::margin<0> >>;
} // namespace
namespace x86sim
{

////// Kernel Classes //////

class Kernel_b6_fftMain : public IMEKernel
{
public: 
    Kernel_b6_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b6_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b6_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty1 >( output(0) )
        );
    }
};

class Kernel_b7_fftMain : public IMEKernel
{
public: 
    Kernel_b7_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b7_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b7_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

class Kernel_b8_fftMain : public IMEKernel
{
public: 
    Kernel_b8_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b8_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b8_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

class Kernel_b9_fftMain : public IMEKernel
{
public: 
    Kernel_b9_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b9_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b9_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty3 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

////// Set Initial Value for input async RTP //////

static void initValue(IRtpConnector* rtp, int8_t* val, size_t bytes)
{
    updateRtp(val, bytes,rtp);
}

__attribute__ ((noinline)) static void addSnapshotMetaData(std::unordered_map<std::string, std::string> &);

__attribute__ ((noinline)) static void createMallocs(ISimulator *sim, std::unordered_map<const char*, void*> &map_void)
{
}

__attribute__ ((noinline)) static void create_wcon_i1_po0_i9_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i1_po0_i9_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i1_po0_i9_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i1_po0_i9_pi0"] = wcon_i1_po0_i9_pi0;
    sim -> addConnectorMetaData(
        {wcon_i1_po0_i9_pi0, "iobuffer", "cint16", "mygraph.tempin0.out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i6_po0_i0_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i6_po0_i0_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i6_po0_i0_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i6_po0_i0_pi0"] = wcon_i6_po0_i0_pi0;
    sim -> addConnectorMetaData(
        {wcon_i6_po0_i0_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout0.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i3_po0_i13_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i3_po0_i13_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i3_po0_i13_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i3_po0_i13_pi0"] = wcon_i3_po0_i13_pi0;
    sim -> addConnectorMetaData(
        {wcon_i3_po0_i13_pi0, "iobuffer", "cint16", "mygraph.tempin1.out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i10_po0_i2_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i10_po0_i2_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i10_po0_i2_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i10_po0_i2_pi0"] = wcon_i10_po0_i2_pi0;
    sim -> addConnectorMetaData(
        {wcon_i10_po0_i2_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout1.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i5_po0_i17_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i5_po0_i17_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i5_po0_i17_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i5_po0_i17_pi0"] = wcon_i5_po0_i17_pi0;
    sim -> addConnectorMetaData(
        {wcon_i5_po0_i17_pi0, "iobuffer", "cint16", "mygraph.tempin2.out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i14_po0_i4_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i14_po0_i4_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i14_po0_i4_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i14_po0_i4_pi0"] = wcon_i14_po0_i4_pi0;
    sim -> addConnectorMetaData(
        {wcon_i14_po0_i4_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout2.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i9_po0_i8_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i9_po0_i8_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i9_po0_i8_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i9_po0_i8_pi0"] = wcon_i9_po0_i8_pi0;
    sim -> addConnectorMetaData(
        {wcon_i9_po0_i8_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i8_po0_i7_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i8_po0_i7_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i8_po0_i7_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i8_po0_i7_pi0"] = wcon_i8_po0_i7_pi0;
    sim -> addConnectorMetaData(
        {wcon_i8_po0_i7_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i7_po0_i6_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i7_po0_i6_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i7_po0_i6_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i7_po0_i6_pi0"] = wcon_i7_po0_i6_pi0;
    sim -> addConnectorMetaData(
        {wcon_i7_po0_i6_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i13_po0_i12_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i13_po0_i12_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i13_po0_i12_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i13_po0_i12_pi0"] = wcon_i13_po0_i12_pi0;
    sim -> addConnectorMetaData(
        {wcon_i13_po0_i12_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i12_po0_i11_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i12_po0_i11_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i12_po0_i11_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i12_po0_i11_pi0"] = wcon_i12_po0_i11_pi0;
    sim -> addConnectorMetaData(
        {wcon_i12_po0_i11_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i11_po0_i10_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i11_po0_i10_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i11_po0_i10_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i11_po0_i10_pi0"] = wcon_i11_po0_i10_pi0;
    sim -> addConnectorMetaData(
        {wcon_i11_po0_i10_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i17_po0_i16_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i17_po0_i16_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i17_po0_i16_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i17_po0_i16_pi0"] = wcon_i17_po0_i16_pi0;
    sim -> addConnectorMetaData(
        {wcon_i17_po0_i16_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i16_po0_i15_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i16_po0_i15_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i16_po0_i15_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i16_po0_i15_pi0"] = wcon_i16_po0_i15_pi0;
    sim -> addConnectorMetaData(
        {wcon_i16_po0_i15_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i15_po0_i14_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i15_po0_i14_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i15_po0_i14_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i15_po0_i14_pi0"] = wcon_i15_po0_i14_pi0;
    sim -> addConnectorMetaData(
        {wcon_i15_po0_i14_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void createConnectors(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    create_wcon_i1_po0_i9_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i6_po0_i0_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i3_po0_i13_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i10_po0_i2_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i5_po0_i17_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i14_po0_i4_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i9_po0_i8_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i8_po0_i7_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i7_po0_i6_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i13_po0_i12_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i12_po0_i11_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i11_po0_i10_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i17_po0_i16_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i16_po0_i15_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i15_po0_i14_pi0(sim, xmcSim, map_IConnector, map_void);
}

__attribute__ ((noinline)) static void create_ker_i6(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b6_fftMain *ker_i6
        = new Kernel_b6_fftMain(sim, "ker_i6");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i6);
    ker_i6 -> addInput(map_IConnector["wcon_i7_po0_i6_pi0"]);
    ker_i6 -> addOutput(map_IConnector["wcon_i6_po0_i0_pi0"]);
    ker_i6 -> setUserObjectCtor(ctor_ker_i6);
    sim -> addNodeMetaData({ker_i6, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i6_po0_i0_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i7_po0_i6_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i7(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b7_fftMain *ker_i7
        = new Kernel_b7_fftMain(sim, "ker_i7");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i7);
    ker_i7 -> addInput(map_IConnector["wcon_i8_po0_i7_pi0"]);
    ker_i7 -> addOutput(map_IConnector["wcon_i7_po0_i6_pi0"]);
    ker_i7 -> setUserObjectCtor(ctor_ker_i7);
    sim -> addNodeMetaData({ker_i7, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i7_po0_i6_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i8_po0_i7_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i8(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b8_fftMain *ker_i8
        = new Kernel_b8_fftMain(sim, "ker_i8");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i8);
    ker_i8 -> addInput(map_IConnector["wcon_i9_po0_i8_pi0"]);
    ker_i8 -> addOutput(map_IConnector["wcon_i8_po0_i7_pi0"]);
    ker_i8 -> setUserObjectCtor(ctor_ker_i8);
    sim -> addNodeMetaData({ker_i8, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i8_po0_i7_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i9_po0_i8_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i9(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b9_fftMain *ker_i9
        = new Kernel_b9_fftMain(sim, "ker_i9");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i9);
    ker_i9 -> addInput(map_IConnector["wcon_i1_po0_i9_pi0"]);
    ker_i9 -> addOutput(map_IConnector["wcon_i9_po0_i8_pi0"]);
    ker_i9 -> setUserObjectCtor(ctor_ker_i9);
    sim -> addNodeMetaData({ker_i9, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i1_po0_i9_pi0"], {"in[0]"}}
        , {map_IConnector["wcon_i9_po0_i8_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i10(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b6_fftMain *ker_i10
        = new Kernel_b6_fftMain(sim, "ker_i10");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i10);
    ker_i10 -> addInput(map_IConnector["wcon_i11_po0_i10_pi0"]);
    ker_i10 -> addOutput(map_IConnector["wcon_i10_po0_i2_pi0"]);
    ker_i10 -> setUserObjectCtor(ctor_ker_i10);
    sim -> addNodeMetaData({ker_i10, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i10_po0_i2_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i11_po0_i10_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i11(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b7_fftMain *ker_i11
        = new Kernel_b7_fftMain(sim, "ker_i11");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i11);
    ker_i11 -> addInput(map_IConnector["wcon_i12_po0_i11_pi0"]);
    ker_i11 -> addOutput(map_IConnector["wcon_i11_po0_i10_pi0"]);
    ker_i11 -> setUserObjectCtor(ctor_ker_i11);
    sim -> addNodeMetaData({ker_i11, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i11_po0_i10_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i12_po0_i11_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i12(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b8_fftMain *ker_i12
        = new Kernel_b8_fftMain(sim, "ker_i12");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i12);
    ker_i12 -> addInput(map_IConnector["wcon_i13_po0_i12_pi0"]);
    ker_i12 -> addOutput(map_IConnector["wcon_i12_po0_i11_pi0"]);
    ker_i12 -> setUserObjectCtor(ctor_ker_i12);
    sim -> addNodeMetaData({ker_i12, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i12_po0_i11_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i13_po0_i12_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i13(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b9_fftMain *ker_i13
        = new Kernel_b9_fftMain(sim, "ker_i13");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i13);
    ker_i13 -> addInput(map_IConnector["wcon_i3_po0_i13_pi0"]);
    ker_i13 -> addOutput(map_IConnector["wcon_i13_po0_i12_pi0"]);
    ker_i13 -> setUserObjectCtor(ctor_ker_i13);
    sim -> addNodeMetaData({ker_i13, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i13_po0_i12_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i3_po0_i13_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i14(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b6_fftMain *ker_i14
        = new Kernel_b6_fftMain(sim, "ker_i14");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i14);
    ker_i14 -> addInput(map_IConnector["wcon_i15_po0_i14_pi0"]);
    ker_i14 -> addOutput(map_IConnector["wcon_i14_po0_i4_pi0"]);
    ker_i14 -> setUserObjectCtor(ctor_ker_i14);
    sim -> addNodeMetaData({ker_i14, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i14_po0_i4_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i15_po0_i14_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i15(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b7_fftMain *ker_i15
        = new Kernel_b7_fftMain(sim, "ker_i15");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i15);
    ker_i15 -> addInput(map_IConnector["wcon_i16_po0_i15_pi0"]);
    ker_i15 -> addOutput(map_IConnector["wcon_i15_po0_i14_pi0"]);
    ker_i15 -> setUserObjectCtor(ctor_ker_i15);
    sim -> addNodeMetaData({ker_i15, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i15_po0_i14_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i16_po0_i15_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i16(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b8_fftMain *ker_i16
        = new Kernel_b8_fftMain(sim, "ker_i16");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i16);
    ker_i16 -> addInput(map_IConnector["wcon_i17_po0_i16_pi0"]);
    ker_i16 -> addOutput(map_IConnector["wcon_i16_po0_i15_pi0"]);
    ker_i16 -> setUserObjectCtor(ctor_ker_i16);
    sim -> addNodeMetaData({ker_i16, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i16_po0_i15_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i17_po0_i16_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i17(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b9_fftMain *ker_i17
        = new Kernel_b9_fftMain(sim, "ker_i17");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i17);
    ker_i17 -> addInput(map_IConnector["wcon_i5_po0_i17_pi0"]);
    ker_i17 -> addOutput(map_IConnector["wcon_i17_po0_i16_pi0"]);
    ker_i17 -> setUserObjectCtor(ctor_ker_i17);
    sim -> addNodeMetaData({ker_i17, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i17_po0_i16_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i5_po0_i17_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void createKernels(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    create_ker_i6(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i7(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i8(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i9(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i10(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i11(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i12(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i13(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i14(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i15(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i16(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i17(sim, map_IConnector, map_DFGraph, map_void);
}

__attribute__ ((noinline)) static void createSharedBuffers(ISimulator *sim, std::unordered_map<const char*, ISharedBuffer*> &map_ISharedBuffer, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
}

static std::variant<IBasicSimulator*, ISwemuSimulator*, IXmcSimulator*>
createSimulatorAux(ISimulator::Kind kind,
                   ISimulatorConfig const &simConfig,
                   ISimulator *&sim,
                   IBasicSimulator *&basicSim,
                   ISwemuSimulator *&swemuSim,
                   IXmcSimulator *&xmcSim)
{
    sim = nullptr;
    basicSim = nullptr;
    swemuSim = nullptr;
    xmcSim = nullptr;
    switch (kind) {
    case ISimulator::Kind::kBasic:
        basicSim = SimulatorFactory::basicSimulator(simConfig);
        sim = basicSim;
        return basicSim;
    case ISimulator::Kind::kSwemu:
        swemuSim = SimulatorFactory::swemuSimulator(simConfig);
        sim = swemuSim;
        return swemuSim;
    case ISimulator::Kind::kXmcGraph:
        xmcSim = SimulatorFactory::xmcGraphSimulator(simConfig);
        sim = xmcSim;
        return xmcSim;
    }
    return {};
}

static std::variant<IBasicSimulator*, ISwemuSimulator*, IXmcSimulator*>
createSimulator(ISimulator::Kind kind)
{
    std::unordered_map<const char*, IConnector*> map_IConnector;
    std::unordered_map<const char*, void*> map_void;
    std::unordered_map<const char*, DFGraph*> map_DFGraph;
    std::unordered_map<const char*, ISharedBuffer*> map_ISharedBuffer;
    std::unordered_map<std::string, std::string> map_snapBufToQualName;
    ISimulatorConfig simConfig = {};
    simConfig._enableProgress = true;
    simConfig._enableEventTrace = std::getenv("X86SIM_EVENT_TRACE_ON");
    simConfig._enableEventTracePrint = std::getenv("X86SIM_EVENT_TRACE_PRINT_ON");
    simConfig._enableSnapshots = std::getenv("X86SIM_SNAPSHOTS_ON");
    if (simConfig._snapshotSize == 0)
        if (auto val = std::getenv("X86SIM_SNAPSHOT_SIZE"))
            simConfig._snapshotSize = std::atoi(val);
    if (auto val = std::getenv("X86SIM_OUTPUT_TLAST"))
        simConfig._outputTlast = std::atoi(val);
    simConfig._simTimeout = 0;
    simConfig._plWaitTime = 0;
    simConfig._meKernelIters = 0;
    simConfig._isMultiLayerFlow = false;
    simConfig._aieArch = 20;
    simConfig._verbose = std::getenv("X86SIM_VERBOSE_ON");

    if (ISimulator::Kind::kBasic == kind)
    {
        auto simParams = createSimParams();
        simParams -> meKernelIters = -1 /* aiecompiler argument value */ ;
        if (!simParams -> populate())
            std::exit(EXIT_FAILURE);
        simConfig._simTimeout = simParams->simTimeout;
        simConfig._plWaitTime = simParams->plWaitTime;
        simConfig._meKernelIters = simParams->meKernelIters;
        simConfig._enableStopOnDeadlock = std::getenv("X86SIM_STOP_ON_DEADLOCK");
        simConfig._socketIO = false;
        if (auto env = std::getenv("PACKAGEDIR")) {
            simConfig._optionsFile = env + std::string("/options/x86sim.options");
            simConfig._pkgDir = env;
            simConfig._snapshotConfigFile = env + std::string("/options/x86sim_dump.config");
        }
    }
    if (ISimulator::Kind::kXmcGraph == kind)
    {
        if (auto env = std::getenv("PACKAGEDIR")) {
            simConfig._optionsFile = env + std::string("/options/x86sim.options");
            simConfig._pkgDir = env;
            simConfig._snapshotConfigFile = env + std::string("/options/x86sim_dump.config");
        }
    }
    if (ISimulator::Kind::kSwemu == kind)
    {
        simConfig._meKernelIters = -1;
        if (auto optionFilePath = std::getenv("X86SIM_OPTIONSPATH"))
            simConfig._optionsFile = optionFilePath ;
    }
    if (simConfig._simTimeout == 0)
        if (auto val = std::getenv("X86SIM_TIMEOUT"))
            simConfig._simTimeout = std::atoi(val);

    if (!(simConfig._optionsFile).empty())
        ISimulatorOptions::processFile(simConfig);

    if (simConfig._enableSnapshots) {
        addSnapshotMetaData(map_snapBufToQualName);
        ISnapshotConfig::processFile(simConfig, map_snapBufToQualName);
    }

    if (auto inputDir = std::getenv("INPUTDIR"))
        simConfig._inputDir = inputDir;
    if (auto outputDir = std::getenv("OUTPUTDIR"))
        simConfig._outputDir = outputDir;
    if ((simConfig._inputDir).empty())
        simConfig._inputDir = ".";
    if ((simConfig._outputDir).empty())
        simConfig._outputDir = "./x86simulator_output";

    IBasicSimulator *basicSim = nullptr;
    ISwemuSimulator *swemuSim = nullptr;
    IXmcSimulator *xmcSim = nullptr;
    ISimulator *sim = nullptr;
    std::variant<IBasicSimulator*, ISwemuSimulator*, IXmcSimulator*> result 
        = createSimulatorAux(kind, simConfig, sim, basicSim, swemuSim, xmcSim);
    createMallocs(sim,map_void);
    createConnectors(sim,xmcSim,map_IConnector,map_void);
    // Graph configs
    // {id, name, test-iterations, x86SimPtr}
    DFGraph *gr_mygraph = new DFGraph(sim);
    sim->addGraphConfig({ 0, "mygraph", -1, gr_mygraph});
    map_DFGraph["gr_mygraph"] = gr_mygraph;
    createKernels(sim, map_IConnector, map_DFGraph, map_void);
    createSharedBuffers(sim, map_ISharedBuffer, map_IConnector, map_DFGraph, map_void);
    if ( !xmcSim)
    {
    }
    if (basicSim)
    {
        INode *platformOut_i0
            = NodeFactory::fileWriter
            (sim, "platformOut_i0",
            simConfig._outputDir + "/data/temp_output0.txt", 
            false, CINT16, 16, false);
        platformOut_i0 -> addInput(map_IConnector["wcon_i6_po0_i0_pi0"]);

        INode *platformIn_i1
            = NodeFactory::fileReader
            (sim, "platformIn_i1",
            simConfig._inputDir + "/data/temp_input0.txt", 
            false, CINT16, 16, false);
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i9_pi0"]);

        INode *platformOut_i2
            = NodeFactory::fileWriter
            (sim, "platformOut_i2",
            simConfig._outputDir + "/data/temp_output1.txt", 
            false, CINT16, 16, false);
        platformOut_i2 -> addInput(map_IConnector["wcon_i10_po0_i2_pi0"]);

        INode *platformIn_i3
            = NodeFactory::fileReader
            (sim, "platformIn_i3",
            simConfig._inputDir + "/data/temp_input1.txt", 
            false, CINT16, 16, false);
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i13_pi0"]);

        INode *platformOut_i4
            = NodeFactory::fileWriter
            (sim, "platformOut_i4",
            simConfig._outputDir + "/data/temp_output2.txt", 
            false, CINT16, 16, false);
        platformOut_i4 -> addInput(map_IConnector["wcon_i14_po0_i4_pi0"]);

        INode *platformIn_i5
            = NodeFactory::fileReader
            (sim, "platformIn_i5",
            simConfig._inputDir + "/data/temp_input2.txt", 
            false, CINT16, 16, false);
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i17_pi0"]);


        auto configs = basicSim->getConfig();
        adf::initializeX86SimConfigurations(
            std::get<0>(configs),
            std::get<1>(configs),
            std::get<2>(configs),
            std::get<3>(configs),
            std::get<4>(configs),
            std::get<5>(configs),
            std::get<6>(configs),
            std::get<7>(configs),
            std::get<8>(configs),
            std::get<9>(configs),
            std::get<10>(configs),
            std::get<11>(configs));
    }
    if (swemuSim)
    {
        IPlatformStreamNode *platformOut_i0
            = NodeFactory::streamWriter(sim, "platformOut_i0", false);
        swemuSim->registerHlsStreamNode(platformOut_i0, "mygraph_tempout0");
        platformOut_i0 -> addInput(map_IConnector["wcon_i6_po0_i0_pi0"]);

        IPlatformStreamNode *platformIn_i1
            = NodeFactory::streamReader(sim, "platformIn_i1", false);
        swemuSim->registerHlsStreamNode(platformIn_i1, "mygraph_tempin0");
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i9_pi0"]);

        IPlatformStreamNode *platformOut_i2
            = NodeFactory::streamWriter(sim, "platformOut_i2", false);
        swemuSim->registerHlsStreamNode(platformOut_i2, "mygraph_tempout1");
        platformOut_i2 -> addInput(map_IConnector["wcon_i10_po0_i2_pi0"]);

        IPlatformStreamNode *platformIn_i3
            = NodeFactory::streamReader(sim, "platformIn_i3", false);
        swemuSim->registerHlsStreamNode(platformIn_i3, "mygraph_tempin1");
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i13_pi0"]);

        IPlatformStreamNode *platformOut_i4
            = NodeFactory::streamWriter(sim, "platformOut_i4", false);
        swemuSim->registerHlsStreamNode(platformOut_i4, "mygraph_tempout2");
        platformOut_i4 -> addInput(map_IConnector["wcon_i14_po0_i4_pi0"]);

        IPlatformStreamNode *platformIn_i5
            = NodeFactory::streamReader(sim, "platformIn_i5", false);
        swemuSim->registerHlsStreamNode(platformIn_i5, "mygraph_tempin2");
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i17_pi0"]);

        swemuSim->registerStreamHelperMakeFunc(StreamHelperBase::make);
    }
    if (xmcSim)
    {
        IPlatformBuffer * bufplatformOut_i0
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i0", 32768);
        INode *platformOut_i0
            = NodeFactory::bufferWriter(sim, "platformOut_i0", bufplatformOut_i0, 4, 16);
        platformOut_i0 -> addInput(map_IConnector["wcon_i6_po0_i0_pi0"]);

        IPlatformBuffer * bufplatformIn_i1
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i1", 32768);
        INode *platformIn_i1
            = NodeFactory::bufferReader(sim, "platformIn_i1", bufplatformIn_i1, 4, 16);
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i9_pi0"]);

        IPlatformBuffer * bufplatformOut_i2
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i2", 32768);
        INode *platformOut_i2
            = NodeFactory::bufferWriter(sim, "platformOut_i2", bufplatformOut_i2, 4, 16);
        platformOut_i2 -> addInput(map_IConnector["wcon_i10_po0_i2_pi0"]);

        IPlatformBuffer * bufplatformIn_i3
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i3", 32768);
        INode *platformIn_i3
            = NodeFactory::bufferReader(sim, "platformIn_i3", bufplatformIn_i3, 4, 16);
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i13_pi0"]);

        IPlatformBuffer * bufplatformOut_i4
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i4", 32768);
        INode *platformOut_i4
            = NodeFactory::bufferWriter(sim, "platformOut_i4", bufplatformOut_i4, 4, 16);
        platformOut_i4 -> addInput(map_IConnector["wcon_i14_po0_i4_pi0"]);

        IPlatformBuffer * bufplatformIn_i5
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i5", 32768);
        INode *platformIn_i5
            = NodeFactory::bufferReader(sim, "platformIn_i5", bufplatformIn_i5, 4, 16);
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i17_pi0"]);

    }
    if ( !xmcSim)
    {
        sim->start();
    }
    return result;
}

void *createBasicSimulatorInstance()
{
    static auto  g_sim = std::unique_ptr<IBasicSimulator>
        (std::get<IBasicSimulator*>(createSimulator(ISimulator::Kind::kBasic)));
    return g_sim.get();
}

void *createSwemuSimulatorInstance()
{
    static auto  g_sim = std::unique_ptr<ISwemuSimulator>
        (std::get<ISwemuSimulator*>(createSimulator(ISimulator::Kind::kSwemu)));
    return g_sim.get();
}

void *createXmcSimulator()
{
    return std::get<IXmcSimulator*>
        (createSimulator(ISimulator::Kind::kXmcGraph));
}

void addSnapshotMetaData(std::unordered_map<std::string, std::string> &map_snapBufToQualName)
{
    map_snapBufToQualName["wcon_i9_po0_i8_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i11_po0_i10_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["wcon_i15_po0_i14_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["wcon_i14_po0_i4_pi0_r"] = "mygraph.tempout2.in[0]";
    map_snapBufToQualName["wcon_i6_po0_i0_pi0_r"] = "mygraph.tempout0.in[0]";
    map_snapBufToQualName["wcon_i16_po0_i15_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["wcon_i1_po0_i9_pi0_w"] = "mygraph.tempin0.out[0]";
    map_snapBufToQualName["wcon_i17_po0_i16_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["wcon_i12_po0_i11_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["wcon_i6_po0_i0_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].out[0]";
    map_snapBufToQualName["wcon_i1_po0_i9_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i7_po0_i6_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["wcon_i7_po0_i6_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["wcon_i3_po0_i13_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i13_po0_i12_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["wcon_i8_po0_i7_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["wcon_i9_po0_i8_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["wcon_i12_po0_i11_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["wcon_i16_po0_i15_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["wcon_i11_po0_i10_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["wcon_i3_po0_i13_pi0_w"] = "mygraph.tempin1.out[0]";
    map_snapBufToQualName["wcon_i10_po0_i2_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].out[0]";
    map_snapBufToQualName["wcon_i5_po0_i17_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i8_po0_i7_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["wcon_i17_po0_i16_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i10_po0_i2_pi0_r"] = "mygraph.tempout1.in[0]";
    map_snapBufToQualName["wcon_i15_po0_i14_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["wcon_i13_po0_i12_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i5_po0_i17_pi0_w"] = "mygraph.tempin2.out[0]";
    map_snapBufToQualName["wcon_i14_po0_i4_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].out[0]";
}

}  //end of x86Sim namespace


#include "adf/x86sim/symbolVisibility.h"
#include "adf/x86sim/x86simSwemuIfc.hpp"

