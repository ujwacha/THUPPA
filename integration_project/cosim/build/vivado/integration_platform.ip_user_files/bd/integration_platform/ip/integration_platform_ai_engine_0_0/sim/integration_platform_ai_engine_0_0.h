#ifndef IP_INTEGRATION_PLATFORM_AI_ENGINE_0_0_H_
#define IP_INTEGRATION_PLATFORM_AI_ENGINE_0_0_H_

// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


#ifndef XTLM
#include "xtlm.h"
#endif
#ifndef SYSTEMC_INCLUDED
#include <systemc>
#endif

#if defined(_MSC_VER)
#define DllExport __declspec(dllexport)
#elif defined(__GNUC__)
#define DllExport __attribute__ ((visibility("default")))
#else
#define DllExport
#endif

#include "integration_platform_ai_engine_0_0_sc.h"




#ifdef XILINX_SIMULATOR
class DllExport integration_platform_ai_engine_0_0 : public integration_platform_ai_engine_0_0_sc
{
public:

  integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm);
  virtual ~integration_platform_ai_engine_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_awid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_awaddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_awlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_awburst;
  sc_core::sc_in< bool > S00_AXI_awlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_awvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_awready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXI_wdata;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_wstrb;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wlast;
  sc_core::sc_in< sc_dt::sc_bv<17> > S00_AXI_wuser;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_wready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_bid;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_bresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_bvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_bready;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_arid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_araddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_arlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_arburst;
  sc_core::sc_in< bool > S00_AXI_arlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_arvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_arready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_rid;
  sc_core::sc_out< sc_dt::sc_bv<128> > S00_AXI_rdata;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_rresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rlast;
  sc_core::sc_out< sc_dt::sc_bv<17> > S00_AXI_ruser;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_rready;
  sc_core::sc_out< bool > s00_axi_aclk;
  sc_core::sc_out< sc_dt::sc_bv<128> > M00_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M00_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M00_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M01_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M01_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M01_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M02_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M02_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M02_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M03_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M03_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M03_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M04_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M04_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M04_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M05_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M05_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M05_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M06_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M06_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M06_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M07_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M07_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M07_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M08_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M08_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M08_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M09_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M09_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M09_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M10_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M10_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M10_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S01_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S01_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S02_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S02_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S03_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S03_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S04_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S04_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S05_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S05_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S06_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S06_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S07_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S07_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S08_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S08_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S09_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S09_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S10_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S10_AXIS_tready;
  sc_core::sc_in< bool > aclk0;
  sc_core::sc_in< bool > aresetn0;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>* mp_S00_AXI_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_awvalid_converter;
  sc_signal< bool > m_S00_AXI_awvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_awready_converter;
  sc_signal< bool > m_S00_AXI_awready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wlast_converter;
  sc_signal< bool > m_S00_AXI_wlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wvalid_converter;
  sc_signal< bool > m_S00_AXI_wvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_wready_converter;
  sc_signal< bool > m_S00_AXI_wready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_bvalid_converter;
  sc_signal< bool > m_S00_AXI_bvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_bready_converter;
  sc_signal< bool > m_S00_AXI_bready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_arvalid_converter;
  sc_signal< bool > m_S00_AXI_arvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_arready_converter;
  sc_signal< bool > m_S00_AXI_arready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rlast_converter;
  sc_signal< bool > m_S00_AXI_rlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rvalid_converter;
  sc_signal< bool > m_S00_AXI_rvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_rready_converter;
  sc_signal< bool > m_S00_AXI_rready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M00_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tlast_converter;
  sc_signal< bool > m_M00_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tvalid_converter;
  sc_signal< bool > m_M00_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M00_AXIS_tready_converter;
  sc_signal< bool > m_M00_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M01_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tlast_converter;
  sc_signal< bool > m_M01_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tvalid_converter;
  sc_signal< bool > m_M01_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M01_AXIS_tready_converter;
  sc_signal< bool > m_M01_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M02_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tlast_converter;
  sc_signal< bool > m_M02_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tvalid_converter;
  sc_signal< bool > m_M02_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M02_AXIS_tready_converter;
  sc_signal< bool > m_M02_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M03_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tlast_converter;
  sc_signal< bool > m_M03_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tvalid_converter;
  sc_signal< bool > m_M03_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M03_AXIS_tready_converter;
  sc_signal< bool > m_M03_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M04_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tlast_converter;
  sc_signal< bool > m_M04_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tvalid_converter;
  sc_signal< bool > m_M04_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M04_AXIS_tready_converter;
  sc_signal< bool > m_M04_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M05_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tlast_converter;
  sc_signal< bool > m_M05_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tvalid_converter;
  sc_signal< bool > m_M05_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M05_AXIS_tready_converter;
  sc_signal< bool > m_M05_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M06_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tlast_converter;
  sc_signal< bool > m_M06_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tvalid_converter;
  sc_signal< bool > m_M06_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M06_AXIS_tready_converter;
  sc_signal< bool > m_M06_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M07_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tlast_converter;
  sc_signal< bool > m_M07_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tvalid_converter;
  sc_signal< bool > m_M07_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M07_AXIS_tready_converter;
  sc_signal< bool > m_M07_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M08_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tlast_converter;
  sc_signal< bool > m_M08_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tvalid_converter;
  sc_signal< bool > m_M08_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M08_AXIS_tready_converter;
  sc_signal< bool > m_M08_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M09_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tlast_converter;
  sc_signal< bool > m_M09_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tvalid_converter;
  sc_signal< bool > m_M09_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M09_AXIS_tready_converter;
  sc_signal< bool > m_M09_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M10_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tlast_converter;
  sc_signal< bool > m_M10_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tvalid_converter;
  sc_signal< bool > m_M10_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M10_AXIS_tready_converter;
  sc_signal< bool > m_M10_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S00_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tlast_converter;
  sc_signal< bool > m_S00_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tvalid_converter;
  sc_signal< bool > m_S00_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXIS_tready_converter;
  sc_signal< bool > m_S00_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S01_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tlast_converter;
  sc_signal< bool > m_S01_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tvalid_converter;
  sc_signal< bool > m_S01_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S01_AXIS_tready_converter;
  sc_signal< bool > m_S01_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S02_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tlast_converter;
  sc_signal< bool > m_S02_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tvalid_converter;
  sc_signal< bool > m_S02_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S02_AXIS_tready_converter;
  sc_signal< bool > m_S02_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S03_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tlast_converter;
  sc_signal< bool > m_S03_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tvalid_converter;
  sc_signal< bool > m_S03_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S03_AXIS_tready_converter;
  sc_signal< bool > m_S03_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S04_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tlast_converter;
  sc_signal< bool > m_S04_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tvalid_converter;
  sc_signal< bool > m_S04_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S04_AXIS_tready_converter;
  sc_signal< bool > m_S04_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S05_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tlast_converter;
  sc_signal< bool > m_S05_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tvalid_converter;
  sc_signal< bool > m_S05_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S05_AXIS_tready_converter;
  sc_signal< bool > m_S05_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S06_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tlast_converter;
  sc_signal< bool > m_S06_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tvalid_converter;
  sc_signal< bool > m_S06_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S06_AXIS_tready_converter;
  sc_signal< bool > m_S06_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S07_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tlast_converter;
  sc_signal< bool > m_S07_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tvalid_converter;
  sc_signal< bool > m_S07_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S07_AXIS_tready_converter;
  sc_signal< bool > m_S07_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S08_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tlast_converter;
  sc_signal< bool > m_S08_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tvalid_converter;
  sc_signal< bool > m_S08_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S08_AXIS_tready_converter;
  sc_signal< bool > m_S08_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S09_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tlast_converter;
  sc_signal< bool > m_S09_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tvalid_converter;
  sc_signal< bool > m_S09_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S09_AXIS_tready_converter;
  sc_signal< bool > m_S09_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S10_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tlast_converter;
  sc_signal< bool > m_S10_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tvalid_converter;
  sc_signal< bool > m_S10_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S10_AXIS_tready_converter;
  sc_signal< bool > m_S10_AXIS_tready_converter_signal;

};
#endif // XILINX_SIMULATOR




