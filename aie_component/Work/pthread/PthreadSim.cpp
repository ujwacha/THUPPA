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
void b22_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint16, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b23_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b24_kernel_wrapper(void *, adf::io_buffer<cint32, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b25_kernel_wrapper(void *, adf::io_buffer<cint16, adf::direction::in, adf::io_buffer_config<>> &__restrict, adf::io_buffer<cint32, adf::direction::out, adf::io_buffer_config<>> &__restrict);
void b26_kernel_wrapper(void *, x86sim::stream_internal *, x86sim::stream_internal *);

////// Class kernel dtor wrapper extern declaration //////
void dtor_Kernel_b22_fftMain(void*);
void dtor_Kernel_b23_fftMain(void*);
void dtor_Kernel_b24_fftMain(void*);
void dtor_Kernel_b25_fftMain(void*);
void dtor_Kernel_b26_fftMain(void*);

////// Class kernel ctor wrapper extern declaration //////
extern void *ctor_ker_i22(void **userParams);
extern void *ctor_ker_i23(void **userParams);
extern void *ctor_ker_i24(void **userParams);
extern void *ctor_ker_i25(void **userParams);
extern void *ctor_ker_i26(void **userParams);
extern void *ctor_ker_i27(void **userParams);
extern void *ctor_ker_i28(void **userParams);
extern void *ctor_ker_i29(void **userParams);
extern void *ctor_ker_i30(void **userParams);
extern void *ctor_ker_i31(void **userParams);
extern void *ctor_ker_i32(void **userParams);
extern void *ctor_ker_i33(void **userParams);
extern void *ctor_ker_i34(void **userParams);
extern void *ctor_ker_i35(void **userParams);
extern void *ctor_ker_i36(void **userParams);
extern void *ctor_ker_i37(void **userParams);
extern void *ctor_ker_i38(void **userParams);
extern void *ctor_ker_i39(void **userParams);
extern void *ctor_ker_i40(void **userParams);
extern void *ctor_ker_i41(void **userParams);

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

class Kernel_b22_fftMain : public IMEKernel
{
public: 
    Kernel_b22_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b22_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b22_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty1 >( output(0) )
        );
    }
};

class Kernel_b23_fftMain : public IMEKernel
{
public: 
    Kernel_b23_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b23_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b23_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

class Kernel_b24_fftMain : public IMEKernel
{
public: 
    Kernel_b24_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b24_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b24_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty0 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

class Kernel_b25_fftMain : public IMEKernel
{
public: 
    Kernel_b25_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b25_fftMain);
    }

protected: 
    virtual void invokeKernel() override
    {
        b25_kernel_wrapper(getUserObject(),
          get_input_buffer< _Ty3 >( input(0) ),
          get_output_buffer< _Ty2 >( output(0) )
        );
    }
};