#ifdef XM_SYSTEMC
class DllExport integration_platform_ai_engine_0_0 : public integration_platform_ai_engine_0_0_sc
{
public:

  integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm);
  virtual ~integration_platform_ai_engine_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_awid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_awaddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_awlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_awburst;
  sc_core::sc_in< bool > S00_AXI_awlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_awvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_awready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXI_wdata;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_wstrb;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wlast;
  sc_core::sc_in< sc_dt::sc_bv<17> > S00_AXI_wuser;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_wready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_bid;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_bresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_bvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_bready;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_arid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_araddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_arlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_arburst;
  sc_core::sc_in< bool > S00_AXI_arlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_arvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_arready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_rid;
  sc_core::sc_out< sc_dt::sc_bv<128> > S00_AXI_rdata;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_rresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rlast;
  sc_core::sc_out< sc_dt::sc_bv<17> > S00_AXI_ruser;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_rready;
  sc_core::sc_out< bool > s00_axi_aclk;
  sc_core::sc_out< sc_dt::sc_bv<128> > M00_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M00_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M00_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M01_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M01_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M01_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M02_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M02_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M02_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M03_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M03_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M03_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M04_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M04_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M04_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M05_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M05_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M05_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M06_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M06_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M06_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M07_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M07_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M07_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M08_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M08_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M08_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M09_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M09_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M09_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M10_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M10_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M10_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S01_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S01_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S02_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S02_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S03_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S03_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S04_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S04_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S05_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S05_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S06_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S06_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S07_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S07_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S08_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S08_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S09_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S09_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S10_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S10_AXIS_tready;
  sc_core::sc_in< bool > aclk0;
  sc_core::sc_in< bool > aresetn0;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>* mp_S00_AXI_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_awvalid_converter;
  sc_signal< bool > m_S00_AXI_awvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_awready_converter;
  sc_signal< bool > m_S00_AXI_awready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wlast_converter;
  sc_signal< bool > m_S00_AXI_wlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wvalid_converter;
  sc_signal< bool > m_S00_AXI_wvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_wready_converter;
  sc_signal< bool > m_S00_AXI_wready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_bvalid_converter;
  sc_signal< bool > m_S00_AXI_bvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_bready_converter;
  sc_signal< bool > m_S00_AXI_bready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_arvalid_converter;
  sc_signal< bool > m_S00_AXI_arvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_arready_converter;
  sc_signal< bool > m_S00_AXI_arready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rlast_converter;
  sc_signal< bool > m_S00_AXI_rlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rvalid_converter;
  sc_signal< bool > m_S00_AXI_rvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_rready_converter;
  sc_signal< bool > m_S00_AXI_rready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M00_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tlast_converter;
  sc_signal< bool > m_M00_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tvalid_converter;
  sc_signal< bool > m_M00_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M00_AXIS_tready_converter;
  sc_signal< bool > m_M00_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M01_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tlast_converter;
  sc_signal< bool > m_M01_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tvalid_converter;
  sc_signal< bool > m_M01_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M01_AXIS_tready_converter;
  sc_signal< bool > m_M01_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M02_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tlast_converter;
  sc_signal< bool > m_M02_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tvalid_converter;
  sc_signal< bool > m_M02_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M02_AXIS_tready_converter;
  sc_signal< bool > m_M02_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M03_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tlast_converter;
  sc_signal< bool > m_M03_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tvalid_converter;
  sc_signal< bool > m_M03_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M03_AXIS_tready_converter;
  sc_signal< bool > m_M03_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M04_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tlast_converter;
  sc_signal< bool > m_M04_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tvalid_converter;
  sc_signal< bool > m_M04_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M04_AXIS_tready_converter;
  sc_signal< bool > m_M04_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M05_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tlast_converter;
  sc_signal< bool > m_M05_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tvalid_converter;
  sc_signal< bool > m_M05_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M05_AXIS_tready_converter;
  sc_signal< bool > m_M05_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M06_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tlast_converter;
  sc_signal< bool > m_M06_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tvalid_converter;
  sc_signal< bool > m_M06_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M06_AXIS_tready_converter;
  sc_signal< bool > m_M06_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M07_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tlast_converter;
  sc_signal< bool > m_M07_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tvalid_converter;
  sc_signal< bool > m_M07_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M07_AXIS_tready_converter;
  sc_signal< bool > m_M07_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M08_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tlast_converter;
  sc_signal< bool > m_M08_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tvalid_converter;
  sc_signal< bool > m_M08_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M08_AXIS_tready_converter;
  sc_signal< bool > m_M08_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M09_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tlast_converter;
  sc_signal< bool > m_M09_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tvalid_converter;
  sc_signal< bool > m_M09_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M09_AXIS_tready_converter;
  sc_signal< bool > m_M09_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M10_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tlast_converter;
  sc_signal< bool > m_M10_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tvalid_converter;
  sc_signal< bool > m_M10_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M10_AXIS_tready_converter;
  sc_signal< bool > m_M10_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S00_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tlast_converter;
  sc_signal< bool > m_S00_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tvalid_converter;
  sc_signal< bool > m_S00_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXIS_tready_converter;
  sc_signal< bool > m_S00_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S01_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tlast_converter;
  sc_signal< bool > m_S01_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tvalid_converter;
  sc_signal< bool > m_S01_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S01_AXIS_tready_converter;
  sc_signal< bool > m_S01_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S02_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tlast_converter;
  sc_signal< bool > m_S02_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tvalid_converter;
  sc_signal< bool > m_S02_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S02_AXIS_tready_converter;
  sc_signal< bool > m_S02_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S03_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tlast_converter;
  sc_signal< bool > m_S03_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tvalid_converter;
  sc_signal< bool > m_S03_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S03_AXIS_tready_converter;
  sc_signal< bool > m_S03_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S04_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tlast_converter;
  sc_signal< bool > m_S04_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tvalid_converter;
  sc_signal< bool > m_S04_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S04_AXIS_tready_converter;
  sc_signal< bool > m_S04_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S05_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tlast_converter;
  sc_signal< bool > m_S05_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tvalid_converter;
  sc_signal< bool > m_S05_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S05_AXIS_tready_converter;
  sc_signal< bool > m_S05_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S06_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tlast_converter;
  sc_signal< bool > m_S06_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tvalid_converter;
  sc_signal< bool > m_S06_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S06_AXIS_tready_converter;
  sc_signal< bool > m_S06_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S07_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tlast_converter;
  sc_signal< bool > m_S07_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tvalid_converter;
  sc_signal< bool > m_S07_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S07_AXIS_tready_converter;
  sc_signal< bool > m_S07_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S08_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tlast_converter;
  sc_signal< bool > m_S08_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tvalid_converter;
  sc_signal< bool > m_S08_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S08_AXIS_tready_converter;
  sc_signal< bool > m_S08_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S09_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tlast_converter;
  sc_signal< bool > m_S09_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tvalid_converter;
  sc_signal< bool > m_S09_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S09_AXIS_tready_converter;
  sc_signal< bool > m_S09_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S10_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tlast_converter;
  sc_signal< bool > m_S10_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tvalid_converter;
  sc_signal< bool > m_S10_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S10_AXIS_tready_converter;
  sc_signal< bool > m_S10_AXIS_tready_converter_signal;

};
#endif // XM_SYSTEMC




#ifdef RIVIERA
class DllExport integration_platform_ai_engine_0_0 : public integration_platform_ai_engine_0_0_sc
{
public:

  integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm);
  virtual ~integration_platform_ai_engine_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_awid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_awaddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_awlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_awburst;
  sc_core::sc_in< bool > S00_AXI_awlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_awvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_awready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXI_wdata;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_wstrb;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wlast;
  sc_core::sc_in< sc_dt::sc_bv<17> > S00_AXI_wuser;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_wready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_bid;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_bresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_bvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_bready;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_arid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_araddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_arlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_arburst;
  sc_core::sc_in< bool > S00_AXI_arlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_arvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_arready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_rid;
  sc_core::sc_out< sc_dt::sc_bv<128> > S00_AXI_rdata;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_rresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rlast;
  sc_core::sc_out< sc_dt::sc_bv<17> > S00_AXI_ruser;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_rready;
  sc_core::sc_out< bool > s00_axi_aclk;
  sc_core::sc_out< sc_dt::sc_bv<128> > M00_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M00_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M00_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M01_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M01_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M01_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M02_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M02_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M02_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M03_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M03_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M03_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M04_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M04_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M04_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M05_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M05_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M05_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M06_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M06_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M06_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M07_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M07_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M07_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M08_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M08_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M08_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M09_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M09_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M09_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M10_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M10_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M10_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S01_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S01_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S02_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S02_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S03_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S03_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S04_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S04_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S05_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S05_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S06_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S06_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S07_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S07_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S08_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S08_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S09_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S09_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S10_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S10_AXIS_tready;
  sc_core::sc_in< bool > aclk0;
  sc_core::sc_in< bool > aresetn0;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>* mp_S00_AXI_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_awvalid_converter;
  sc_signal< bool > m_S00_AXI_awvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_awready_converter;
  sc_signal< bool > m_S00_AXI_awready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wlast_converter;
  sc_signal< bool > m_S00_AXI_wlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wvalid_converter;
  sc_signal< bool > m_S00_AXI_wvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_wready_converter;
  sc_signal< bool > m_S00_AXI_wready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_bvalid_converter;
  sc_signal< bool > m_S00_AXI_bvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_bready_converter;
  sc_signal< bool > m_S00_AXI_bready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_arvalid_converter;
  sc_signal< bool > m_S00_AXI_arvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_arready_converter;
  sc_signal< bool > m_S00_AXI_arready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rlast_converter;
  sc_signal< bool > m_S00_AXI_rlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rvalid_converter;
  sc_signal< bool > m_S00_AXI_rvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_rready_converter;
  sc_signal< bool > m_S00_AXI_rready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M00_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tlast_converter;
  sc_signal< bool > m_M00_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tvalid_converter;
  sc_signal< bool > m_M00_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M00_AXIS_tready_converter;
  sc_signal< bool > m_M00_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M01_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tlast_converter;
  sc_signal< bool > m_M01_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tvalid_converter;
  sc_signal< bool > m_M01_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M01_AXIS_tready_converter;
  sc_signal< bool > m_M01_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M02_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tlast_converter;
  sc_signal< bool > m_M02_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tvalid_converter;
  sc_signal< bool > m_M02_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M02_AXIS_tready_converter;
  sc_signal< bool > m_M02_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M03_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tlast_converter;
  sc_signal< bool > m_M03_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tvalid_converter;
  sc_signal< bool > m_M03_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M03_AXIS_tready_converter;
  sc_signal< bool > m_M03_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M04_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tlast_converter;
  sc_signal< bool > m_M04_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tvalid_converter;
  sc_signal< bool > m_M04_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M04_AXIS_tready_converter;
  sc_signal< bool > m_M04_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M05_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tlast_converter;
  sc_signal< bool > m_M05_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tvalid_converter;
  sc_signal< bool > m_M05_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M05_AXIS_tready_converter;
  sc_signal< bool > m_M05_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M06_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tlast_converter;
  sc_signal< bool > m_M06_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tvalid_converter;
  sc_signal< bool > m_M06_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M06_AXIS_tready_converter;
  sc_signal< bool > m_M06_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M07_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tlast_converter;
  sc_signal< bool > m_M07_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tvalid_converter;
  sc_signal< bool > m_M07_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M07_AXIS_tready_converter;
  sc_signal< bool > m_M07_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M08_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tlast_converter;
  sc_signal< bool > m_M08_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tvalid_converter;
  sc_signal< bool > m_M08_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M08_AXIS_tready_converter;
  sc_signal< bool > m_M08_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M09_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tlast_converter;
  sc_signal< bool > m_M09_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tvalid_converter;
  sc_signal< bool > m_M09_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M09_AXIS_tready_converter;
  sc_signal< bool > m_M09_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M10_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tlast_converter;
  sc_signal< bool > m_M10_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tvalid_converter;
  sc_signal< bool > m_M10_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M10_AXIS_tready_converter;
  sc_signal< bool > m_M10_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S00_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tlast_converter;
  sc_signal< bool > m_S00_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tvalid_converter;
  sc_signal< bool > m_S00_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXIS_tready_converter;
  sc_signal< bool > m_S00_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S01_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tlast_converter;
  sc_signal< bool > m_S01_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tvalid_converter;
  sc_signal< bool > m_S01_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S01_AXIS_tready_converter;
  sc_signal< bool > m_S01_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S02_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tlast_converter;
  sc_signal< bool > m_S02_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tvalid_converter;
  sc_signal< bool > m_S02_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S02_AXIS_tready_converter;
  sc_signal< bool > m_S02_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S03_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tlast_converter;
  sc_signal< bool > m_S03_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tvalid_converter;
  sc_signal< bool > m_S03_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S03_AXIS_tready_converter;
  sc_signal< bool > m_S03_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S04_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tlast_converter;
  sc_signal< bool > m_S04_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tvalid_converter;
  sc_signal< bool > m_S04_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S04_AXIS_tready_converter;
  sc_signal< bool > m_S04_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S05_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tlast_converter;
  sc_signal< bool > m_S05_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tvalid_converter;
  sc_signal< bool > m_S05_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S05_AXIS_tready_converter;
  sc_signal< bool > m_S05_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S06_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tlast_converter;
  sc_signal< bool > m_S06_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tvalid_converter;
  sc_signal< bool > m_S06_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S06_AXIS_tready_converter;
  sc_signal< bool > m_S06_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S07_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tlast_converter;
  sc_signal< bool > m_S07_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tvalid_converter;
  sc_signal< bool > m_S07_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S07_AXIS_tready_converter;
  sc_signal< bool > m_S07_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S08_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tlast_converter;
  sc_signal< bool > m_S08_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tvalid_converter;
  sc_signal< bool > m_S08_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S08_AXIS_tready_converter;
  sc_signal< bool > m_S08_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S09_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tlast_converter;
  sc_signal< bool > m_S09_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tvalid_converter;
  sc_signal< bool > m_S09_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S09_AXIS_tready_converter;
  sc_signal< bool > m_S09_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S10_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tlast_converter;
  sc_signal< bool > m_S10_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tvalid_converter;
  sc_signal< bool > m_S10_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S10_AXIS_tready_converter;
  sc_signal< bool > m_S10_AXIS_tready_converter_signal;

};
#endif // RIVIERA