class Kernel_b26_fftMain : public IMEKernel
{
public: 
    Kernel_b26_fftMain(ISimulator *sim, std::string label)
    : IMEKernel(sim, label)
    {
        setUserObjectDtor(dtor_Kernel_b26_fftMain);
        addUserParam(sizeof(cint16[128]));
        addUserParam(sizeof(cint16[128]));
    }

protected: 
    virtual void invokeKernel() override
    {
        b26_kernel_wrapper(getUserObject(),
          ((IStreamConnector*) input(0)) -> stream(),
          ((IStreamConnector*) output(0)) -> stream()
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

__attribute__ ((noinline)) static void create_wcon_i1_po0_i25_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i1_po0_i25_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i1_po0_i25_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i1_po0_i25_pi0"] = wcon_i1_po0_i25_pi0;
    sim -> addConnectorMetaData(
        {wcon_i1_po0_i25_pi0, "iobuffer", "cint16", "mygraph.tempin0.out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i22_po0_i0_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i22_po0_i0_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i22_po0_i0_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i22_po0_i0_pi0"] = wcon_i22_po0_i0_pi0;
    sim -> addConnectorMetaData(
        {wcon_i22_po0_i0_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout0.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i3_po0_i29_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i3_po0_i29_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i3_po0_i29_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i3_po0_i29_pi0"] = wcon_i3_po0_i29_pi0;
    sim -> addConnectorMetaData(
        {wcon_i3_po0_i29_pi0, "iobuffer", "cint16", "mygraph.tempin1.out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i26_po0_i2_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i26_po0_i2_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i26_po0_i2_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i26_po0_i2_pi0"] = wcon_i26_po0_i2_pi0;
    sim -> addConnectorMetaData(
        {wcon_i26_po0_i2_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout1.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i5_po0_i33_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i5_po0_i33_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i5_po0_i33_pi0", 8192, 0, nullptr, new _Ty3(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i5_po0_i33_pi0"] = wcon_i5_po0_i33_pi0;
    sim -> addConnectorMetaData(
        {wcon_i5_po0_i33_pi0, "iobuffer", "cint16", "mygraph.tempin2.out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i30_po0_i4_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i30_po0_i4_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i30_po0_i4_pi0", 8192, 0, new _Ty1(2048,0, 2048), nullptr, 0, 2);
    map_IConnector["wcon_i30_po0_i4_pi0"] = wcon_i30_po0_i4_pi0;
    sim -> addConnectorMetaData(
        {wcon_i30_po0_i4_pi0, "iobuffer", "cint16", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].out[0]", "mygraph.tempout2.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i7_po0_i34_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i7_po0_i34_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i7_po0_i34_pi0", 128, true, 0);
    map_IConnector["scon_i7_po0_i34_pi0"] = scon_i7_po0_i34_pi0;
    sim -> addConnectorMetaData(
        {scon_i7_po0_i34_pi0, "stream", "cint16", "mygraph.tempin3.out[0]", "mygraph.fft_inst_angle0.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i34_po0_i6_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i34_po0_i6_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i34_po0_i6_pi0", 128, true, 0);
    map_IConnector["scon_i34_po0_i6_pi0"] = scon_i34_po0_i6_pi0;
    sim -> addConnectorMetaData(
        {scon_i34_po0_i6_pi0, "stream", "cint16", "mygraph.fft_inst_angle0.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout3.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i9_po0_i35_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i9_po0_i35_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i9_po0_i35_pi0", 128, true, 0);
    map_IConnector["scon_i9_po0_i35_pi0"] = scon_i9_po0_i35_pi0;
    sim -> addConnectorMetaData(
        {scon_i9_po0_i35_pi0, "stream", "cint16", "mygraph.tempin4.out[0]", "mygraph.fft_inst_angle1.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i35_po0_i8_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i35_po0_i8_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i35_po0_i8_pi0", 128, true, 0);
    map_IConnector["scon_i35_po0_i8_pi0"] = scon_i35_po0_i8_pi0;
    sim -> addConnectorMetaData(
        {scon_i35_po0_i8_pi0, "stream", "cint16", "mygraph.fft_inst_angle1.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout4.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i11_po0_i36_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i11_po0_i36_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i11_po0_i36_pi0", 128, true, 0);
    map_IConnector["scon_i11_po0_i36_pi0"] = scon_i11_po0_i36_pi0;
    sim -> addConnectorMetaData(
        {scon_i11_po0_i36_pi0, "stream", "cint16", "mygraph.tempin5.out[0]", "mygraph.fft_inst_angle2.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i36_po0_i10_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i36_po0_i10_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i36_po0_i10_pi0", 128, true, 0);
    map_IConnector["scon_i36_po0_i10_pi0"] = scon_i36_po0_i10_pi0;
    sim -> addConnectorMetaData(
        {scon_i36_po0_i10_pi0, "stream", "cint16", "mygraph.fft_inst_angle2.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout5.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i13_po0_i37_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i13_po0_i37_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i13_po0_i37_pi0", 128, true, 0);
    map_IConnector["scon_i13_po0_i37_pi0"] = scon_i13_po0_i37_pi0;
    sim -> addConnectorMetaData(
        {scon_i13_po0_i37_pi0, "stream", "cint16", "mygraph.tempin6.out[0]", "mygraph.fft_inst_angle3.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i37_po0_i12_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i37_po0_i12_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i37_po0_i12_pi0", 128, true, 0);
    map_IConnector["scon_i37_po0_i12_pi0"] = scon_i37_po0_i12_pi0;
    sim -> addConnectorMetaData(
        {scon_i37_po0_i12_pi0, "stream", "cint16", "mygraph.fft_inst_angle3.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout6.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i15_po0_i38_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i15_po0_i38_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i15_po0_i38_pi0", 128, true, 0);
    map_IConnector["scon_i15_po0_i38_pi0"] = scon_i15_po0_i38_pi0;
    sim -> addConnectorMetaData(
        {scon_i15_po0_i38_pi0, "stream", "cint16", "mygraph.tempin7.out[0]", "mygraph.fft_inst_angle4.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i38_po0_i14_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i38_po0_i14_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i38_po0_i14_pi0", 128, true, 0);
    map_IConnector["scon_i38_po0_i14_pi0"] = scon_i38_po0_i14_pi0;
    sim -> addConnectorMetaData(
        {scon_i38_po0_i14_pi0, "stream", "cint16", "mygraph.fft_inst_angle4.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout7.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i17_po0_i39_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i17_po0_i39_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i17_po0_i39_pi0", 128, true, 0);
    map_IConnector["scon_i17_po0_i39_pi0"] = scon_i17_po0_i39_pi0;
    sim -> addConnectorMetaData(
        {scon_i17_po0_i39_pi0, "stream", "cint16", "mygraph.tempin8.out[0]", "mygraph.fft_inst_angle5.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i39_po0_i16_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i39_po0_i16_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i39_po0_i16_pi0", 128, true, 0);
    map_IConnector["scon_i39_po0_i16_pi0"] = scon_i39_po0_i16_pi0;
    sim -> addConnectorMetaData(
        {scon_i39_po0_i16_pi0, "stream", "cint16", "mygraph.fft_inst_angle5.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout8.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i19_po0_i40_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i19_po0_i40_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i19_po0_i40_pi0", 128, true, 0);
    map_IConnector["scon_i19_po0_i40_pi0"] = scon_i19_po0_i40_pi0;
    sim -> addConnectorMetaData(
        {scon_i19_po0_i40_pi0, "stream", "cint16", "mygraph.tempin9.out[0]", "mygraph.fft_inst_angle6.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i40_po0_i18_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i40_po0_i18_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i40_po0_i18_pi0", 128, true, 0);
    map_IConnector["scon_i40_po0_i18_pi0"] = scon_i40_po0_i18_pi0;
    sim -> addConnectorMetaData(
        {scon_i40_po0_i18_pi0, "stream", "cint16", "mygraph.fft_inst_angle6.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout9.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i21_po0_i41_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i21_po0_i41_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i21_po0_i41_pi0", 128, true, 0);
    map_IConnector["scon_i21_po0_i41_pi0"] = scon_i21_po0_i41_pi0;
    sim -> addConnectorMetaData(
        {scon_i21_po0_i41_pi0, "stream", "cint16", "mygraph.tempin10.out[0]", "mygraph.fft_inst_angle7.FFTstrproc.m_fftKernels[0].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_scon_i41_po0_i20_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IStreamConnector *scon_i41_po0_i20_pi0
        = ConnectorFactory::streamConnector(sim, "scon_i41_po0_i20_pi0", 128, true, 0);
    map_IConnector["scon_i41_po0_i20_pi0"] = scon_i41_po0_i20_pi0;
    sim -> addConnectorMetaData(
        {scon_i41_po0_i20_pi0, "stream", "cint16", "mygraph.fft_inst_angle7.FFTstrproc.m_fftKernels[0].out[0]", "mygraph.tempout10.in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i25_po0_i24_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i25_po0_i24_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i25_po0_i24_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i25_po0_i24_pi0"] = wcon_i25_po0_i24_pi0;
    sim -> addConnectorMetaData(
        {wcon_i25_po0_i24_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i24_po0_i23_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i24_po0_i23_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i24_po0_i23_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i24_po0_i23_pi0"] = wcon_i24_po0_i23_pi0;
    sim -> addConnectorMetaData(
        {wcon_i24_po0_i23_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i23_po0_i22_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i23_po0_i22_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i23_po0_i22_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i23_po0_i22_pi0"] = wcon_i23_po0_i22_pi0;
    sim -> addConnectorMetaData(
        {wcon_i23_po0_i22_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i29_po0_i28_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i29_po0_i28_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i29_po0_i28_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i29_po0_i28_pi0"] = wcon_i29_po0_i28_pi0;
    sim -> addConnectorMetaData(
        {wcon_i29_po0_i28_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i28_po0_i27_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i28_po0_i27_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i28_po0_i27_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i28_po0_i27_pi0"] = wcon_i28_po0_i27_pi0;
    sim -> addConnectorMetaData(
        {wcon_i28_po0_i27_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i27_po0_i26_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i27_po0_i26_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i27_po0_i26_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i27_po0_i26_pi0"] = wcon_i27_po0_i26_pi0;
    sim -> addConnectorMetaData(
        {wcon_i27_po0_i26_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i33_po0_i32_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i33_po0_i32_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i33_po0_i32_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i33_po0_i32_pi0"] = wcon_i33_po0_i32_pi0;
    sim -> addConnectorMetaData(
        {wcon_i33_po0_i32_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i32_po0_i31_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i32_po0_i31_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i32_po0_i31_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i32_po0_i31_pi0"] = wcon_i32_po0_i31_pi0;
    sim -> addConnectorMetaData(
        {wcon_i32_po0_i31_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void create_wcon_i31_po0_i30_pi0(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    IWindowConnector *wcon_i31_po0_i30_pi0
        = ConnectorFactory::windowConnector(sim, "wcon_i31_po0_i30_pi0", 16384, 0, new _Ty2(2048,0, 2048), new _Ty0(2048,0, 2048), 0, 2);
    map_IConnector["wcon_i31_po0_i30_pi0"] = wcon_i31_po0_i30_pi0;
    sim -> addConnectorMetaData(
        {wcon_i31_po0_i30_pi0, "iobuffer", "cint32", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].out[0]", "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].in[0]", "out", "in"});
}

__attribute__ ((noinline)) static void createConnectors(ISimulator *sim, IXmcSimulator *xmcSim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, void*> &map_void)
{
    create_wcon_i1_po0_i25_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i22_po0_i0_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i3_po0_i29_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i26_po0_i2_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i5_po0_i33_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i30_po0_i4_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i7_po0_i34_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i34_po0_i6_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i9_po0_i35_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i35_po0_i8_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i11_po0_i36_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i36_po0_i10_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i13_po0_i37_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i37_po0_i12_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i15_po0_i38_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i38_po0_i14_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i17_po0_i39_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i39_po0_i16_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i19_po0_i40_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i40_po0_i18_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i21_po0_i41_pi0(sim, xmcSim, map_IConnector, map_void);
    create_scon_i41_po0_i20_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i25_po0_i24_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i24_po0_i23_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i23_po0_i22_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i29_po0_i28_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i28_po0_i27_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i27_po0_i26_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i33_po0_i32_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i32_po0_i31_pi0(sim, xmcSim, map_IConnector, map_void);
    create_wcon_i31_po0_i30_pi0(sim, xmcSim, map_IConnector, map_void);
}

__attribute__ ((noinline)) static void create_ker_i22(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b22_fftMain *ker_i22
        = new Kernel_b22_fftMain(sim, "ker_i22");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i22);
    ker_i22 -> addInput(map_IConnector["wcon_i23_po0_i22_pi0"]);
    ker_i22 -> addOutput(map_IConnector["wcon_i22_po0_i0_pi0"]);
    ker_i22 -> setUserObjectCtor(ctor_ker_i22);
    sim -> addNodeMetaData({ker_i22, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i22_po0_i0_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i23_po0_i22_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i23(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b23_fftMain *ker_i23
        = new Kernel_b23_fftMain(sim, "ker_i23");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i23);
    ker_i23 -> addInput(map_IConnector["wcon_i24_po0_i23_pi0"]);
    ker_i23 -> addOutput(map_IConnector["wcon_i23_po0_i22_pi0"]);
    ker_i23 -> setUserObjectCtor(ctor_ker_i23);
    sim -> addNodeMetaData({ker_i23, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i23_po0_i22_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i24_po0_i23_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i24(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b24_fftMain *ker_i24
        = new Kernel_b24_fftMain(sim, "ker_i24");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i24);
    ker_i24 -> addInput(map_IConnector["wcon_i25_po0_i24_pi0"]);
    ker_i24 -> addOutput(map_IConnector["wcon_i24_po0_i23_pi0"]);
    ker_i24 -> setUserObjectCtor(ctor_ker_i24);
    sim -> addNodeMetaData({ker_i24, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i24_po0_i23_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i25_po0_i24_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i25(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b25_fftMain *ker_i25
        = new Kernel_b25_fftMain(sim, "ker_i25");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i25);
    ker_i25 -> addInput(map_IConnector["wcon_i1_po0_i25_pi0"]);
    ker_i25 -> addOutput(map_IConnector["wcon_i25_po0_i24_pi0"]);
    ker_i25 -> setUserObjectCtor(ctor_ker_i25);
    sim -> addNodeMetaData({ker_i25, "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i1_po0_i25_pi0"], {"in[0]"}}
        , {map_IConnector["wcon_i25_po0_i24_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i26(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b22_fftMain *ker_i26
        = new Kernel_b22_fftMain(sim, "ker_i26");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i26);
    ker_i26 -> addInput(map_IConnector["wcon_i27_po0_i26_pi0"]);
    ker_i26 -> addOutput(map_IConnector["wcon_i26_po0_i2_pi0"]);
    ker_i26 -> setUserObjectCtor(ctor_ker_i26);
    sim -> addNodeMetaData({ker_i26, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i26_po0_i2_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i27_po0_i26_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i27(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b23_fftMain *ker_i27
        = new Kernel_b23_fftMain(sim, "ker_i27");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i27);
    ker_i27 -> addInput(map_IConnector["wcon_i28_po0_i27_pi0"]);
    ker_i27 -> addOutput(map_IConnector["wcon_i27_po0_i26_pi0"]);
    ker_i27 -> setUserObjectCtor(ctor_ker_i27);
    sim -> addNodeMetaData({ker_i27, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i27_po0_i26_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i28_po0_i27_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i28(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b24_fftMain *ker_i28
        = new Kernel_b24_fftMain(sim, "ker_i28");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i28);
    ker_i28 -> addInput(map_IConnector["wcon_i29_po0_i28_pi0"]);
    ker_i28 -> addOutput(map_IConnector["wcon_i28_po0_i27_pi0"]);
    ker_i28 -> setUserObjectCtor(ctor_ker_i28);
    sim -> addNodeMetaData({ker_i28, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i28_po0_i27_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i29_po0_i28_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i29(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b25_fftMain *ker_i29
        = new Kernel_b25_fftMain(sim, "ker_i29");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i29);
    ker_i29 -> addInput(map_IConnector["wcon_i3_po0_i29_pi0"]);
    ker_i29 -> addOutput(map_IConnector["wcon_i29_po0_i28_pi0"]);
    ker_i29 -> setUserObjectCtor(ctor_ker_i29);
    sim -> addNodeMetaData({ker_i29, "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i29_po0_i28_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i3_po0_i29_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i30(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b22_fftMain *ker_i30
        = new Kernel_b22_fftMain(sim, "ker_i30");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i30);
    ker_i30 -> addInput(map_IConnector["wcon_i31_po0_i30_pi0"]);
    ker_i30 -> addOutput(map_IConnector["wcon_i30_po0_i4_pi0"]);
    ker_i30 -> setUserObjectCtor(ctor_ker_i30);
    sim -> addNodeMetaData({ker_i30, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3]", -1, {
        {map_IConnector["wcon_i30_po0_i4_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i31_po0_i30_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i31(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b23_fftMain *ker_i31
        = new Kernel_b23_fftMain(sim, "ker_i31");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i31);
    ker_i31 -> addInput(map_IConnector["wcon_i32_po0_i31_pi0"]);
    ker_i31 -> addOutput(map_IConnector["wcon_i31_po0_i30_pi0"]);
    ker_i31 -> setUserObjectCtor(ctor_ker_i31);
    sim -> addNodeMetaData({ker_i31, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2]", -1, {
        {map_IConnector["wcon_i31_po0_i30_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i32_po0_i31_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i32(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b24_fftMain *ker_i32
        = new Kernel_b24_fftMain(sim, "ker_i32");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i32);
    ker_i32 -> addInput(map_IConnector["wcon_i33_po0_i32_pi0"]);
    ker_i32 -> addOutput(map_IConnector["wcon_i32_po0_i31_pi0"]);
    ker_i32 -> setUserObjectCtor(ctor_ker_i32);
    sim -> addNodeMetaData({ker_i32, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1]", -1, {
        {map_IConnector["wcon_i32_po0_i31_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i33_po0_i32_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i33(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b25_fftMain *ker_i33
        = new Kernel_b25_fftMain(sim, "ker_i33");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i33);
    ker_i33 -> addInput(map_IConnector["wcon_i5_po0_i33_pi0"]);
    ker_i33 -> addOutput(map_IConnector["wcon_i33_po0_i32_pi0"]);
    ker_i33 -> setUserObjectCtor(ctor_ker_i33);
    sim -> addNodeMetaData({ker_i33, "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0]", -1, {
        {map_IConnector["wcon_i33_po0_i32_pi0"], {"out[0]"}}
        , {map_IConnector["wcon_i5_po0_i33_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i34(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i34
        = new Kernel_b26_fftMain(sim, "ker_i34");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i34);
    ker_i34 -> addInput(map_IConnector["scon_i7_po0_i34_pi0"]);
    ker_i34 -> addOutput(map_IConnector["scon_i34_po0_i6_pi0"]);
    ker_i34 -> setUserObjectCtor(ctor_ker_i34);
    sim -> addNodeMetaData({ker_i34, "mygraph.fft_inst_angle0.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i34_po0_i6_pi0"], {"out[0]"}}
        , {map_IConnector["scon_i7_po0_i34_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i35(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i35
        = new Kernel_b26_fftMain(sim, "ker_i35");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i35);
    ker_i35 -> addInput(map_IConnector["scon_i9_po0_i35_pi0"]);
    ker_i35 -> addOutput(map_IConnector["scon_i35_po0_i8_pi0"]);
    ker_i35 -> setUserObjectCtor(ctor_ker_i35);
    sim -> addNodeMetaData({ker_i35, "mygraph.fft_inst_angle1.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i35_po0_i8_pi0"], {"out[0]"}}
        , {map_IConnector["scon_i9_po0_i35_pi0"], {"in[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i36(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i36
        = new Kernel_b26_fftMain(sim, "ker_i36");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i36);
    ker_i36 -> addInput(map_IConnector["scon_i11_po0_i36_pi0"]);
    ker_i36 -> addOutput(map_IConnector["scon_i36_po0_i10_pi0"]);
    ker_i36 -> setUserObjectCtor(ctor_ker_i36);
    sim -> addNodeMetaData({ker_i36, "mygraph.fft_inst_angle2.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i11_po0_i36_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i36_po0_i10_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i37(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i37
        = new Kernel_b26_fftMain(sim, "ker_i37");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i37);
    ker_i37 -> addInput(map_IConnector["scon_i13_po0_i37_pi0"]);
    ker_i37 -> addOutput(map_IConnector["scon_i37_po0_i12_pi0"]);
    ker_i37 -> setUserObjectCtor(ctor_ker_i37);
    sim -> addNodeMetaData({ker_i37, "mygraph.fft_inst_angle3.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i13_po0_i37_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i37_po0_i12_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i38(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i38
        = new Kernel_b26_fftMain(sim, "ker_i38");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i38);
    ker_i38 -> addInput(map_IConnector["scon_i15_po0_i38_pi0"]);
    ker_i38 -> addOutput(map_IConnector["scon_i38_po0_i14_pi0"]);
    ker_i38 -> setUserObjectCtor(ctor_ker_i38);
    sim -> addNodeMetaData({ker_i38, "mygraph.fft_inst_angle4.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i15_po0_i38_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i38_po0_i14_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i39(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i39
        = new Kernel_b26_fftMain(sim, "ker_i39");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i39);
    ker_i39 -> addInput(map_IConnector["scon_i17_po0_i39_pi0"]);
    ker_i39 -> addOutput(map_IConnector["scon_i39_po0_i16_pi0"]);
    ker_i39 -> setUserObjectCtor(ctor_ker_i39);
    sim -> addNodeMetaData({ker_i39, "mygraph.fft_inst_angle5.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i17_po0_i39_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i39_po0_i16_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i40(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i40
        = new Kernel_b26_fftMain(sim, "ker_i40");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i40);
    ker_i40 -> addInput(map_IConnector["scon_i19_po0_i40_pi0"]);
    ker_i40 -> addOutput(map_IConnector["scon_i40_po0_i18_pi0"]);
    ker_i40 -> setUserObjectCtor(ctor_ker_i40);
    sim -> addNodeMetaData({ker_i40, "mygraph.fft_inst_angle6.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i19_po0_i40_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i40_po0_i18_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void create_ker_i41(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    Kernel_b26_fftMain *ker_i41
        = new Kernel_b26_fftMain(sim, "ker_i41");
    map_DFGraph["gr_mygraph"] -> addKernel(ker_i41);
    ker_i41 -> addInput(map_IConnector["scon_i21_po0_i41_pi0"]);
    ker_i41 -> addOutput(map_IConnector["scon_i41_po0_i20_pi0"]);
    ker_i41 -> setUserObjectCtor(ctor_ker_i41);
    sim -> addNodeMetaData({ker_i41, "mygraph.fft_inst_angle7.FFTstrproc.m_fftKernels[0]", -1, {
        {map_IConnector["scon_i21_po0_i41_pi0"], {"in[0]"}}
        , {map_IConnector["scon_i41_po0_i20_pi0"], {"out[0]"}}
    }});

}

__attribute__ ((noinline)) static void createKernels(ISimulator *sim, std::unordered_map<const char*, IConnector*> &map_IConnector, std::unordered_map<const char*, DFGraph*> &map_DFGraph, std::unordered_map<const char*, void*> &map_void)
{
    create_ker_i22(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i23(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i24(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i25(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i26(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i27(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i28(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i29(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i30(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i31(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i32(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i33(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i34(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i35(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i36(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i37(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i38(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i39(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i40(sim, map_IConnector, map_DFGraph, map_void);
    create_ker_i41(sim, map_IConnector, map_DFGraph, map_void);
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
        platformOut_i0 -> addInput(map_IConnector["wcon_i22_po0_i0_pi0"]);

        INode *platformIn_i1
            = NodeFactory::fileReader
            (sim, "platformIn_i1",
            simConfig._inputDir + "/data/temp_input0.txt", 
            false, CINT16, 16, false);
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i25_pi0"]);

        INode *platformOut_i2
            = NodeFactory::fileWriter
            (sim, "platformOut_i2",
            simConfig._outputDir + "/data/temp_output1.txt", 
            false, CINT16, 16, false);
        platformOut_i2 -> addInput(map_IConnector["wcon_i26_po0_i2_pi0"]);

        INode *platformIn_i3
            = NodeFactory::fileReader
            (sim, "platformIn_i3",
            simConfig._inputDir + "/data/temp_input1.txt", 
            false, CINT16, 16, false);
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i29_pi0"]);

        INode *platformOut_i4
            = NodeFactory::fileWriter
            (sim, "platformOut_i4",
            simConfig._outputDir + "/data/temp_output2.txt", 
            false, CINT16, 16, false);
        platformOut_i4 -> addInput(map_IConnector["wcon_i30_po0_i4_pi0"]);

        INode *platformIn_i5
            = NodeFactory::fileReader
            (sim, "platformIn_i5",
            simConfig._inputDir + "/data/temp_input2.txt", 
            false, CINT16, 16, false);
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i33_pi0"]);

        INode *platformOut_i6
            = NodeFactory::fileWriter
            (sim, "platformOut_i6",
            simConfig._outputDir + "/data/temp_output3.txt", 
            false, CINT16, 16, false);
        platformOut_i6 -> addInput(map_IConnector["scon_i34_po0_i6_pi0"]);

        INode *platformIn_i7
            = NodeFactory::fileReader
            (sim, "platformIn_i7",
            simConfig._inputDir + "/data/temp_input3.txt", 
            false, CINT16, 16, false);
        platformIn_i7 -> addOutput(map_IConnector["scon_i7_po0_i34_pi0"]);

        INode *platformOut_i8
            = NodeFactory::fileWriter
            (sim, "platformOut_i8",
            simConfig._outputDir + "/data/temp_output4.txt", 
            false, CINT16, 16, false);
        platformOut_i8 -> addInput(map_IConnector["scon_i35_po0_i8_pi0"]);

        INode *platformIn_i9
            = NodeFactory::fileReader
            (sim, "platformIn_i9",
            simConfig._inputDir + "/data/temp_input4.txt", 
            false, CINT16, 16, false);
        platformIn_i9 -> addOutput(map_IConnector["scon_i9_po0_i35_pi0"]);

        INode *platformOut_i10
            = NodeFactory::fileWriter
            (sim, "platformOut_i10",
            simConfig._outputDir + "/data/temp_output5.txt", 
            false, CINT16, 16, false);
        platformOut_i10 -> addInput(map_IConnector["scon_i36_po0_i10_pi0"]);

        INode *platformIn_i11
            = NodeFactory::fileReader
            (sim, "platformIn_i11",
            simConfig._inputDir + "/data/temp_input5.txt", 
            false, CINT16, 16, false);
        platformIn_i11 -> addOutput(map_IConnector["scon_i11_po0_i36_pi0"]);

        INode *platformOut_i12
            = NodeFactory::fileWriter
            (sim, "platformOut_i12",
            simConfig._outputDir + "/data/temp_output6.txt", 
            false, CINT16, 16, false);
        platformOut_i12 -> addInput(map_IConnector["scon_i37_po0_i12_pi0"]);

        INode *platformIn_i13
            = NodeFactory::fileReader
            (sim, "platformIn_i13",
            simConfig._inputDir + "/data/temp_input6.txt", 
            false, CINT16, 16, false);
        platformIn_i13 -> addOutput(map_IConnector["scon_i13_po0_i37_pi0"]);

        INode *platformOut_i14
            = NodeFactory::fileWriter
            (sim, "platformOut_i14",
            simConfig._outputDir + "/data/temp_output7.txt", 
            false, CINT16, 16, false);
        platformOut_i14 -> addInput(map_IConnector["scon_i38_po0_i14_pi0"]);

        INode *platformIn_i15
            = NodeFactory::fileReader
            (sim, "platformIn_i15",
            simConfig._inputDir + "/data/temp_input7.txt", 
            false, CINT16, 16, false);
        platformIn_i15 -> addOutput(map_IConnector["scon_i15_po0_i38_pi0"]);

        INode *platformOut_i16
            = NodeFactory::fileWriter
            (sim, "platformOut_i16",
            simConfig._outputDir + "/data/temp_output8.txt", 
            false, CINT16, 16, false);
        platformOut_i16 -> addInput(map_IConnector["scon_i39_po0_i16_pi0"]);

        INode *platformIn_i17
            = NodeFactory::fileReader
            (sim, "platformIn_i17",
            simConfig._inputDir + "/data/temp_input8.txt", 
            false, CINT16, 16, false);
        platformIn_i17 -> addOutput(map_IConnector["scon_i17_po0_i39_pi0"]);

        INode *platformOut_i18
            = NodeFactory::fileWriter
            (sim, "platformOut_i18",
            simConfig._outputDir + "/data/temp_output9.txt", 
            false, CINT16, 16, false);
        platformOut_i18 -> addInput(map_IConnector["scon_i40_po0_i18_pi0"]);

        INode *platformIn_i19
            = NodeFactory::fileReader
            (sim, "platformIn_i19",
            simConfig._inputDir + "/data/temp_input9.txt", 
            false, CINT16, 16, false);
        platformIn_i19 -> addOutput(map_IConnector["scon_i19_po0_i40_pi0"]);

        INode *platformOut_i20
            = NodeFactory::fileWriter
            (sim, "platformOut_i20",
            simConfig._outputDir + "/data/temp_output10.txt", 
            false, CINT16, 16, false);
        platformOut_i20 -> addInput(map_IConnector["scon_i41_po0_i20_pi0"]);

        INode *platformIn_i21
            = NodeFactory::fileReader
            (sim, "platformIn_i21",
            simConfig._inputDir + "/data/temp_input10.txt", 
            false, CINT16, 16, false);
        platformIn_i21 -> addOutput(map_IConnector["scon_i21_po0_i41_pi0"]);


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
        platformOut_i0 -> addInput(map_IConnector["wcon_i22_po0_i0_pi0"]);

        IPlatformStreamNode *platformIn_i1
            = NodeFactory::streamReader(sim, "platformIn_i1", false);
        swemuSim->registerHlsStreamNode(platformIn_i1, "mygraph_tempin0");
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i25_pi0"]);

        IPlatformStreamNode *platformOut_i2
            = NodeFactory::streamWriter(sim, "platformOut_i2", false);
        swemuSim->registerHlsStreamNode(platformOut_i2, "mygraph_tempout1");
        platformOut_i2 -> addInput(map_IConnector["wcon_i26_po0_i2_pi0"]);

        IPlatformStreamNode *platformIn_i3
            = NodeFactory::streamReader(sim, "platformIn_i3", false);
        swemuSim->registerHlsStreamNode(platformIn_i3, "mygraph_tempin1");
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i29_pi0"]);

        IPlatformStreamNode *platformOut_i4
            = NodeFactory::streamWriter(sim, "platformOut_i4", false);
        swemuSim->registerHlsStreamNode(platformOut_i4, "mygraph_tempout2");
        platformOut_i4 -> addInput(map_IConnector["wcon_i30_po0_i4_pi0"]);

        IPlatformStreamNode *platformIn_i5
            = NodeFactory::streamReader(sim, "platformIn_i5", false);
        swemuSim->registerHlsStreamNode(platformIn_i5, "mygraph_tempin2");
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i33_pi0"]);

        IPlatformStreamNode *platformOut_i6
            = NodeFactory::streamWriter(sim, "platformOut_i6", false);
        swemuSim->registerHlsStreamNode(platformOut_i6, "mygraph_tempout3");
        platformOut_i6 -> addInput(map_IConnector["scon_i34_po0_i6_pi0"]);

        IPlatformStreamNode *platformIn_i7
            = NodeFactory::streamReader(sim, "platformIn_i7", false);
        swemuSim->registerHlsStreamNode(platformIn_i7, "mygraph_tempin3");
        platformIn_i7 -> addOutput(map_IConnector["scon_i7_po0_i34_pi0"]);

        IPlatformStreamNode *platformOut_i8
            = NodeFactory::streamWriter(sim, "platformOut_i8", false);
        swemuSim->registerHlsStreamNode(platformOut_i8, "mygraph_tempout4");
        platformOut_i8 -> addInput(map_IConnector["scon_i35_po0_i8_pi0"]);

        IPlatformStreamNode *platformIn_i9
            = NodeFactory::streamReader(sim, "platformIn_i9", false);
        swemuSim->registerHlsStreamNode(platformIn_i9, "mygraph_tempin4");
        platformIn_i9 -> addOutput(map_IConnector["scon_i9_po0_i35_pi0"]);

        IPlatformStreamNode *platformOut_i10
            = NodeFactory::streamWriter(sim, "platformOut_i10", false);
        swemuSim->registerHlsStreamNode(platformOut_i10, "mygraph_tempout5");
        platformOut_i10 -> addInput(map_IConnector["scon_i36_po0_i10_pi0"]);

        IPlatformStreamNode *platformIn_i11
            = NodeFactory::streamReader(sim, "platformIn_i11", false);
        swemuSim->registerHlsStreamNode(platformIn_i11, "mygraph_tempin5");
        platformIn_i11 -> addOutput(map_IConnector["scon_i11_po0_i36_pi0"]);

        IPlatformStreamNode *platformOut_i12
            = NodeFactory::streamWriter(sim, "platformOut_i12", false);
        swemuSim->registerHlsStreamNode(platformOut_i12, "mygraph_tempout6");
        platformOut_i12 -> addInput(map_IConnector["scon_i37_po0_i12_pi0"]);

        IPlatformStreamNode *platformIn_i13
            = NodeFactory::streamReader(sim, "platformIn_i13", false);
        swemuSim->registerHlsStreamNode(platformIn_i13, "mygraph_tempin6");
        platformIn_i13 -> addOutput(map_IConnector["scon_i13_po0_i37_pi0"]);

        IPlatformStreamNode *platformOut_i14
            = NodeFactory::streamWriter(sim, "platformOut_i14", false);
        swemuSim->registerHlsStreamNode(platformOut_i14, "mygraph_tempout7");
        platformOut_i14 -> addInput(map_IConnector["scon_i38_po0_i14_pi0"]);

        IPlatformStreamNode *platformIn_i15
            = NodeFactory::streamReader(sim, "platformIn_i15", false);
        swemuSim->registerHlsStreamNode(platformIn_i15, "mygraph_tempin7");
        platformIn_i15 -> addOutput(map_IConnector["scon_i15_po0_i38_pi0"]);

        IPlatformStreamNode *platformOut_i16
            = NodeFactory::streamWriter(sim, "platformOut_i16", false);
        swemuSim->registerHlsStreamNode(platformOut_i16, "mygraph_tempout8");
        platformOut_i16 -> addInput(map_IConnector["scon_i39_po0_i16_pi0"]);

        IPlatformStreamNode *platformIn_i17
            = NodeFactory::streamReader(sim, "platformIn_i17", false);
        swemuSim->registerHlsStreamNode(platformIn_i17, "mygraph_tempin8");
        platformIn_i17 -> addOutput(map_IConnector["scon_i17_po0_i39_pi0"]);

        IPlatformStreamNode *platformOut_i18
            = NodeFactory::streamWriter(sim, "platformOut_i18", false);
        swemuSim->registerHlsStreamNode(platformOut_i18, "mygraph_tempout9");
        platformOut_i18 -> addInput(map_IConnector["scon_i40_po0_i18_pi0"]);

        IPlatformStreamNode *platformIn_i19
            = NodeFactory::streamReader(sim, "platformIn_i19", false);
        swemuSim->registerHlsStreamNode(platformIn_i19, "mygraph_tempin9");
        platformIn_i19 -> addOutput(map_IConnector["scon_i19_po0_i40_pi0"]);

        IPlatformStreamNode *platformOut_i20
            = NodeFactory::streamWriter(sim, "platformOut_i20", false);
        swemuSim->registerHlsStreamNode(platformOut_i20, "mygraph_tempout10");
        platformOut_i20 -> addInput(map_IConnector["scon_i41_po0_i20_pi0"]);

        IPlatformStreamNode *platformIn_i21
            = NodeFactory::streamReader(sim, "platformIn_i21", false);
        swemuSim->registerHlsStreamNode(platformIn_i21, "mygraph_tempin10");
        platformIn_i21 -> addOutput(map_IConnector["scon_i21_po0_i41_pi0"]);

        swemuSim->registerStreamHelperMakeFunc(StreamHelperBase::make);
    }
    if (xmcSim)
    {
        IPlatformBuffer * bufplatformOut_i0
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i0", 32768);
        INode *platformOut_i0
            = NodeFactory::bufferWriter(sim, "platformOut_i0", bufplatformOut_i0, 4, 16);
        platformOut_i0 -> addInput(map_IConnector["wcon_i22_po0_i0_pi0"]);

        IPlatformBuffer * bufplatformIn_i1
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i1", 32768);
        INode *platformIn_i1
            = NodeFactory::bufferReader(sim, "platformIn_i1", bufplatformIn_i1, 4, 16);
        platformIn_i1 -> addOutput(map_IConnector["wcon_i1_po0_i25_pi0"]);

        IPlatformBuffer * bufplatformOut_i2
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i2", 32768);
        INode *platformOut_i2
            = NodeFactory::bufferWriter(sim, "platformOut_i2", bufplatformOut_i2, 4, 16);
        platformOut_i2 -> addInput(map_IConnector["wcon_i26_po0_i2_pi0"]);

        IPlatformBuffer * bufplatformIn_i3
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i3", 32768);
        INode *platformIn_i3
            = NodeFactory::bufferReader(sim, "platformIn_i3", bufplatformIn_i3, 4, 16);
        platformIn_i3 -> addOutput(map_IConnector["wcon_i3_po0_i29_pi0"]);

        IPlatformBuffer * bufplatformOut_i4
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i4", 32768);
        INode *platformOut_i4
            = NodeFactory::bufferWriter(sim, "platformOut_i4", bufplatformOut_i4, 4, 16);
        platformOut_i4 -> addInput(map_IConnector["wcon_i30_po0_i4_pi0"]);

        IPlatformBuffer * bufplatformIn_i5
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i5", 32768);
        INode *platformIn_i5
            = NodeFactory::bufferReader(sim, "platformIn_i5", bufplatformIn_i5, 4, 16);
        platformIn_i5 -> addOutput(map_IConnector["wcon_i5_po0_i33_pi0"]);

        IPlatformBuffer * bufplatformOut_i6
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i6", 32768);
        INode *platformOut_i6
            = NodeFactory::bufferWriter(sim, "platformOut_i6", bufplatformOut_i6, 4, 16);
        platformOut_i6 -> addInput(map_IConnector["scon_i34_po0_i6_pi0"]);

        IPlatformBuffer * bufplatformIn_i7
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i7", 32768);
        INode *platformIn_i7
            = NodeFactory::bufferReader(sim, "platformIn_i7", bufplatformIn_i7, 4, 16);
        platformIn_i7 -> addOutput(map_IConnector["scon_i7_po0_i34_pi0"]);

        IPlatformBuffer * bufplatformOut_i8
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i8", 32768);
        INode *platformOut_i8
            = NodeFactory::bufferWriter(sim, "platformOut_i8", bufplatformOut_i8, 4, 16);
        platformOut_i8 -> addInput(map_IConnector["scon_i35_po0_i8_pi0"]);

        IPlatformBuffer * bufplatformIn_i9
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i9", 32768);
        INode *platformIn_i9
            = NodeFactory::bufferReader(sim, "platformIn_i9", bufplatformIn_i9, 4, 16);
        platformIn_i9 -> addOutput(map_IConnector["scon_i9_po0_i35_pi0"]);

        IPlatformBuffer * bufplatformOut_i10
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i10", 32768);
        INode *platformOut_i10
            = NodeFactory::bufferWriter(sim, "platformOut_i10", bufplatformOut_i10, 4, 16);
        platformOut_i10 -> addInput(map_IConnector["scon_i36_po0_i10_pi0"]);

        IPlatformBuffer * bufplatformIn_i11
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i11", 32768);
        INode *platformIn_i11
            = NodeFactory::bufferReader(sim, "platformIn_i11", bufplatformIn_i11, 4, 16);
        platformIn_i11 -> addOutput(map_IConnector["scon_i11_po0_i36_pi0"]);

        IPlatformBuffer * bufplatformOut_i12
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i12", 32768);
        INode *platformOut_i12
            = NodeFactory::bufferWriter(sim, "platformOut_i12", bufplatformOut_i12, 4, 16);
        platformOut_i12 -> addInput(map_IConnector["scon_i37_po0_i12_pi0"]);

        IPlatformBuffer * bufplatformIn_i13
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i13", 32768);
        INode *platformIn_i13
            = NodeFactory::bufferReader(sim, "platformIn_i13", bufplatformIn_i13, 4, 16);
        platformIn_i13 -> addOutput(map_IConnector["scon_i13_po0_i37_pi0"]);

        IPlatformBuffer * bufplatformOut_i14
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i14", 32768);
        INode *platformOut_i14
            = NodeFactory::bufferWriter(sim, "platformOut_i14", bufplatformOut_i14, 4, 16);
        platformOut_i14 -> addInput(map_IConnector["scon_i38_po0_i14_pi0"]);

        IPlatformBuffer * bufplatformIn_i15
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i15", 32768);
        INode *platformIn_i15
            = NodeFactory::bufferReader(sim, "platformIn_i15", bufplatformIn_i15, 4, 16);
        platformIn_i15 -> addOutput(map_IConnector["scon_i15_po0_i38_pi0"]);

        IPlatformBuffer * bufplatformOut_i16
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i16", 32768);
        INode *platformOut_i16
            = NodeFactory::bufferWriter(sim, "platformOut_i16", bufplatformOut_i16, 4, 16);
        platformOut_i16 -> addInput(map_IConnector["scon_i39_po0_i16_pi0"]);

        IPlatformBuffer * bufplatformIn_i17
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i17", 32768);
        INode *platformIn_i17
            = NodeFactory::bufferReader(sim, "platformIn_i17", bufplatformIn_i17, 4, 16);
        platformIn_i17 -> addOutput(map_IConnector["scon_i17_po0_i39_pi0"]);

        IPlatformBuffer * bufplatformOut_i18
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i18", 32768);
        INode *platformOut_i18
            = NodeFactory::bufferWriter(sim, "platformOut_i18", bufplatformOut_i18, 4, 16);
        platformOut_i18 -> addInput(map_IConnector["scon_i40_po0_i18_pi0"]);

        IPlatformBuffer * bufplatformIn_i19
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i19", 32768);
        INode *platformIn_i19
            = NodeFactory::bufferReader(sim, "platformIn_i19", bufplatformIn_i19, 4, 16);
        platformIn_i19 -> addOutput(map_IConnector["scon_i19_po0_i40_pi0"]);

        IPlatformBuffer * bufplatformOut_i20
            = PlatformBufferFactory::outputBuffer(sim, "bufplatformOut_i20", 32768);
        INode *platformOut_i20
            = NodeFactory::bufferWriter(sim, "platformOut_i20", bufplatformOut_i20, 4, 16);
        platformOut_i20 -> addInput(map_IConnector["scon_i41_po0_i20_pi0"]);

        IPlatformBuffer * bufplatformIn_i21
            = PlatformBufferFactory::inputBuffer(sim, "bufplatformIn_i21", 32768);
        INode *platformIn_i21
            = NodeFactory::bufferReader(sim, "platformIn_i21", bufplatformIn_i21, 4, 16);
        platformIn_i21 -> addOutput(map_IConnector["scon_i21_po0_i41_pi0"]);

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
    map_snapBufToQualName["scon_i41_po0_i20_pi0_r"] = "mygraph.tempout10.in[0]";
    map_snapBufToQualName["scon_i41_po0_i20_pi0_w"] = "mygraph.fft_inst_angle7.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i21_po0_i41_pi0_r"] = "mygraph.fft_inst_angle7.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i30_po0_i4_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].out[0]";
    map_snapBufToQualName["scon_i17_po0_i39_pi0_w"] = "mygraph.tempin8.out[0]";
    map_snapBufToQualName["wcon_i5_po0_i33_pi0_w"] = "mygraph.tempin2.out[0]";
    map_snapBufToQualName["wcon_i31_po0_i30_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["scon_i34_po0_i6_pi0_w"] = "mygraph.fft_inst_angle0.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["wcon_i33_po0_i32_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i33_po0_i32_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i35_po0_i8_pi0_r"] = "mygraph.tempout4.in[0]";
    map_snapBufToQualName["wcon_i26_po0_i2_pi0_r"] = "mygraph.tempout1.in[0]";
    map_snapBufToQualName["wcon_i23_po0_i22_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["scon_i9_po0_i35_pi0_r"] = "mygraph.fft_inst_angle1.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i31_po0_i30_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["scon_i35_po0_i8_pi0_w"] = "mygraph.fft_inst_angle1.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i13_po0_i37_pi0_r"] = "mygraph.fft_inst_angle3.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i25_po0_i24_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i26_po0_i2_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].out[0]";
    map_snapBufToQualName["wcon_i3_po0_i29_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["scon_i40_po0_i18_pi0_r"] = "mygraph.tempout9.in[0]";
    map_snapBufToQualName["wcon_i28_po0_i27_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["wcon_i32_po0_i31_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["wcon_i24_po0_i23_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["wcon_i23_po0_i22_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["wcon_i27_po0_i26_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[3].in[0]";
    map_snapBufToQualName["scon_i36_po0_i10_pi0_r"] = "mygraph.tempout5.in[0]";
    map_snapBufToQualName["wcon_i32_po0_i31_pi0_w"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["scon_i11_po0_i36_pi0_w"] = "mygraph.tempin5.out[0]";
    map_snapBufToQualName["wcon_i29_po0_i28_pi0_r"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].in[0]";
    map_snapBufToQualName["wcon_i3_po0_i29_pi0_w"] = "mygraph.tempin1.out[0]";
    map_snapBufToQualName["wcon_i22_po0_i0_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[3].out[0]";
    map_snapBufToQualName["scon_i38_po0_i14_pi0_w"] = "mygraph.fft_inst_angle4.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i19_po0_i40_pi0_w"] = "mygraph.tempin9.out[0]";
    map_snapBufToQualName["wcon_i22_po0_i0_pi0_r"] = "mygraph.tempout0.in[0]";
    map_snapBufToQualName["wcon_i5_po0_i33_pi0_r"] = "mygraph.fft_inst_range2.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["scon_i37_po0_i12_pi0_w"] = "mygraph.fft_inst_angle3.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["wcon_i27_po0_i26_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[2].out[0]";
    map_snapBufToQualName["wcon_i25_po0_i24_pi0_w"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i15_po0_i38_pi0_r"] = "mygraph.fft_inst_angle4.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i1_po0_i25_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i30_po0_i4_pi0_r"] = "mygraph.tempout2.in[0]";
    map_snapBufToQualName["wcon_i28_po0_i27_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[1].out[0]";
    map_snapBufToQualName["wcon_i29_po0_i28_pi0_w"] = "mygraph.fft_inst_range1.FFTwinproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i7_po0_i34_pi0_w"] = "mygraph.tempin3.out[0]";
    map_snapBufToQualName["scon_i38_po0_i14_pi0_r"] = "mygraph.tempout7.in[0]";
    map_snapBufToQualName["scon_i39_po0_i16_pi0_w"] = "mygraph.fft_inst_angle5.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i7_po0_i34_pi0_r"] = "mygraph.fft_inst_angle0.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["scon_i34_po0_i6_pi0_r"] = "mygraph.tempout3.in[0]";
    map_snapBufToQualName["scon_i9_po0_i35_pi0_w"] = "mygraph.tempin4.out[0]";
    map_snapBufToQualName["wcon_i24_po0_i23_pi0_r"] = "mygraph.fft_inst_range0.FFTwinproc.m_fftKernels[2].in[0]";
    map_snapBufToQualName["scon_i17_po0_i39_pi0_r"] = "mygraph.fft_inst_angle5.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["scon_i11_po0_i36_pi0_r"] = "mygraph.fft_inst_angle2.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["scon_i13_po0_i37_pi0_w"] = "mygraph.tempin6.out[0]";
    map_snapBufToQualName["scon_i37_po0_i12_pi0_r"] = "mygraph.tempout6.in[0]";
    map_snapBufToQualName["scon_i21_po0_i41_pi0_w"] = "mygraph.tempin10.out[0]";
    map_snapBufToQualName["scon_i15_po0_i38_pi0_w"] = "mygraph.tempin7.out[0]";
    map_snapBufToQualName["scon_i39_po0_i16_pi0_r"] = "mygraph.tempout8.in[0]";
    map_snapBufToQualName["scon_i19_po0_i40_pi0_r"] = "mygraph.fft_inst_angle6.FFTstrproc.m_fftKernels[0].in[0]";
    map_snapBufToQualName["wcon_i1_po0_i25_pi0_w"] = "mygraph.tempin0.out[0]";
    map_snapBufToQualName["scon_i36_po0_i10_pi0_w"] = "mygraph.fft_inst_angle2.FFTstrproc.m_fftKernels[0].out[0]";
    map_snapBufToQualName["scon_i40_po0_i18_pi0_w"] = "mygraph.fft_inst_angle6.FFTstrproc.m_fftKernels[0].out[0]";
}

}  //end of x86Sim namespace


#include "adf/x86sim/symbolVisibility.h"
#include "adf/x86sim/x86simSwemuIfc.hpp"