#ifdef VCSSYSTEMC
#include "utils/xtlm_aximm_target_stub.h"

#include "utils/xtlm_axis_initiator_stub.h"

#include "utils/xtlm_axis_target_stub.h"

class DllExport integration_platform_ai_engine_0_0 : public integration_platform_ai_engine_0_0_sc
{
public:

  integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm);
  virtual ~integration_platform_ai_engine_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_awid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_awaddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_awlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_awburst;
  sc_core::sc_in< bool > S00_AXI_awlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_awvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_awready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXI_wdata;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_wstrb;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wlast;
  sc_core::sc_in< sc_dt::sc_bv<17> > S00_AXI_wuser;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_wready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_bid;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_bresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_bvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_bready;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_arid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_araddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_arlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_arburst;
  sc_core::sc_in< bool > S00_AXI_arlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_arvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_arready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_rid;
  sc_core::sc_out< sc_dt::sc_bv<128> > S00_AXI_rdata;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_rresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rlast;
  sc_core::sc_out< sc_dt::sc_bv<17> > S00_AXI_ruser;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_rready;
  sc_core::sc_out< bool > s00_axi_aclk;
  sc_core::sc_out< sc_dt::sc_bv<128> > M00_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M00_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M00_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M01_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M01_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M01_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M02_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M02_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M02_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M03_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M03_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M03_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M04_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M04_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M04_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M05_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M05_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M05_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M06_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M06_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M06_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M07_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M07_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M07_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M08_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M08_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M08_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M09_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M09_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M09_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M10_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M10_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M10_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S01_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S01_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S02_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S02_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S03_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S03_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S04_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S04_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S05_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S05_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S06_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S06_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S07_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S07_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S08_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S08_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S09_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S09_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S10_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S10_AXIS_tready;
  sc_core::sc_in< bool > aclk0;
  sc_core::sc_in< bool > aresetn0;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>* mp_S00_AXI_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_awvalid_converter;
  sc_signal< bool > m_S00_AXI_awvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_awready_converter;
  sc_signal< bool > m_S00_AXI_awready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wlast_converter;
  sc_signal< bool > m_S00_AXI_wlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wvalid_converter;
  sc_signal< bool > m_S00_AXI_wvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_wready_converter;
  sc_signal< bool > m_S00_AXI_wready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_bvalid_converter;
  sc_signal< bool > m_S00_AXI_bvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_bready_converter;
  sc_signal< bool > m_S00_AXI_bready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_arvalid_converter;
  sc_signal< bool > m_S00_AXI_arvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_arready_converter;
  sc_signal< bool > m_S00_AXI_arready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rlast_converter;
  sc_signal< bool > m_S00_AXI_rlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rvalid_converter;
  sc_signal< bool > m_S00_AXI_rvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_rready_converter;
  sc_signal< bool > m_S00_AXI_rready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M00_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tlast_converter;
  sc_signal< bool > m_M00_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tvalid_converter;
  sc_signal< bool > m_M00_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M00_AXIS_tready_converter;
  sc_signal< bool > m_M00_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M01_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tlast_converter;
  sc_signal< bool > m_M01_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tvalid_converter;
  sc_signal< bool > m_M01_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M01_AXIS_tready_converter;
  sc_signal< bool > m_M01_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M02_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tlast_converter;
  sc_signal< bool > m_M02_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tvalid_converter;
  sc_signal< bool > m_M02_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M02_AXIS_tready_converter;
  sc_signal< bool > m_M02_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M03_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tlast_converter;
  sc_signal< bool > m_M03_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tvalid_converter;
  sc_signal< bool > m_M03_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M03_AXIS_tready_converter;
  sc_signal< bool > m_M03_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M04_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tlast_converter;
  sc_signal< bool > m_M04_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tvalid_converter;
  sc_signal< bool > m_M04_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M04_AXIS_tready_converter;
  sc_signal< bool > m_M04_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M05_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tlast_converter;
  sc_signal< bool > m_M05_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tvalid_converter;
  sc_signal< bool > m_M05_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M05_AXIS_tready_converter;
  sc_signal< bool > m_M05_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M06_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tlast_converter;
  sc_signal< bool > m_M06_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tvalid_converter;
  sc_signal< bool > m_M06_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M06_AXIS_tready_converter;
  sc_signal< bool > m_M06_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M07_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tlast_converter;
  sc_signal< bool > m_M07_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tvalid_converter;
  sc_signal< bool > m_M07_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M07_AXIS_tready_converter;
  sc_signal< bool > m_M07_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M08_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tlast_converter;
  sc_signal< bool > m_M08_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tvalid_converter;
  sc_signal< bool > m_M08_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M08_AXIS_tready_converter;
  sc_signal< bool > m_M08_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M09_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tlast_converter;
  sc_signal< bool > m_M09_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tvalid_converter;
  sc_signal< bool > m_M09_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M09_AXIS_tready_converter;
  sc_signal< bool > m_M09_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M10_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tlast_converter;
  sc_signal< bool > m_M10_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tvalid_converter;
  sc_signal< bool > m_M10_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M10_AXIS_tready_converter;
  sc_signal< bool > m_M10_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S00_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tlast_converter;
  sc_signal< bool > m_S00_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tvalid_converter;
  sc_signal< bool > m_S00_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXIS_tready_converter;
  sc_signal< bool > m_S00_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S01_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tlast_converter;
  sc_signal< bool > m_S01_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tvalid_converter;
  sc_signal< bool > m_S01_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S01_AXIS_tready_converter;
  sc_signal< bool > m_S01_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S02_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tlast_converter;
  sc_signal< bool > m_S02_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tvalid_converter;
  sc_signal< bool > m_S02_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S02_AXIS_tready_converter;
  sc_signal< bool > m_S02_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S03_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tlast_converter;
  sc_signal< bool > m_S03_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tvalid_converter;
  sc_signal< bool > m_S03_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S03_AXIS_tready_converter;
  sc_signal< bool > m_S03_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S04_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tlast_converter;
  sc_signal< bool > m_S04_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tvalid_converter;
  sc_signal< bool > m_S04_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S04_AXIS_tready_converter;
  sc_signal< bool > m_S04_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S05_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tlast_converter;
  sc_signal< bool > m_S05_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tvalid_converter;
  sc_signal< bool > m_S05_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S05_AXIS_tready_converter;
  sc_signal< bool > m_S05_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S06_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tlast_converter;
  sc_signal< bool > m_S06_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tvalid_converter;
  sc_signal< bool > m_S06_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S06_AXIS_tready_converter;
  sc_signal< bool > m_S06_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S07_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tlast_converter;
  sc_signal< bool > m_S07_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tvalid_converter;
  sc_signal< bool > m_S07_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S07_AXIS_tready_converter;
  sc_signal< bool > m_S07_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S08_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tlast_converter;
  sc_signal< bool > m_S08_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tvalid_converter;
  sc_signal< bool > m_S08_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S08_AXIS_tready_converter;
  sc_signal< bool > m_S08_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S09_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tlast_converter;
  sc_signal< bool > m_S09_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tvalid_converter;
  sc_signal< bool > m_S09_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S09_AXIS_tready_converter;
  sc_signal< bool > m_S09_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S10_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tlast_converter;
  sc_signal< bool > m_S10_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tvalid_converter;
  sc_signal< bool > m_S10_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S10_AXIS_tready_converter;
  sc_signal< bool > m_S10_AXIS_tready_converter_signal;

  // Transactor stubs
  xtlm::xtlm_aximm_target_stub * S00_AXI_transactor_target_rd_socket_stub;
  xtlm::xtlm_aximm_target_stub * S00_AXI_transactor_target_wr_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M00_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M01_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M02_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M03_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M04_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M05_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M06_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M07_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M08_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M09_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M10_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_target_stub * S00_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S01_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S02_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S03_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S04_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S05_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S06_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S07_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S08_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S09_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S10_AXIS_transactor_target_socket_stub;

  // Socket stubs

};
#endif // VCSSYSTEMC




#ifdef MTI_SYSTEMC
#include "utils/xtlm_aximm_target_stub.h"

#include "utils/xtlm_axis_initiator_stub.h"

#include "utils/xtlm_axis_target_stub.h"

class DllExport integration_platform_ai_engine_0_0 : public integration_platform_ai_engine_0_0_sc
{
public:

  integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm);
  virtual ~integration_platform_ai_engine_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_awid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_awaddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_awlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_awburst;
  sc_core::sc_in< bool > S00_AXI_awlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_awprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_awqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_awvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_awready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXI_wdata;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_wstrb;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wlast;
  sc_core::sc_in< sc_dt::sc_bv<17> > S00_AXI_wuser;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_wvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_wready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_bid;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_bresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_bvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_bready;
  sc_core::sc_in< sc_dt::sc_bv<16> > S00_AXI_arid;
  sc_core::sc_in< sc_dt::sc_bv<64> > S00_AXI_araddr;
  sc_core::sc_in< sc_dt::sc_bv<8> > S00_AXI_arlen;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arsize;
  sc_core::sc_in< sc_dt::sc_bv<2> > S00_AXI_arburst;
  sc_core::sc_in< bool > S00_AXI_arlock;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arcache;
  sc_core::sc_in< sc_dt::sc_bv<3> > S00_AXI_arprot;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arregion;
  sc_core::sc_in< sc_dt::sc_bv<4> > S00_AXI_arqos;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_arvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_arready;
  sc_core::sc_out< sc_dt::sc_bv<16> > S00_AXI_rid;
  sc_core::sc_out< sc_dt::sc_bv<128> > S00_AXI_rdata;
  sc_core::sc_out< sc_dt::sc_bv<2> > S00_AXI_rresp;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rlast;
  sc_core::sc_out< sc_dt::sc_bv<17> > S00_AXI_ruser;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXI_rvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXI_rready;
  sc_core::sc_out< bool > s00_axi_aclk;
  sc_core::sc_out< sc_dt::sc_bv<128> > M00_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M00_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M00_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M00_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M01_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M01_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M01_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M01_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M02_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M02_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M02_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M02_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M03_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M03_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M03_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M03_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M04_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M04_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M04_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M04_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M05_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M05_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M05_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M05_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M06_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M06_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M06_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M06_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M07_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M07_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M07_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M07_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M08_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M08_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M08_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M08_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M09_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M09_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M09_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M09_AXIS_tready;
  sc_core::sc_out< sc_dt::sc_bv<128> > M10_AXIS_tdata;
  sc_core::sc_out< sc_dt::sc_bv<16> > M10_AXIS_tkeep;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tlast;
  sc_core::sc_out< sc_dt::sc_bv<1> > M10_AXIS_tvalid;
  sc_core::sc_in< sc_dt::sc_bv<1> > M10_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S00_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S00_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S00_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S01_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S01_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S01_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S02_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S02_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S02_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S03_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S03_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S03_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S04_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S04_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S04_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S05_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S05_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S05_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S06_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S06_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S06_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S07_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S07_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S07_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S08_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S08_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S08_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S09_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S09_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S09_AXIS_tready;
  sc_core::sc_in< sc_dt::sc_bv<128> > S10_AXIS_tdata;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tlast;
  sc_core::sc_in< sc_dt::sc_bv<1> > S10_AXIS_tvalid;
  sc_core::sc_out< sc_dt::sc_bv<1> > S10_AXIS_tready;
  sc_core::sc_in< bool > aclk0;
  sc_core::sc_in< bool > aresetn0;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>* mp_S00_AXI_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_awvalid_converter;
  sc_signal< bool > m_S00_AXI_awvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_awready_converter;
  sc_signal< bool > m_S00_AXI_awready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wlast_converter;
  sc_signal< bool > m_S00_AXI_wlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_wvalid_converter;
  sc_signal< bool > m_S00_AXI_wvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_wready_converter;
  sc_signal< bool > m_S00_AXI_wready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_bvalid_converter;
  sc_signal< bool > m_S00_AXI_bvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_bready_converter;
  sc_signal< bool > m_S00_AXI_bready_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_arvalid_converter;
  sc_signal< bool > m_S00_AXI_arvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_arready_converter;
  sc_signal< bool > m_S00_AXI_arready_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rlast_converter;
  sc_signal< bool > m_S00_AXI_rlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXI_rvalid_converter;
  sc_signal< bool > m_S00_AXI_rvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXI_rready_converter;
  sc_signal< bool > m_S00_AXI_rready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M00_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tlast_converter;
  sc_signal< bool > m_M00_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M00_AXIS_tvalid_converter;
  sc_signal< bool > m_M00_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M00_AXIS_tready_converter;
  sc_signal< bool > m_M00_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M01_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tlast_converter;
  sc_signal< bool > m_M01_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M01_AXIS_tvalid_converter;
  sc_signal< bool > m_M01_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M01_AXIS_tready_converter;
  sc_signal< bool > m_M01_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M02_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tlast_converter;
  sc_signal< bool > m_M02_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M02_AXIS_tvalid_converter;
  sc_signal< bool > m_M02_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M02_AXIS_tready_converter;
  sc_signal< bool > m_M02_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M03_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tlast_converter;
  sc_signal< bool > m_M03_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M03_AXIS_tvalid_converter;
  sc_signal< bool > m_M03_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M03_AXIS_tready_converter;
  sc_signal< bool > m_M03_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M04_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tlast_converter;
  sc_signal< bool > m_M04_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M04_AXIS_tvalid_converter;
  sc_signal< bool > m_M04_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M04_AXIS_tready_converter;
  sc_signal< bool > m_M04_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M05_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tlast_converter;
  sc_signal< bool > m_M05_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M05_AXIS_tvalid_converter;
  sc_signal< bool > m_M05_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M05_AXIS_tready_converter;
  sc_signal< bool > m_M05_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M06_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tlast_converter;
  sc_signal< bool > m_M06_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M06_AXIS_tvalid_converter;
  sc_signal< bool > m_M06_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M06_AXIS_tready_converter;
  sc_signal< bool > m_M06_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M07_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tlast_converter;
  sc_signal< bool > m_M07_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M07_AXIS_tvalid_converter;
  sc_signal< bool > m_M07_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M07_AXIS_tready_converter;
  sc_signal< bool > m_M07_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M08_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tlast_converter;
  sc_signal< bool > m_M08_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M08_AXIS_tvalid_converter;
  sc_signal< bool > m_M08_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M08_AXIS_tready_converter;
  sc_signal< bool > m_M08_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M09_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tlast_converter;
  sc_signal< bool > m_M09_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M09_AXIS_tvalid_converter;
  sc_signal< bool > m_M09_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M09_AXIS_tready_converter;
  sc_signal< bool > m_M09_AXIS_tready_converter_signal;
  xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>* mp_M10_AXIS_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tlast_converter;
  sc_signal< bool > m_M10_AXIS_tlast_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_M10_AXIS_tvalid_converter;
  sc_signal< bool > m_M10_AXIS_tvalid_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_M10_AXIS_tready_converter;
  sc_signal< bool > m_M10_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S00_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tlast_converter;
  sc_signal< bool > m_S00_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S00_AXIS_tvalid_converter;
  sc_signal< bool > m_S00_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S00_AXIS_tready_converter;
  sc_signal< bool > m_S00_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S01_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tlast_converter;
  sc_signal< bool > m_S01_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S01_AXIS_tvalid_converter;
  sc_signal< bool > m_S01_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S01_AXIS_tready_converter;
  sc_signal< bool > m_S01_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S02_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tlast_converter;
  sc_signal< bool > m_S02_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S02_AXIS_tvalid_converter;
  sc_signal< bool > m_S02_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S02_AXIS_tready_converter;
  sc_signal< bool > m_S02_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S03_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tlast_converter;
  sc_signal< bool > m_S03_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S03_AXIS_tvalid_converter;
  sc_signal< bool > m_S03_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S03_AXIS_tready_converter;
  sc_signal< bool > m_S03_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S04_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tlast_converter;
  sc_signal< bool > m_S04_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S04_AXIS_tvalid_converter;
  sc_signal< bool > m_S04_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S04_AXIS_tready_converter;
  sc_signal< bool > m_S04_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S05_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tlast_converter;
  sc_signal< bool > m_S05_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S05_AXIS_tvalid_converter;
  sc_signal< bool > m_S05_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S05_AXIS_tready_converter;
  sc_signal< bool > m_S05_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S06_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tlast_converter;
  sc_signal< bool > m_S06_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S06_AXIS_tvalid_converter;
  sc_signal< bool > m_S06_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S06_AXIS_tready_converter;
  sc_signal< bool > m_S06_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S07_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tlast_converter;
  sc_signal< bool > m_S07_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S07_AXIS_tvalid_converter;
  sc_signal< bool > m_S07_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S07_AXIS_tready_converter;
  sc_signal< bool > m_S07_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S08_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tlast_converter;
  sc_signal< bool > m_S08_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S08_AXIS_tvalid_converter;
  sc_signal< bool > m_S08_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S08_AXIS_tready_converter;
  sc_signal< bool > m_S08_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S09_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tlast_converter;
  sc_signal< bool > m_S09_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S09_AXIS_tvalid_converter;
  sc_signal< bool > m_S09_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S09_AXIS_tready_converter;
  sc_signal< bool > m_S09_AXIS_tready_converter_signal;
  xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>* mp_S10_AXIS_transactor;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tlast_converter;
  sc_signal< bool > m_S10_AXIS_tlast_converter_signal;
  xsc::common::vectorN2scalar_converter<1>* mp_S10_AXIS_tvalid_converter;
  sc_signal< bool > m_S10_AXIS_tvalid_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_S10_AXIS_tready_converter;
  sc_signal< bool > m_S10_AXIS_tready_converter_signal;

  // Transactor stubs
  xtlm::xtlm_aximm_target_stub * S00_AXI_transactor_target_rd_socket_stub;
  xtlm::xtlm_aximm_target_stub * S00_AXI_transactor_target_wr_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M00_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M01_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M02_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M03_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M04_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M05_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M06_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M07_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M08_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M09_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_initiator_stub * M10_AXIS_transactor_initiator_socket_stub;
  xtlm::xtlm_axis_target_stub * S00_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S01_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S02_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S03_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S04_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S05_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S06_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S07_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S08_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S09_AXIS_transactor_target_socket_stub;
  xtlm::xtlm_axis_target_stub * S10_AXIS_transactor_target_socket_stub;

  // Socket stubs

};
#endif // MTI_SYSTEMC
#endif // IP_INTEGRATION_PLATFORM_AI_ENGINE_0_0_H_
