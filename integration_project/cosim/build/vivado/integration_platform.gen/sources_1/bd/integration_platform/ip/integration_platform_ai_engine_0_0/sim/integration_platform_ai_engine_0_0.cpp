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


#include "integration_platform_ai_engine_0_0_sc.h"

#include "integration_platform_ai_engine_0_0.h"

#include "ai_engine.h"

#include <map>
#include <string>





#ifdef XILINX_SIMULATOR
integration_platform_ai_engine_0_0::integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm) : integration_platform_ai_engine_0_0_sc(nm), S00_AXI_awid("S00_AXI_awid"), S00_AXI_awaddr("S00_AXI_awaddr"), S00_AXI_awlen("S00_AXI_awlen"), S00_AXI_awsize("S00_AXI_awsize"), S00_AXI_awburst("S00_AXI_awburst"), S00_AXI_awlock("S00_AXI_awlock"), S00_AXI_awcache("S00_AXI_awcache"), S00_AXI_awprot("S00_AXI_awprot"), S00_AXI_awregion("S00_AXI_awregion"), S00_AXI_awqos("S00_AXI_awqos"), S00_AXI_awvalid("S00_AXI_awvalid"), S00_AXI_awready("S00_AXI_awready"), S00_AXI_wdata("S00_AXI_wdata"), S00_AXI_wstrb("S00_AXI_wstrb"), S00_AXI_wlast("S00_AXI_wlast"), S00_AXI_wuser("S00_AXI_wuser"), S00_AXI_wvalid("S00_AXI_wvalid"), S00_AXI_wready("S00_AXI_wready"), S00_AXI_bid("S00_AXI_bid"), S00_AXI_bresp("S00_AXI_bresp"), S00_AXI_bvalid("S00_AXI_bvalid"), S00_AXI_bready("S00_AXI_bready"), S00_AXI_arid("S00_AXI_arid"), S00_AXI_araddr("S00_AXI_araddr"), S00_AXI_arlen("S00_AXI_arlen"), S00_AXI_arsize("S00_AXI_arsize"), S00_AXI_arburst("S00_AXI_arburst"), S00_AXI_arlock("S00_AXI_arlock"), S00_AXI_arcache("S00_AXI_arcache"), S00_AXI_arprot("S00_AXI_arprot"), S00_AXI_arregion("S00_AXI_arregion"), S00_AXI_arqos("S00_AXI_arqos"), S00_AXI_arvalid("S00_AXI_arvalid"), S00_AXI_arready("S00_AXI_arready"), S00_AXI_rid("S00_AXI_rid"), S00_AXI_rdata("S00_AXI_rdata"), S00_AXI_rresp("S00_AXI_rresp"), S00_AXI_rlast("S00_AXI_rlast"), S00_AXI_ruser("S00_AXI_ruser"), S00_AXI_rvalid("S00_AXI_rvalid"), S00_AXI_rready("S00_AXI_rready"), s00_axi_aclk("s00_axi_aclk"), M00_AXIS_tdata("M00_AXIS_tdata"), M00_AXIS_tkeep("M00_AXIS_tkeep"), M00_AXIS_tlast("M00_AXIS_tlast"), M00_AXIS_tvalid("M00_AXIS_tvalid"), M00_AXIS_tready("M00_AXIS_tready"), M01_AXIS_tdata("M01_AXIS_tdata"), M01_AXIS_tkeep("M01_AXIS_tkeep"), M01_AXIS_tlast("M01_AXIS_tlast"), M01_AXIS_tvalid("M01_AXIS_tvalid"), M01_AXIS_tready("M01_AXIS_tready"), M02_AXIS_tdata("M02_AXIS_tdata"), M02_AXIS_tkeep("M02_AXIS_tkeep"), M02_AXIS_tlast("M02_AXIS_tlast"), M02_AXIS_tvalid("M02_AXIS_tvalid"), M02_AXIS_tready("M02_AXIS_tready"), M03_AXIS_tdata("M03_AXIS_tdata"), M03_AXIS_tkeep("M03_AXIS_tkeep"), M03_AXIS_tlast("M03_AXIS_tlast"), M03_AXIS_tvalid("M03_AXIS_tvalid"), M03_AXIS_tready("M03_AXIS_tready"), M04_AXIS_tdata("M04_AXIS_tdata"), M04_AXIS_tkeep("M04_AXIS_tkeep"), M04_AXIS_tlast("M04_AXIS_tlast"), M04_AXIS_tvalid("M04_AXIS_tvalid"), M04_AXIS_tready("M04_AXIS_tready"), M05_AXIS_tdata("M05_AXIS_tdata"), M05_AXIS_tkeep("M05_AXIS_tkeep"), M05_AXIS_tlast("M05_AXIS_tlast"), M05_AXIS_tvalid("M05_AXIS_tvalid"), M05_AXIS_tready("M05_AXIS_tready"), M06_AXIS_tdata("M06_AXIS_tdata"), M06_AXIS_tkeep("M06_AXIS_tkeep"), M06_AXIS_tlast("M06_AXIS_tlast"), M06_AXIS_tvalid("M06_AXIS_tvalid"), M06_AXIS_tready("M06_AXIS_tready"), M07_AXIS_tdata("M07_AXIS_tdata"), M07_AXIS_tkeep("M07_AXIS_tkeep"), M07_AXIS_tlast("M07_AXIS_tlast"), M07_AXIS_tvalid("M07_AXIS_tvalid"), M07_AXIS_tready("M07_AXIS_tready"), M08_AXIS_tdata("M08_AXIS_tdata"), M08_AXIS_tkeep("M08_AXIS_tkeep"), M08_AXIS_tlast("M08_AXIS_tlast"), M08_AXIS_tvalid("M08_AXIS_tvalid"), M08_AXIS_tready("M08_AXIS_tready"), M09_AXIS_tdata("M09_AXIS_tdata"), M09_AXIS_tkeep("M09_AXIS_tkeep"), M09_AXIS_tlast("M09_AXIS_tlast"), M09_AXIS_tvalid("M09_AXIS_tvalid"), M09_AXIS_tready("M09_AXIS_tready"), M10_AXIS_tdata("M10_AXIS_tdata"), M10_AXIS_tkeep("M10_AXIS_tkeep"), M10_AXIS_tlast("M10_AXIS_tlast"), M10_AXIS_tvalid("M10_AXIS_tvalid"), M10_AXIS_tready("M10_AXIS_tready"), S00_AXIS_tdata("S00_AXIS_tdata"), S00_AXIS_tlast("S00_AXIS_tlast"), S00_AXIS_tvalid("S00_AXIS_tvalid"), S00_AXIS_tready("S00_AXIS_tready"), S01_AXIS_tdata("S01_AXIS_tdata"), S01_AXIS_tlast("S01_AXIS_tlast"), S01_AXIS_tvalid("S01_AXIS_tvalid"), S01_AXIS_tready("S01_AXIS_tready"), S02_AXIS_tdata("S02_AXIS_tdata"), S02_AXIS_tlast("S02_AXIS_tlast"), S02_AXIS_tvalid("S02_AXIS_tvalid"), S02_AXIS_tready("S02_AXIS_tready"), S03_AXIS_tdata("S03_AXIS_tdata"), S03_AXIS_tlast("S03_AXIS_tlast"), S03_AXIS_tvalid("S03_AXIS_tvalid"), S03_AXIS_tready("S03_AXIS_tready"), S04_AXIS_tdata("S04_AXIS_tdata"), S04_AXIS_tlast("S04_AXIS_tlast"), S04_AXIS_tvalid("S04_AXIS_tvalid"), S04_AXIS_tready("S04_AXIS_tready"), S05_AXIS_tdata("S05_AXIS_tdata"), S05_AXIS_tlast("S05_AXIS_tlast"), S05_AXIS_tvalid("S05_AXIS_tvalid"), S05_AXIS_tready("S05_AXIS_tready"), S06_AXIS_tdata("S06_AXIS_tdata"), S06_AXIS_tlast("S06_AXIS_tlast"), S06_AXIS_tvalid("S06_AXIS_tvalid"), S06_AXIS_tready("S06_AXIS_tready"), S07_AXIS_tdata("S07_AXIS_tdata"), S07_AXIS_tlast("S07_AXIS_tlast"), S07_AXIS_tvalid("S07_AXIS_tvalid"), S07_AXIS_tready("S07_AXIS_tready"), S08_AXIS_tdata("S08_AXIS_tdata"), S08_AXIS_tlast("S08_AXIS_tlast"), S08_AXIS_tvalid("S08_AXIS_tvalid"), S08_AXIS_tready("S08_AXIS_tready"), S09_AXIS_tdata("S09_AXIS_tdata"), S09_AXIS_tlast("S09_AXIS_tlast"), S09_AXIS_tvalid("S09_AXIS_tvalid"), S09_AXIS_tready("S09_AXIS_tready"), S10_AXIS_tdata("S10_AXIS_tdata"), S10_AXIS_tlast("S10_AXIS_tlast"), S10_AXIS_tvalid("S10_AXIS_tvalid"), S10_AXIS_tready("S10_AXIS_tready"), aclk0("aclk0"), aresetn0("aresetn0")
{

  // initialize pins
  mp_impl->s00_axi_aclk(s00_axi_aclk);
  mp_impl->aclk0(aclk0);
  mp_impl->aresetn0(aresetn0);

  // initialize transactors
  mp_S00_AXI_transactor = NULL;
  mp_S00_AXI_awvalid_converter = NULL;
  mp_S00_AXI_awready_converter = NULL;
  mp_S00_AXI_wlast_converter = NULL;
  mp_S00_AXI_wvalid_converter = NULL;
  mp_S00_AXI_wready_converter = NULL;
  mp_S00_AXI_bvalid_converter = NULL;
  mp_S00_AXI_bready_converter = NULL;
  mp_S00_AXI_arvalid_converter = NULL;
  mp_S00_AXI_arready_converter = NULL;
  mp_S00_AXI_rlast_converter = NULL;
  mp_S00_AXI_rvalid_converter = NULL;
  mp_S00_AXI_rready_converter = NULL;
  mp_M00_AXIS_transactor = NULL;
  mp_M00_AXIS_tlast_converter = NULL;
  mp_M00_AXIS_tvalid_converter = NULL;
  mp_M00_AXIS_tready_converter = NULL;
  mp_M01_AXIS_transactor = NULL;
  mp_M01_AXIS_tlast_converter = NULL;
  mp_M01_AXIS_tvalid_converter = NULL;
  mp_M01_AXIS_tready_converter = NULL;
  mp_M02_AXIS_transactor = NULL;
  mp_M02_AXIS_tlast_converter = NULL;
  mp_M02_AXIS_tvalid_converter = NULL;
  mp_M02_AXIS_tready_converter = NULL;
  mp_M03_AXIS_transactor = NULL;
  mp_M03_AXIS_tlast_converter = NULL;
  mp_M03_AXIS_tvalid_converter = NULL;
  mp_M03_AXIS_tready_converter = NULL;
  mp_M04_AXIS_transactor = NULL;
  mp_M04_AXIS_tlast_converter = NULL;
  mp_M04_AXIS_tvalid_converter = NULL;
  mp_M04_AXIS_tready_converter = NULL;
  mp_M05_AXIS_transactor = NULL;
  mp_M05_AXIS_tlast_converter = NULL;
  mp_M05_AXIS_tvalid_converter = NULL;
  mp_M05_AXIS_tready_converter = NULL;
  mp_M06_AXIS_transactor = NULL;
  mp_M06_AXIS_tlast_converter = NULL;
  mp_M06_AXIS_tvalid_converter = NULL;
  mp_M06_AXIS_tready_converter = NULL;
  mp_M07_AXIS_transactor = NULL;
  mp_M07_AXIS_tlast_converter = NULL;
  mp_M07_AXIS_tvalid_converter = NULL;
  mp_M07_AXIS_tready_converter = NULL;
  mp_M08_AXIS_transactor = NULL;
  mp_M08_AXIS_tlast_converter = NULL;
  mp_M08_AXIS_tvalid_converter = NULL;
  mp_M08_AXIS_tready_converter = NULL;
  mp_M09_AXIS_transactor = NULL;
  mp_M09_AXIS_tlast_converter = NULL;
  mp_M09_AXIS_tvalid_converter = NULL;
  mp_M09_AXIS_tready_converter = NULL;
  mp_M10_AXIS_transactor = NULL;
  mp_M10_AXIS_tlast_converter = NULL;
  mp_M10_AXIS_tvalid_converter = NULL;
  mp_M10_AXIS_tready_converter = NULL;
  mp_S00_AXIS_transactor = NULL;
  mp_S00_AXIS_tlast_converter = NULL;
  mp_S00_AXIS_tvalid_converter = NULL;
  mp_S00_AXIS_tready_converter = NULL;
  mp_S01_AXIS_transactor = NULL;
  mp_S01_AXIS_tlast_converter = NULL;
  mp_S01_AXIS_tvalid_converter = NULL;
  mp_S01_AXIS_tready_converter = NULL;
  mp_S02_AXIS_transactor = NULL;
  mp_S02_AXIS_tlast_converter = NULL;
  mp_S02_AXIS_tvalid_converter = NULL;
  mp_S02_AXIS_tready_converter = NULL;
  mp_S03_AXIS_transactor = NULL;
  mp_S03_AXIS_tlast_converter = NULL;
  mp_S03_AXIS_tvalid_converter = NULL;
  mp_S03_AXIS_tready_converter = NULL;
  mp_S04_AXIS_transactor = NULL;
  mp_S04_AXIS_tlast_converter = NULL;
  mp_S04_AXIS_tvalid_converter = NULL;
  mp_S04_AXIS_tready_converter = NULL;
  mp_S05_AXIS_transactor = NULL;
  mp_S05_AXIS_tlast_converter = NULL;
  mp_S05_AXIS_tvalid_converter = NULL;
  mp_S05_AXIS_tready_converter = NULL;
  mp_S06_AXIS_transactor = NULL;
  mp_S06_AXIS_tlast_converter = NULL;
  mp_S06_AXIS_tvalid_converter = NULL;
  mp_S06_AXIS_tready_converter = NULL;
  mp_S07_AXIS_transactor = NULL;
  mp_S07_AXIS_tlast_converter = NULL;
  mp_S07_AXIS_tvalid_converter = NULL;
  mp_S07_AXIS_tready_converter = NULL;
  mp_S08_AXIS_transactor = NULL;
  mp_S08_AXIS_tlast_converter = NULL;
  mp_S08_AXIS_tvalid_converter = NULL;
  mp_S08_AXIS_tready_converter = NULL;
  mp_S09_AXIS_transactor = NULL;
  mp_S09_AXIS_tlast_converter = NULL;
  mp_S09_AXIS_tvalid_converter = NULL;
  mp_S09_AXIS_tready_converter = NULL;
  mp_S10_AXIS_transactor = NULL;
  mp_S10_AXIS_tlast_converter = NULL;
  mp_S10_AXIS_tvalid_converter = NULL;
  mp_S10_AXIS_tready_converter = NULL;

  // initialize socket stubs

}

void integration_platform_ai_engine_0_0::before_end_of_elaboration()
{
  // configure 'S00_AXI' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXI_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXI' transactor parameters
    xsc::common_cpp::properties S00_AXI_transactor_param_props;
    S00_AXI_transactor_param_props.addLong("DATA_WIDTH", "128");
    S00_AXI_transactor_param_props.addLong("FREQ_HZ", "1250000000");
    S00_AXI_transactor_param_props.addLong("ID_WIDTH", "16");
    S00_AXI_transactor_param_props.addLong("ADDR_WIDTH", "42");
    S00_AXI_transactor_param_props.addLong("AWUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("ARUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("RUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("BUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("HAS_BURST", "1");
    S00_AXI_transactor_param_props.addLong("HAS_LOCK", "1");
    S00_AXI_transactor_param_props.addLong("HAS_PROT", "1");
    S00_AXI_transactor_param_props.addLong("HAS_CACHE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_QOS", "1");
    S00_AXI_transactor_param_props.addLong("HAS_REGION", "1");
    S00_AXI_transactor_param_props.addLong("HAS_WSTRB", "1");
    S00_AXI_transactor_param_props.addLong("HAS_BRESP", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RRESP", "1");
    S00_AXI_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    S00_AXI_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    S00_AXI_transactor_param_props.addLong("NUM_READ_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("HAS_SIZE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXI_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXI_transactor_param_props.addString("PROTOCOL", "AXI4");
    S00_AXI_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    S00_AXI_transactor_param_props.addString("CLK_DOMAIN", "bd_39e0_noc_ai_mm_0_0_s_axi_aclk");
    S00_AXI_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXI_transactor_param_props.addString("CATEGORY", "NOC");
    S00_AXI_transactor_param_props.addString("PHYSICAL_CHANNEL", "NOC_NSU_TO_AIE");

    mp_S00_AXI_transactor = new xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>("S00_AXI_transactor", S00_AXI_transactor_param_props);

    // S00_AXI' transactor ports

    mp_S00_AXI_transactor->AWID(S00_AXI_awid);
    mp_S00_AXI_transactor->AWADDR(S00_AXI_awaddr);
    mp_S00_AXI_transactor->AWLEN(S00_AXI_awlen);
    mp_S00_AXI_transactor->AWSIZE(S00_AXI_awsize);
    mp_S00_AXI_transactor->AWBURST(S00_AXI_awburst);
    mp_S00_AXI_transactor->AWLOCK(S00_AXI_awlock);
    mp_S00_AXI_transactor->AWCACHE(S00_AXI_awcache);
    mp_S00_AXI_transactor->AWPROT(S00_AXI_awprot);
    mp_S00_AXI_transactor->AWREGION(S00_AXI_awregion);
    mp_S00_AXI_transactor->AWQOS(S00_AXI_awqos);
    mp_S00_AXI_awvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_awvalid_converter");
    mp_S00_AXI_awvalid_converter->vector_in(S00_AXI_awvalid);
    mp_S00_AXI_awvalid_converter->scalar_out(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_transactor->AWVALID(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_awready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_awready_converter");
    mp_S00_AXI_awready_converter->scalar_in(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_awready_converter->vector_out(S00_AXI_awready);
    mp_S00_AXI_transactor->AWREADY(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_transactor->WDATA(S00_AXI_wdata);
    mp_S00_AXI_transactor->WSTRB(S00_AXI_wstrb);
    mp_S00_AXI_wlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wlast_converter");
    mp_S00_AXI_wlast_converter->vector_in(S00_AXI_wlast);
    mp_S00_AXI_wlast_converter->scalar_out(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WLAST(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WUSER(S00_AXI_wuser);
    mp_S00_AXI_wvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wvalid_converter");
    mp_S00_AXI_wvalid_converter->vector_in(S00_AXI_wvalid);
    mp_S00_AXI_wvalid_converter->scalar_out(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_transactor->WVALID(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_wready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_wready_converter");
    mp_S00_AXI_wready_converter->scalar_in(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_wready_converter->vector_out(S00_AXI_wready);
    mp_S00_AXI_transactor->WREADY(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_transactor->BID(S00_AXI_bid);
    mp_S00_AXI_transactor->BRESP(S00_AXI_bresp);
    mp_S00_AXI_bvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_bvalid_converter");
    mp_S00_AXI_bvalid_converter->scalar_in(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bvalid_converter->vector_out(S00_AXI_bvalid);
    mp_S00_AXI_transactor->BVALID(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_bready_converter");
    mp_S00_AXI_bready_converter->vector_in(S00_AXI_bready);
    mp_S00_AXI_bready_converter->scalar_out(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->BREADY(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->ARID(S00_AXI_arid);
    mp_S00_AXI_transactor->ARADDR(S00_AXI_araddr);
    mp_S00_AXI_transactor->ARLEN(S00_AXI_arlen);
    mp_S00_AXI_transactor->ARSIZE(S00_AXI_arsize);
    mp_S00_AXI_transactor->ARBURST(S00_AXI_arburst);
    mp_S00_AXI_transactor->ARLOCK(S00_AXI_arlock);
    mp_S00_AXI_transactor->ARCACHE(S00_AXI_arcache);
    mp_S00_AXI_transactor->ARPROT(S00_AXI_arprot);
    mp_S00_AXI_transactor->ARREGION(S00_AXI_arregion);
    mp_S00_AXI_transactor->ARQOS(S00_AXI_arqos);
    mp_S00_AXI_arvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_arvalid_converter");
    mp_S00_AXI_arvalid_converter->vector_in(S00_AXI_arvalid);
    mp_S00_AXI_arvalid_converter->scalar_out(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_transactor->ARVALID(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_arready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_arready_converter");
    mp_S00_AXI_arready_converter->scalar_in(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_arready_converter->vector_out(S00_AXI_arready);
    mp_S00_AXI_transactor->ARREADY(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_transactor->RID(S00_AXI_rid);
    mp_S00_AXI_transactor->RDATA(S00_AXI_rdata);
    mp_S00_AXI_transactor->RRESP(S00_AXI_rresp);
    mp_S00_AXI_rlast_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rlast_converter");
    mp_S00_AXI_rlast_converter->scalar_in(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_rlast_converter->vector_out(S00_AXI_rlast);
    mp_S00_AXI_transactor->RLAST(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_transactor->RUSER(S00_AXI_ruser);
    mp_S00_AXI_rvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rvalid_converter");
    mp_S00_AXI_rvalid_converter->scalar_in(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rvalid_converter->vector_out(S00_AXI_rvalid);
    mp_S00_AXI_transactor->RVALID(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_rready_converter");
    mp_S00_AXI_rready_converter->vector_in(S00_AXI_rready);
    mp_S00_AXI_rready_converter->scalar_out(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->RREADY(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->CLK(s00_axi_aclk);
    mp_S00_AXI_transactor->RST(aresetn0);

    // S00_AXI' transactor sockets

    mp_impl->S00_AXI_tlm_aximm_read_socket->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_impl->S00_AXI_tlm_aximm_write_socket->bind(*(mp_S00_AXI_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'M00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M00_AXIS' transactor parameters
    xsc::common_cpp::properties M00_AXIS_transactor_param_props;
    M00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M00_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M00_AXIS_transactor", M00_AXIS_transactor_param_props);

    // M00_AXIS' transactor ports

    mp_M00_AXIS_transactor->TDATA(M00_AXIS_tdata);
    mp_M00_AXIS_transactor->TKEEP(M00_AXIS_tkeep);
    mp_M00_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tlast_converter");
    mp_M00_AXIS_tlast_converter->scalar_in(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tlast_converter->vector_out(M00_AXIS_tlast);
    mp_M00_AXIS_transactor->TLAST(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tvalid_converter");
    mp_M00_AXIS_tvalid_converter->scalar_in(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tvalid_converter->vector_out(M00_AXIS_tvalid);
    mp_M00_AXIS_transactor->TVALID(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M00_AXIS_tready_converter");
    mp_M00_AXIS_tready_converter->vector_in(M00_AXIS_tready);
    mp_M00_AXIS_tready_converter->scalar_out(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->TREADY(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->CLK(aclk0);
    mp_M00_AXIS_transactor->RST(aresetn0);

    // M00_AXIS' transactor sockets

    mp_impl->M00_AXIS_tlm_axis_socket->bind(*(mp_M00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M01_AXIS' transactor parameters
    xsc::common_cpp::properties M01_AXIS_transactor_param_props;
    M01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M01_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M01_AXIS_transactor", M01_AXIS_transactor_param_props);

    // M01_AXIS' transactor ports

    mp_M01_AXIS_transactor->TDATA(M01_AXIS_tdata);
    mp_M01_AXIS_transactor->TKEEP(M01_AXIS_tkeep);
    mp_M01_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tlast_converter");
    mp_M01_AXIS_tlast_converter->scalar_in(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tlast_converter->vector_out(M01_AXIS_tlast);
    mp_M01_AXIS_transactor->TLAST(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tvalid_converter");
    mp_M01_AXIS_tvalid_converter->scalar_in(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tvalid_converter->vector_out(M01_AXIS_tvalid);
    mp_M01_AXIS_transactor->TVALID(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M01_AXIS_tready_converter");
    mp_M01_AXIS_tready_converter->vector_in(M01_AXIS_tready);
    mp_M01_AXIS_tready_converter->scalar_out(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->TREADY(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->CLK(aclk0);
    mp_M01_AXIS_transactor->RST(aresetn0);

    // M01_AXIS' transactor sockets

    mp_impl->M01_AXIS_tlm_axis_socket->bind(*(mp_M01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M02_AXIS' transactor parameters
    xsc::common_cpp::properties M02_AXIS_transactor_param_props;
    M02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M02_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M02_AXIS_transactor", M02_AXIS_transactor_param_props);

    // M02_AXIS' transactor ports

    mp_M02_AXIS_transactor->TDATA(M02_AXIS_tdata);
    mp_M02_AXIS_transactor->TKEEP(M02_AXIS_tkeep);
    mp_M02_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tlast_converter");
    mp_M02_AXIS_tlast_converter->scalar_in(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tlast_converter->vector_out(M02_AXIS_tlast);
    mp_M02_AXIS_transactor->TLAST(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tvalid_converter");
    mp_M02_AXIS_tvalid_converter->scalar_in(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tvalid_converter->vector_out(M02_AXIS_tvalid);
    mp_M02_AXIS_transactor->TVALID(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M02_AXIS_tready_converter");
    mp_M02_AXIS_tready_converter->vector_in(M02_AXIS_tready);
    mp_M02_AXIS_tready_converter->scalar_out(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->TREADY(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->CLK(aclk0);
    mp_M02_AXIS_transactor->RST(aresetn0);

    // M02_AXIS' transactor sockets

    mp_impl->M02_AXIS_tlm_axis_socket->bind(*(mp_M02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M03_AXIS' transactor parameters
    xsc::common_cpp::properties M03_AXIS_transactor_param_props;
    M03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M03_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M03_AXIS_transactor", M03_AXIS_transactor_param_props);

    // M03_AXIS' transactor ports

    mp_M03_AXIS_transactor->TDATA(M03_AXIS_tdata);
    mp_M03_AXIS_transactor->TKEEP(M03_AXIS_tkeep);
    mp_M03_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tlast_converter");
    mp_M03_AXIS_tlast_converter->scalar_in(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tlast_converter->vector_out(M03_AXIS_tlast);
    mp_M03_AXIS_transactor->TLAST(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tvalid_converter");
    mp_M03_AXIS_tvalid_converter->scalar_in(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tvalid_converter->vector_out(M03_AXIS_tvalid);
    mp_M03_AXIS_transactor->TVALID(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M03_AXIS_tready_converter");
    mp_M03_AXIS_tready_converter->vector_in(M03_AXIS_tready);
    mp_M03_AXIS_tready_converter->scalar_out(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->TREADY(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->CLK(aclk0);
    mp_M03_AXIS_transactor->RST(aresetn0);

    // M03_AXIS' transactor sockets

    mp_impl->M03_AXIS_tlm_axis_socket->bind(*(mp_M03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M04_AXIS' transactor parameters
    xsc::common_cpp::properties M04_AXIS_transactor_param_props;
    M04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M04_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M04_AXIS_transactor", M04_AXIS_transactor_param_props);

    // M04_AXIS' transactor ports

    mp_M04_AXIS_transactor->TDATA(M04_AXIS_tdata);
    mp_M04_AXIS_transactor->TKEEP(M04_AXIS_tkeep);
    mp_M04_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tlast_converter");
    mp_M04_AXIS_tlast_converter->scalar_in(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tlast_converter->vector_out(M04_AXIS_tlast);
    mp_M04_AXIS_transactor->TLAST(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tvalid_converter");
    mp_M04_AXIS_tvalid_converter->scalar_in(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tvalid_converter->vector_out(M04_AXIS_tvalid);
    mp_M04_AXIS_transactor->TVALID(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M04_AXIS_tready_converter");
    mp_M04_AXIS_tready_converter->vector_in(M04_AXIS_tready);
    mp_M04_AXIS_tready_converter->scalar_out(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->TREADY(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->CLK(aclk0);
    mp_M04_AXIS_transactor->RST(aresetn0);

    // M04_AXIS' transactor sockets

    mp_impl->M04_AXIS_tlm_axis_socket->bind(*(mp_M04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M05_AXIS' transactor parameters
    xsc::common_cpp::properties M05_AXIS_transactor_param_props;
    M05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M05_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M05_AXIS_transactor", M05_AXIS_transactor_param_props);

    // M05_AXIS' transactor ports

    mp_M05_AXIS_transactor->TDATA(M05_AXIS_tdata);
    mp_M05_AXIS_transactor->TKEEP(M05_AXIS_tkeep);
    mp_M05_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tlast_converter");
    mp_M05_AXIS_tlast_converter->scalar_in(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tlast_converter->vector_out(M05_AXIS_tlast);
    mp_M05_AXIS_transactor->TLAST(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tvalid_converter");
    mp_M05_AXIS_tvalid_converter->scalar_in(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tvalid_converter->vector_out(M05_AXIS_tvalid);
    mp_M05_AXIS_transactor->TVALID(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M05_AXIS_tready_converter");
    mp_M05_AXIS_tready_converter->vector_in(M05_AXIS_tready);
    mp_M05_AXIS_tready_converter->scalar_out(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->TREADY(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->CLK(aclk0);
    mp_M05_AXIS_transactor->RST(aresetn0);

    // M05_AXIS' transactor sockets

    mp_impl->M05_AXIS_tlm_axis_socket->bind(*(mp_M05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M06_AXIS' transactor parameters
    xsc::common_cpp::properties M06_AXIS_transactor_param_props;
    M06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M06_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M06_AXIS_transactor", M06_AXIS_transactor_param_props);

    // M06_AXIS' transactor ports

    mp_M06_AXIS_transactor->TDATA(M06_AXIS_tdata);
    mp_M06_AXIS_transactor->TKEEP(M06_AXIS_tkeep);
    mp_M06_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tlast_converter");
    mp_M06_AXIS_tlast_converter->scalar_in(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tlast_converter->vector_out(M06_AXIS_tlast);
    mp_M06_AXIS_transactor->TLAST(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tvalid_converter");
    mp_M06_AXIS_tvalid_converter->scalar_in(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tvalid_converter->vector_out(M06_AXIS_tvalid);
    mp_M06_AXIS_transactor->TVALID(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M06_AXIS_tready_converter");
    mp_M06_AXIS_tready_converter->vector_in(M06_AXIS_tready);
    mp_M06_AXIS_tready_converter->scalar_out(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->TREADY(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->CLK(aclk0);
    mp_M06_AXIS_transactor->RST(aresetn0);

    // M06_AXIS' transactor sockets

    mp_impl->M06_AXIS_tlm_axis_socket->bind(*(mp_M06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M07_AXIS' transactor parameters
    xsc::common_cpp::properties M07_AXIS_transactor_param_props;
    M07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M07_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M07_AXIS_transactor", M07_AXIS_transactor_param_props);

    // M07_AXIS' transactor ports

    mp_M07_AXIS_transactor->TDATA(M07_AXIS_tdata);
    mp_M07_AXIS_transactor->TKEEP(M07_AXIS_tkeep);
    mp_M07_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tlast_converter");
    mp_M07_AXIS_tlast_converter->scalar_in(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tlast_converter->vector_out(M07_AXIS_tlast);
    mp_M07_AXIS_transactor->TLAST(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tvalid_converter");
    mp_M07_AXIS_tvalid_converter->scalar_in(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tvalid_converter->vector_out(M07_AXIS_tvalid);
    mp_M07_AXIS_transactor->TVALID(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M07_AXIS_tready_converter");
    mp_M07_AXIS_tready_converter->vector_in(M07_AXIS_tready);
    mp_M07_AXIS_tready_converter->scalar_out(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->TREADY(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->CLK(aclk0);
    mp_M07_AXIS_transactor->RST(aresetn0);

    // M07_AXIS' transactor sockets

    mp_impl->M07_AXIS_tlm_axis_socket->bind(*(mp_M07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M08_AXIS' transactor parameters
    xsc::common_cpp::properties M08_AXIS_transactor_param_props;
    M08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M08_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M08_AXIS_transactor", M08_AXIS_transactor_param_props);

    // M08_AXIS' transactor ports

    mp_M08_AXIS_transactor->TDATA(M08_AXIS_tdata);
    mp_M08_AXIS_transactor->TKEEP(M08_AXIS_tkeep);
    mp_M08_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tlast_converter");
    mp_M08_AXIS_tlast_converter->scalar_in(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tlast_converter->vector_out(M08_AXIS_tlast);
    mp_M08_AXIS_transactor->TLAST(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tvalid_converter");
    mp_M08_AXIS_tvalid_converter->scalar_in(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tvalid_converter->vector_out(M08_AXIS_tvalid);
    mp_M08_AXIS_transactor->TVALID(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M08_AXIS_tready_converter");
    mp_M08_AXIS_tready_converter->vector_in(M08_AXIS_tready);
    mp_M08_AXIS_tready_converter->scalar_out(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->TREADY(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->CLK(aclk0);
    mp_M08_AXIS_transactor->RST(aresetn0);

    // M08_AXIS' transactor sockets

    mp_impl->M08_AXIS_tlm_axis_socket->bind(*(mp_M08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M09_AXIS' transactor parameters
    xsc::common_cpp::properties M09_AXIS_transactor_param_props;
    M09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M09_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M09_AXIS_transactor", M09_AXIS_transactor_param_props);

    // M09_AXIS' transactor ports

    mp_M09_AXIS_transactor->TDATA(M09_AXIS_tdata);
    mp_M09_AXIS_transactor->TKEEP(M09_AXIS_tkeep);
    mp_M09_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tlast_converter");
    mp_M09_AXIS_tlast_converter->scalar_in(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tlast_converter->vector_out(M09_AXIS_tlast);
    mp_M09_AXIS_transactor->TLAST(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tvalid_converter");
    mp_M09_AXIS_tvalid_converter->scalar_in(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tvalid_converter->vector_out(M09_AXIS_tvalid);
    mp_M09_AXIS_transactor->TVALID(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M09_AXIS_tready_converter");
    mp_M09_AXIS_tready_converter->vector_in(M09_AXIS_tready);
    mp_M09_AXIS_tready_converter->scalar_out(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->TREADY(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->CLK(aclk0);
    mp_M09_AXIS_transactor->RST(aresetn0);

    // M09_AXIS' transactor sockets

    mp_impl->M09_AXIS_tlm_axis_socket->bind(*(mp_M09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M10_AXIS' transactor parameters
    xsc::common_cpp::properties M10_AXIS_transactor_param_props;
    M10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M10_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M10_AXIS_transactor", M10_AXIS_transactor_param_props);

    // M10_AXIS' transactor ports

    mp_M10_AXIS_transactor->TDATA(M10_AXIS_tdata);
    mp_M10_AXIS_transactor->TKEEP(M10_AXIS_tkeep);
    mp_M10_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tlast_converter");
    mp_M10_AXIS_tlast_converter->scalar_in(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tlast_converter->vector_out(M10_AXIS_tlast);
    mp_M10_AXIS_transactor->TLAST(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tvalid_converter");
    mp_M10_AXIS_tvalid_converter->scalar_in(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tvalid_converter->vector_out(M10_AXIS_tvalid);
    mp_M10_AXIS_transactor->TVALID(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M10_AXIS_tready_converter");
    mp_M10_AXIS_tready_converter->vector_in(M10_AXIS_tready);
    mp_M10_AXIS_tready_converter->scalar_out(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->TREADY(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->CLK(aclk0);
    mp_M10_AXIS_transactor->RST(aresetn0);

    // M10_AXIS' transactor sockets

    mp_impl->M10_AXIS_tlm_axis_socket->bind(*(mp_M10_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXIS' transactor parameters
    xsc::common_cpp::properties S00_AXIS_transactor_param_props;
    S00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S00_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S00_AXIS_transactor", S00_AXIS_transactor_param_props);

    // S00_AXIS' transactor ports

    mp_S00_AXIS_transactor->TDATA(S00_AXIS_tdata);
    mp_S00_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tlast_converter");
    mp_S00_AXIS_tlast_converter->vector_in(S00_AXIS_tlast);
    mp_S00_AXIS_tlast_converter->scalar_out(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_transactor->TLAST(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tvalid_converter");
    mp_S00_AXIS_tvalid_converter->vector_in(S00_AXIS_tvalid);
    mp_S00_AXIS_tvalid_converter->scalar_out(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_transactor->TVALID(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXIS_tready_converter");
    mp_S00_AXIS_tready_converter->scalar_in(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_tready_converter->vector_out(S00_AXIS_tready);
    mp_S00_AXIS_transactor->TREADY(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_transactor->CLK(aclk0);
    mp_S00_AXIS_transactor->RST(aresetn0);

    // S00_AXIS' transactor sockets

    mp_impl->S00_AXIS_tlm_axis_socket->bind(*(mp_S00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S01_AXIS' transactor parameters
    xsc::common_cpp::properties S01_AXIS_transactor_param_props;
    S01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S01_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S01_AXIS_transactor", S01_AXIS_transactor_param_props);

    // S01_AXIS' transactor ports

    mp_S01_AXIS_transactor->TDATA(S01_AXIS_tdata);
    mp_S01_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tlast_converter");
    mp_S01_AXIS_tlast_converter->vector_in(S01_AXIS_tlast);
    mp_S01_AXIS_tlast_converter->scalar_out(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_transactor->TLAST(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tvalid_converter");
    mp_S01_AXIS_tvalid_converter->vector_in(S01_AXIS_tvalid);
    mp_S01_AXIS_tvalid_converter->scalar_out(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_transactor->TVALID(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S01_AXIS_tready_converter");
    mp_S01_AXIS_tready_converter->scalar_in(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_tready_converter->vector_out(S01_AXIS_tready);
    mp_S01_AXIS_transactor->TREADY(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_transactor->CLK(aclk0);
    mp_S01_AXIS_transactor->RST(aresetn0);

    // S01_AXIS' transactor sockets

    mp_impl->S01_AXIS_tlm_axis_socket->bind(*(mp_S01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S02_AXIS' transactor parameters
    xsc::common_cpp::properties S02_AXIS_transactor_param_props;
    S02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S02_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S02_AXIS_transactor", S02_AXIS_transactor_param_props);

    // S02_AXIS' transactor ports

    mp_S02_AXIS_transactor->TDATA(S02_AXIS_tdata);
    mp_S02_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tlast_converter");
    mp_S02_AXIS_tlast_converter->vector_in(S02_AXIS_tlast);
    mp_S02_AXIS_tlast_converter->scalar_out(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_transactor->TLAST(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tvalid_converter");
    mp_S02_AXIS_tvalid_converter->vector_in(S02_AXIS_tvalid);
    mp_S02_AXIS_tvalid_converter->scalar_out(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_transactor->TVALID(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S02_AXIS_tready_converter");
    mp_S02_AXIS_tready_converter->scalar_in(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_tready_converter->vector_out(S02_AXIS_tready);
    mp_S02_AXIS_transactor->TREADY(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_transactor->CLK(aclk0);
    mp_S02_AXIS_transactor->RST(aresetn0);

    // S02_AXIS' transactor sockets

    mp_impl->S02_AXIS_tlm_axis_socket->bind(*(mp_S02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S03_AXIS' transactor parameters
    xsc::common_cpp::properties S03_AXIS_transactor_param_props;
    S03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S03_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S03_AXIS_transactor", S03_AXIS_transactor_param_props);

    // S03_AXIS' transactor ports

    mp_S03_AXIS_transactor->TDATA(S03_AXIS_tdata);
    mp_S03_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tlast_converter");
    mp_S03_AXIS_tlast_converter->vector_in(S03_AXIS_tlast);
    mp_S03_AXIS_tlast_converter->scalar_out(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_transactor->TLAST(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tvalid_converter");
    mp_S03_AXIS_tvalid_converter->vector_in(S03_AXIS_tvalid);
    mp_S03_AXIS_tvalid_converter->scalar_out(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_transactor->TVALID(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S03_AXIS_tready_converter");
    mp_S03_AXIS_tready_converter->scalar_in(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_tready_converter->vector_out(S03_AXIS_tready);
    mp_S03_AXIS_transactor->TREADY(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_transactor->CLK(aclk0);
    mp_S03_AXIS_transactor->RST(aresetn0);

    // S03_AXIS' transactor sockets

    mp_impl->S03_AXIS_tlm_axis_socket->bind(*(mp_S03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S04_AXIS' transactor parameters
    xsc::common_cpp::properties S04_AXIS_transactor_param_props;
    S04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S04_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S04_AXIS_transactor", S04_AXIS_transactor_param_props);

    // S04_AXIS' transactor ports

    mp_S04_AXIS_transactor->TDATA(S04_AXIS_tdata);
    mp_S04_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tlast_converter");
    mp_S04_AXIS_tlast_converter->vector_in(S04_AXIS_tlast);
    mp_S04_AXIS_tlast_converter->scalar_out(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_transactor->TLAST(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tvalid_converter");
    mp_S04_AXIS_tvalid_converter->vector_in(S04_AXIS_tvalid);
    mp_S04_AXIS_tvalid_converter->scalar_out(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_transactor->TVALID(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S04_AXIS_tready_converter");
    mp_S04_AXIS_tready_converter->scalar_in(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_tready_converter->vector_out(S04_AXIS_tready);
    mp_S04_AXIS_transactor->TREADY(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_transactor->CLK(aclk0);
    mp_S04_AXIS_transactor->RST(aresetn0);

    // S04_AXIS' transactor sockets

    mp_impl->S04_AXIS_tlm_axis_socket->bind(*(mp_S04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S05_AXIS' transactor parameters
    xsc::common_cpp::properties S05_AXIS_transactor_param_props;
    S05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S05_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S05_AXIS_transactor", S05_AXIS_transactor_param_props);

    // S05_AXIS' transactor ports

    mp_S05_AXIS_transactor->TDATA(S05_AXIS_tdata);
    mp_S05_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tlast_converter");
    mp_S05_AXIS_tlast_converter->vector_in(S05_AXIS_tlast);
    mp_S05_AXIS_tlast_converter->scalar_out(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_transactor->TLAST(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tvalid_converter");
    mp_S05_AXIS_tvalid_converter->vector_in(S05_AXIS_tvalid);
    mp_S05_AXIS_tvalid_converter->scalar_out(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_transactor->TVALID(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S05_AXIS_tready_converter");
    mp_S05_AXIS_tready_converter->scalar_in(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_tready_converter->vector_out(S05_AXIS_tready);
    mp_S05_AXIS_transactor->TREADY(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_transactor->CLK(aclk0);
    mp_S05_AXIS_transactor->RST(aresetn0);

    // S05_AXIS' transactor sockets

    mp_impl->S05_AXIS_tlm_axis_socket->bind(*(mp_S05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S06_AXIS' transactor parameters
    xsc::common_cpp::properties S06_AXIS_transactor_param_props;
    S06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S06_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S06_AXIS_transactor", S06_AXIS_transactor_param_props);

    // S06_AXIS' transactor ports

    mp_S06_AXIS_transactor->TDATA(S06_AXIS_tdata);
    mp_S06_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tlast_converter");
    mp_S06_AXIS_tlast_converter->vector_in(S06_AXIS_tlast);
    mp_S06_AXIS_tlast_converter->scalar_out(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_transactor->TLAST(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tvalid_converter");
    mp_S06_AXIS_tvalid_converter->vector_in(S06_AXIS_tvalid);
    mp_S06_AXIS_tvalid_converter->scalar_out(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_transactor->TVALID(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S06_AXIS_tready_converter");
    mp_S06_AXIS_tready_converter->scalar_in(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_tready_converter->vector_out(S06_AXIS_tready);
    mp_S06_AXIS_transactor->TREADY(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_transactor->CLK(aclk0);
    mp_S06_AXIS_transactor->RST(aresetn0);

    // S06_AXIS' transactor sockets

    mp_impl->S06_AXIS_tlm_axis_socket->bind(*(mp_S06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S07_AXIS' transactor parameters
    xsc::common_cpp::properties S07_AXIS_transactor_param_props;
    S07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S07_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S07_AXIS_transactor", S07_AXIS_transactor_param_props);

    // S07_AXIS' transactor ports

    mp_S07_AXIS_transactor->TDATA(S07_AXIS_tdata);
    mp_S07_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tlast_converter");
    mp_S07_AXIS_tlast_converter->vector_in(S07_AXIS_tlast);
    mp_S07_AXIS_tlast_converter->scalar_out(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_transactor->TLAST(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tvalid_converter");
    mp_S07_AXIS_tvalid_converter->vector_in(S07_AXIS_tvalid);
    mp_S07_AXIS_tvalid_converter->scalar_out(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_transactor->TVALID(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S07_AXIS_tready_converter");
    mp_S07_AXIS_tready_converter->scalar_in(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_tready_converter->vector_out(S07_AXIS_tready);
    mp_S07_AXIS_transactor->TREADY(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_transactor->CLK(aclk0);
    mp_S07_AXIS_transactor->RST(aresetn0);

    // S07_AXIS' transactor sockets

    mp_impl->S07_AXIS_tlm_axis_socket->bind(*(mp_S07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S08_AXIS' transactor parameters
    xsc::common_cpp::properties S08_AXIS_transactor_param_props;
    S08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S08_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S08_AXIS_transactor", S08_AXIS_transactor_param_props);

    // S08_AXIS' transactor ports

    mp_S08_AXIS_transactor->TDATA(S08_AXIS_tdata);
    mp_S08_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tlast_converter");
    mp_S08_AXIS_tlast_converter->vector_in(S08_AXIS_tlast);
    mp_S08_AXIS_tlast_converter->scalar_out(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_transactor->TLAST(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tvalid_converter");
    mp_S08_AXIS_tvalid_converter->vector_in(S08_AXIS_tvalid);
    mp_S08_AXIS_tvalid_converter->scalar_out(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_transactor->TVALID(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S08_AXIS_tready_converter");
    mp_S08_AXIS_tready_converter->scalar_in(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_tready_converter->vector_out(S08_AXIS_tready);
    mp_S08_AXIS_transactor->TREADY(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_transactor->CLK(aclk0);
    mp_S08_AXIS_transactor->RST(aresetn0);

    // S08_AXIS' transactor sockets

    mp_impl->S08_AXIS_tlm_axis_socket->bind(*(mp_S08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S09_AXIS' transactor parameters
    xsc::common_cpp::properties S09_AXIS_transactor_param_props;
    S09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S09_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S09_AXIS_transactor", S09_AXIS_transactor_param_props);

    // S09_AXIS' transactor ports

    mp_S09_AXIS_transactor->TDATA(S09_AXIS_tdata);
    mp_S09_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tlast_converter");
    mp_S09_AXIS_tlast_converter->vector_in(S09_AXIS_tlast);
    mp_S09_AXIS_tlast_converter->scalar_out(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_transactor->TLAST(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tvalid_converter");
    mp_S09_AXIS_tvalid_converter->vector_in(S09_AXIS_tvalid);
    mp_S09_AXIS_tvalid_converter->scalar_out(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_transactor->TVALID(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S09_AXIS_tready_converter");
    mp_S09_AXIS_tready_converter->scalar_in(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_tready_converter->vector_out(S09_AXIS_tready);
    mp_S09_AXIS_transactor->TREADY(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_transactor->CLK(aclk0);
    mp_S09_AXIS_transactor->RST(aresetn0);

    // S09_AXIS' transactor sockets

    mp_impl->S09_AXIS_tlm_axis_socket->bind(*(mp_S09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S10_AXIS' transactor parameters
    xsc::common_cpp::properties S10_AXIS_transactor_param_props;
    S10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S10_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S10_AXIS_transactor", S10_AXIS_transactor_param_props);

    // S10_AXIS' transactor ports

    mp_S10_AXIS_transactor->TDATA(S10_AXIS_tdata);
    mp_S10_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tlast_converter");
    mp_S10_AXIS_tlast_converter->vector_in(S10_AXIS_tlast);
    mp_S10_AXIS_tlast_converter->scalar_out(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_transactor->TLAST(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tvalid_converter");
    mp_S10_AXIS_tvalid_converter->vector_in(S10_AXIS_tvalid);
    mp_S10_AXIS_tvalid_converter->scalar_out(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_transactor->TVALID(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S10_AXIS_tready_converter");
    mp_S10_AXIS_tready_converter->scalar_in(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_tready_converter->vector_out(S10_AXIS_tready);
    mp_S10_AXIS_transactor->TREADY(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_transactor->CLK(aclk0);
    mp_S10_AXIS_transactor->RST(aresetn0);

    // S10_AXIS' transactor sockets

    mp_impl->S10_AXIS_tlm_axis_socket->bind(*(mp_S10_AXIS_transactor->socket));
  }
  else
  {
  }

}

#endif // XILINX_SIMULATOR




#ifdef XM_SYSTEMC
integration_platform_ai_engine_0_0::integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm) : integration_platform_ai_engine_0_0_sc(nm), S00_AXI_awid("S00_AXI_awid"), S00_AXI_awaddr("S00_AXI_awaddr"), S00_AXI_awlen("S00_AXI_awlen"), S00_AXI_awsize("S00_AXI_awsize"), S00_AXI_awburst("S00_AXI_awburst"), S00_AXI_awlock("S00_AXI_awlock"), S00_AXI_awcache("S00_AXI_awcache"), S00_AXI_awprot("S00_AXI_awprot"), S00_AXI_awregion("S00_AXI_awregion"), S00_AXI_awqos("S00_AXI_awqos"), S00_AXI_awvalid("S00_AXI_awvalid"), S00_AXI_awready("S00_AXI_awready"), S00_AXI_wdata("S00_AXI_wdata"), S00_AXI_wstrb("S00_AXI_wstrb"), S00_AXI_wlast("S00_AXI_wlast"), S00_AXI_wuser("S00_AXI_wuser"), S00_AXI_wvalid("S00_AXI_wvalid"), S00_AXI_wready("S00_AXI_wready"), S00_AXI_bid("S00_AXI_bid"), S00_AXI_bresp("S00_AXI_bresp"), S00_AXI_bvalid("S00_AXI_bvalid"), S00_AXI_bready("S00_AXI_bready"), S00_AXI_arid("S00_AXI_arid"), S00_AXI_araddr("S00_AXI_araddr"), S00_AXI_arlen("S00_AXI_arlen"), S00_AXI_arsize("S00_AXI_arsize"), S00_AXI_arburst("S00_AXI_arburst"), S00_AXI_arlock("S00_AXI_arlock"), S00_AXI_arcache("S00_AXI_arcache"), S00_AXI_arprot("S00_AXI_arprot"), S00_AXI_arregion("S00_AXI_arregion"), S00_AXI_arqos("S00_AXI_arqos"), S00_AXI_arvalid("S00_AXI_arvalid"), S00_AXI_arready("S00_AXI_arready"), S00_AXI_rid("S00_AXI_rid"), S00_AXI_rdata("S00_AXI_rdata"), S00_AXI_rresp("S00_AXI_rresp"), S00_AXI_rlast("S00_AXI_rlast"), S00_AXI_ruser("S00_AXI_ruser"), S00_AXI_rvalid("S00_AXI_rvalid"), S00_AXI_rready("S00_AXI_rready"), s00_axi_aclk("s00_axi_aclk"), M00_AXIS_tdata("M00_AXIS_tdata"), M00_AXIS_tkeep("M00_AXIS_tkeep"), M00_AXIS_tlast("M00_AXIS_tlast"), M00_AXIS_tvalid("M00_AXIS_tvalid"), M00_AXIS_tready("M00_AXIS_tready"), M01_AXIS_tdata("M01_AXIS_tdata"), M01_AXIS_tkeep("M01_AXIS_tkeep"), M01_AXIS_tlast("M01_AXIS_tlast"), M01_AXIS_tvalid("M01_AXIS_tvalid"), M01_AXIS_tready("M01_AXIS_tready"), M02_AXIS_tdata("M02_AXIS_tdata"), M02_AXIS_tkeep("M02_AXIS_tkeep"), M02_AXIS_tlast("M02_AXIS_tlast"), M02_AXIS_tvalid("M02_AXIS_tvalid"), M02_AXIS_tready("M02_AXIS_tready"), M03_AXIS_tdata("M03_AXIS_tdata"), M03_AXIS_tkeep("M03_AXIS_tkeep"), M03_AXIS_tlast("M03_AXIS_tlast"), M03_AXIS_tvalid("M03_AXIS_tvalid"), M03_AXIS_tready("M03_AXIS_tready"), M04_AXIS_tdata("M04_AXIS_tdata"), M04_AXIS_tkeep("M04_AXIS_tkeep"), M04_AXIS_tlast("M04_AXIS_tlast"), M04_AXIS_tvalid("M04_AXIS_tvalid"), M04_AXIS_tready("M04_AXIS_tready"), M05_AXIS_tdata("M05_AXIS_tdata"), M05_AXIS_tkeep("M05_AXIS_tkeep"), M05_AXIS_tlast("M05_AXIS_tlast"), M05_AXIS_tvalid("M05_AXIS_tvalid"), M05_AXIS_tready("M05_AXIS_tready"), M06_AXIS_tdata("M06_AXIS_tdata"), M06_AXIS_tkeep("M06_AXIS_tkeep"), M06_AXIS_tlast("M06_AXIS_tlast"), M06_AXIS_tvalid("M06_AXIS_tvalid"), M06_AXIS_tready("M06_AXIS_tready"), M07_AXIS_tdata("M07_AXIS_tdata"), M07_AXIS_tkeep("M07_AXIS_tkeep"), M07_AXIS_tlast("M07_AXIS_tlast"), M07_AXIS_tvalid("M07_AXIS_tvalid"), M07_AXIS_tready("M07_AXIS_tready"), M08_AXIS_tdata("M08_AXIS_tdata"), M08_AXIS_tkeep("M08_AXIS_tkeep"), M08_AXIS_tlast("M08_AXIS_tlast"), M08_AXIS_tvalid("M08_AXIS_tvalid"), M08_AXIS_tready("M08_AXIS_tready"), M09_AXIS_tdata("M09_AXIS_tdata"), M09_AXIS_tkeep("M09_AXIS_tkeep"), M09_AXIS_tlast("M09_AXIS_tlast"), M09_AXIS_tvalid("M09_AXIS_tvalid"), M09_AXIS_tready("M09_AXIS_tready"), M10_AXIS_tdata("M10_AXIS_tdata"), M10_AXIS_tkeep("M10_AXIS_tkeep"), M10_AXIS_tlast("M10_AXIS_tlast"), M10_AXIS_tvalid("M10_AXIS_tvalid"), M10_AXIS_tready("M10_AXIS_tready"), S00_AXIS_tdata("S00_AXIS_tdata"), S00_AXIS_tlast("S00_AXIS_tlast"), S00_AXIS_tvalid("S00_AXIS_tvalid"), S00_AXIS_tready("S00_AXIS_tready"), S01_AXIS_tdata("S01_AXIS_tdata"), S01_AXIS_tlast("S01_AXIS_tlast"), S01_AXIS_tvalid("S01_AXIS_tvalid"), S01_AXIS_tready("S01_AXIS_tready"), S02_AXIS_tdata("S02_AXIS_tdata"), S02_AXIS_tlast("S02_AXIS_tlast"), S02_AXIS_tvalid("S02_AXIS_tvalid"), S02_AXIS_tready("S02_AXIS_tready"), S03_AXIS_tdata("S03_AXIS_tdata"), S03_AXIS_tlast("S03_AXIS_tlast"), S03_AXIS_tvalid("S03_AXIS_tvalid"), S03_AXIS_tready("S03_AXIS_tready"), S04_AXIS_tdata("S04_AXIS_tdata"), S04_AXIS_tlast("S04_AXIS_tlast"), S04_AXIS_tvalid("S04_AXIS_tvalid"), S04_AXIS_tready("S04_AXIS_tready"), S05_AXIS_tdata("S05_AXIS_tdata"), S05_AXIS_tlast("S05_AXIS_tlast"), S05_AXIS_tvalid("S05_AXIS_tvalid"), S05_AXIS_tready("S05_AXIS_tready"), S06_AXIS_tdata("S06_AXIS_tdata"), S06_AXIS_tlast("S06_AXIS_tlast"), S06_AXIS_tvalid("S06_AXIS_tvalid"), S06_AXIS_tready("S06_AXIS_tready"), S07_AXIS_tdata("S07_AXIS_tdata"), S07_AXIS_tlast("S07_AXIS_tlast"), S07_AXIS_tvalid("S07_AXIS_tvalid"), S07_AXIS_tready("S07_AXIS_tready"), S08_AXIS_tdata("S08_AXIS_tdata"), S08_AXIS_tlast("S08_AXIS_tlast"), S08_AXIS_tvalid("S08_AXIS_tvalid"), S08_AXIS_tready("S08_AXIS_tready"), S09_AXIS_tdata("S09_AXIS_tdata"), S09_AXIS_tlast("S09_AXIS_tlast"), S09_AXIS_tvalid("S09_AXIS_tvalid"), S09_AXIS_tready("S09_AXIS_tready"), S10_AXIS_tdata("S10_AXIS_tdata"), S10_AXIS_tlast("S10_AXIS_tlast"), S10_AXIS_tvalid("S10_AXIS_tvalid"), S10_AXIS_tready("S10_AXIS_tready"), aclk0("aclk0"), aresetn0("aresetn0")
{

  // initialize pins
  mp_impl->s00_axi_aclk(s00_axi_aclk);
  mp_impl->aclk0(aclk0);
  mp_impl->aresetn0(aresetn0);

  // initialize transactors
  mp_S00_AXI_transactor = NULL;
  mp_S00_AXI_awvalid_converter = NULL;
  mp_S00_AXI_awready_converter = NULL;
  mp_S00_AXI_wlast_converter = NULL;
  mp_S00_AXI_wvalid_converter = NULL;
  mp_S00_AXI_wready_converter = NULL;
  mp_S00_AXI_bvalid_converter = NULL;
  mp_S00_AXI_bready_converter = NULL;
  mp_S00_AXI_arvalid_converter = NULL;
  mp_S00_AXI_arready_converter = NULL;
  mp_S00_AXI_rlast_converter = NULL;
  mp_S00_AXI_rvalid_converter = NULL;
  mp_S00_AXI_rready_converter = NULL;
  mp_M00_AXIS_transactor = NULL;
  mp_M00_AXIS_tlast_converter = NULL;
  mp_M00_AXIS_tvalid_converter = NULL;
  mp_M00_AXIS_tready_converter = NULL;
  mp_M01_AXIS_transactor = NULL;
  mp_M01_AXIS_tlast_converter = NULL;
  mp_M01_AXIS_tvalid_converter = NULL;
  mp_M01_AXIS_tready_converter = NULL;
  mp_M02_AXIS_transactor = NULL;
  mp_M02_AXIS_tlast_converter = NULL;
  mp_M02_AXIS_tvalid_converter = NULL;
  mp_M02_AXIS_tready_converter = NULL;
  mp_M03_AXIS_transactor = NULL;
  mp_M03_AXIS_tlast_converter = NULL;
  mp_M03_AXIS_tvalid_converter = NULL;
  mp_M03_AXIS_tready_converter = NULL;
  mp_M04_AXIS_transactor = NULL;
  mp_M04_AXIS_tlast_converter = NULL;
  mp_M04_AXIS_tvalid_converter = NULL;
  mp_M04_AXIS_tready_converter = NULL;
  mp_M05_AXIS_transactor = NULL;
  mp_M05_AXIS_tlast_converter = NULL;
  mp_M05_AXIS_tvalid_converter = NULL;
  mp_M05_AXIS_tready_converter = NULL;
  mp_M06_AXIS_transactor = NULL;
  mp_M06_AXIS_tlast_converter = NULL;
  mp_M06_AXIS_tvalid_converter = NULL;
  mp_M06_AXIS_tready_converter = NULL;
  mp_M07_AXIS_transactor = NULL;
  mp_M07_AXIS_tlast_converter = NULL;
  mp_M07_AXIS_tvalid_converter = NULL;
  mp_M07_AXIS_tready_converter = NULL;
  mp_M08_AXIS_transactor = NULL;
  mp_M08_AXIS_tlast_converter = NULL;
  mp_M08_AXIS_tvalid_converter = NULL;
  mp_M08_AXIS_tready_converter = NULL;
  mp_M09_AXIS_transactor = NULL;
  mp_M09_AXIS_tlast_converter = NULL;
  mp_M09_AXIS_tvalid_converter = NULL;
  mp_M09_AXIS_tready_converter = NULL;
  mp_M10_AXIS_transactor = NULL;
  mp_M10_AXIS_tlast_converter = NULL;
  mp_M10_AXIS_tvalid_converter = NULL;
  mp_M10_AXIS_tready_converter = NULL;
  mp_S00_AXIS_transactor = NULL;
  mp_S00_AXIS_tlast_converter = NULL;
  mp_S00_AXIS_tvalid_converter = NULL;
  mp_S00_AXIS_tready_converter = NULL;
  mp_S01_AXIS_transactor = NULL;
  mp_S01_AXIS_tlast_converter = NULL;
  mp_S01_AXIS_tvalid_converter = NULL;
  mp_S01_AXIS_tready_converter = NULL;
  mp_S02_AXIS_transactor = NULL;
  mp_S02_AXIS_tlast_converter = NULL;
  mp_S02_AXIS_tvalid_converter = NULL;
  mp_S02_AXIS_tready_converter = NULL;
  mp_S03_AXIS_transactor = NULL;
  mp_S03_AXIS_tlast_converter = NULL;
  mp_S03_AXIS_tvalid_converter = NULL;
  mp_S03_AXIS_tready_converter = NULL;
  mp_S04_AXIS_transactor = NULL;
  mp_S04_AXIS_tlast_converter = NULL;
  mp_S04_AXIS_tvalid_converter = NULL;
  mp_S04_AXIS_tready_converter = NULL;
  mp_S05_AXIS_transactor = NULL;
  mp_S05_AXIS_tlast_converter = NULL;
  mp_S05_AXIS_tvalid_converter = NULL;
  mp_S05_AXIS_tready_converter = NULL;
  mp_S06_AXIS_transactor = NULL;
  mp_S06_AXIS_tlast_converter = NULL;
  mp_S06_AXIS_tvalid_converter = NULL;
  mp_S06_AXIS_tready_converter = NULL;
  mp_S07_AXIS_transactor = NULL;
  mp_S07_AXIS_tlast_converter = NULL;
  mp_S07_AXIS_tvalid_converter = NULL;
  mp_S07_AXIS_tready_converter = NULL;
  mp_S08_AXIS_transactor = NULL;
  mp_S08_AXIS_tlast_converter = NULL;
  mp_S08_AXIS_tvalid_converter = NULL;
  mp_S08_AXIS_tready_converter = NULL;
  mp_S09_AXIS_transactor = NULL;
  mp_S09_AXIS_tlast_converter = NULL;
  mp_S09_AXIS_tvalid_converter = NULL;
  mp_S09_AXIS_tready_converter = NULL;
  mp_S10_AXIS_transactor = NULL;
  mp_S10_AXIS_tlast_converter = NULL;
  mp_S10_AXIS_tvalid_converter = NULL;
  mp_S10_AXIS_tready_converter = NULL;

  // initialize socket stubs

}

void integration_platform_ai_engine_0_0::before_end_of_elaboration()
{
  // configure 'S00_AXI' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXI_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXI' transactor parameters
    xsc::common_cpp::properties S00_AXI_transactor_param_props;
    S00_AXI_transactor_param_props.addLong("DATA_WIDTH", "128");
    S00_AXI_transactor_param_props.addLong("FREQ_HZ", "1250000000");
    S00_AXI_transactor_param_props.addLong("ID_WIDTH", "16");
    S00_AXI_transactor_param_props.addLong("ADDR_WIDTH", "42");
    S00_AXI_transactor_param_props.addLong("AWUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("ARUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("RUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("BUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("HAS_BURST", "1");
    S00_AXI_transactor_param_props.addLong("HAS_LOCK", "1");
    S00_AXI_transactor_param_props.addLong("HAS_PROT", "1");
    S00_AXI_transactor_param_props.addLong("HAS_CACHE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_QOS", "1");
    S00_AXI_transactor_param_props.addLong("HAS_REGION", "1");
    S00_AXI_transactor_param_props.addLong("HAS_WSTRB", "1");
    S00_AXI_transactor_param_props.addLong("HAS_BRESP", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RRESP", "1");
    S00_AXI_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    S00_AXI_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    S00_AXI_transactor_param_props.addLong("NUM_READ_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("HAS_SIZE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXI_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXI_transactor_param_props.addString("PROTOCOL", "AXI4");
    S00_AXI_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    S00_AXI_transactor_param_props.addString("CLK_DOMAIN", "bd_39e0_noc_ai_mm_0_0_s_axi_aclk");
    S00_AXI_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXI_transactor_param_props.addString("CATEGORY", "NOC");
    S00_AXI_transactor_param_props.addString("PHYSICAL_CHANNEL", "NOC_NSU_TO_AIE");

    mp_S00_AXI_transactor = new xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>("S00_AXI_transactor", S00_AXI_transactor_param_props);

    // S00_AXI' transactor ports

    mp_S00_AXI_transactor->AWID(S00_AXI_awid);
    mp_S00_AXI_transactor->AWADDR(S00_AXI_awaddr);
    mp_S00_AXI_transactor->AWLEN(S00_AXI_awlen);
    mp_S00_AXI_transactor->AWSIZE(S00_AXI_awsize);
    mp_S00_AXI_transactor->AWBURST(S00_AXI_awburst);
    mp_S00_AXI_transactor->AWLOCK(S00_AXI_awlock);
    mp_S00_AXI_transactor->AWCACHE(S00_AXI_awcache);
    mp_S00_AXI_transactor->AWPROT(S00_AXI_awprot);
    mp_S00_AXI_transactor->AWREGION(S00_AXI_awregion);
    mp_S00_AXI_transactor->AWQOS(S00_AXI_awqos);
    mp_S00_AXI_awvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_awvalid_converter");
    mp_S00_AXI_awvalid_converter->vector_in(S00_AXI_awvalid);
    mp_S00_AXI_awvalid_converter->scalar_out(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_transactor->AWVALID(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_awready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_awready_converter");
    mp_S00_AXI_awready_converter->scalar_in(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_awready_converter->vector_out(S00_AXI_awready);
    mp_S00_AXI_transactor->AWREADY(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_transactor->WDATA(S00_AXI_wdata);
    mp_S00_AXI_transactor->WSTRB(S00_AXI_wstrb);
    mp_S00_AXI_wlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wlast_converter");
    mp_S00_AXI_wlast_converter->vector_in(S00_AXI_wlast);
    mp_S00_AXI_wlast_converter->scalar_out(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WLAST(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WUSER(S00_AXI_wuser);
    mp_S00_AXI_wvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wvalid_converter");
    mp_S00_AXI_wvalid_converter->vector_in(S00_AXI_wvalid);
    mp_S00_AXI_wvalid_converter->scalar_out(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_transactor->WVALID(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_wready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_wready_converter");
    mp_S00_AXI_wready_converter->scalar_in(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_wready_converter->vector_out(S00_AXI_wready);
    mp_S00_AXI_transactor->WREADY(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_transactor->BID(S00_AXI_bid);
    mp_S00_AXI_transactor->BRESP(S00_AXI_bresp);
    mp_S00_AXI_bvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_bvalid_converter");
    mp_S00_AXI_bvalid_converter->scalar_in(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bvalid_converter->vector_out(S00_AXI_bvalid);
    mp_S00_AXI_transactor->BVALID(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_bready_converter");
    mp_S00_AXI_bready_converter->vector_in(S00_AXI_bready);
    mp_S00_AXI_bready_converter->scalar_out(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->BREADY(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->ARID(S00_AXI_arid);
    mp_S00_AXI_transactor->ARADDR(S00_AXI_araddr);
    mp_S00_AXI_transactor->ARLEN(S00_AXI_arlen);
    mp_S00_AXI_transactor->ARSIZE(S00_AXI_arsize);
    mp_S00_AXI_transactor->ARBURST(S00_AXI_arburst);
    mp_S00_AXI_transactor->ARLOCK(S00_AXI_arlock);
    mp_S00_AXI_transactor->ARCACHE(S00_AXI_arcache);
    mp_S00_AXI_transactor->ARPROT(S00_AXI_arprot);
    mp_S00_AXI_transactor->ARREGION(S00_AXI_arregion);
    mp_S00_AXI_transactor->ARQOS(S00_AXI_arqos);
    mp_S00_AXI_arvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_arvalid_converter");
    mp_S00_AXI_arvalid_converter->vector_in(S00_AXI_arvalid);
    mp_S00_AXI_arvalid_converter->scalar_out(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_transactor->ARVALID(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_arready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_arready_converter");
    mp_S00_AXI_arready_converter->scalar_in(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_arready_converter->vector_out(S00_AXI_arready);
    mp_S00_AXI_transactor->ARREADY(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_transactor->RID(S00_AXI_rid);
    mp_S00_AXI_transactor->RDATA(S00_AXI_rdata);
    mp_S00_AXI_transactor->RRESP(S00_AXI_rresp);
    mp_S00_AXI_rlast_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rlast_converter");
    mp_S00_AXI_rlast_converter->scalar_in(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_rlast_converter->vector_out(S00_AXI_rlast);
    mp_S00_AXI_transactor->RLAST(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_transactor->RUSER(S00_AXI_ruser);
    mp_S00_AXI_rvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rvalid_converter");
    mp_S00_AXI_rvalid_converter->scalar_in(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rvalid_converter->vector_out(S00_AXI_rvalid);
    mp_S00_AXI_transactor->RVALID(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_rready_converter");
    mp_S00_AXI_rready_converter->vector_in(S00_AXI_rready);
    mp_S00_AXI_rready_converter->scalar_out(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->RREADY(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->CLK(s00_axi_aclk);
    mp_S00_AXI_transactor->RST(aresetn0);

    // S00_AXI' transactor sockets

    mp_impl->S00_AXI_tlm_aximm_read_socket->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_impl->S00_AXI_tlm_aximm_write_socket->bind(*(mp_S00_AXI_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'M00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M00_AXIS' transactor parameters
    xsc::common_cpp::properties M00_AXIS_transactor_param_props;
    M00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M00_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M00_AXIS_transactor", M00_AXIS_transactor_param_props);

    // M00_AXIS' transactor ports

    mp_M00_AXIS_transactor->TDATA(M00_AXIS_tdata);
    mp_M00_AXIS_transactor->TKEEP(M00_AXIS_tkeep);
    mp_M00_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tlast_converter");
    mp_M00_AXIS_tlast_converter->scalar_in(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tlast_converter->vector_out(M00_AXIS_tlast);
    mp_M00_AXIS_transactor->TLAST(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tvalid_converter");
    mp_M00_AXIS_tvalid_converter->scalar_in(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tvalid_converter->vector_out(M00_AXIS_tvalid);
    mp_M00_AXIS_transactor->TVALID(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M00_AXIS_tready_converter");
    mp_M00_AXIS_tready_converter->vector_in(M00_AXIS_tready);
    mp_M00_AXIS_tready_converter->scalar_out(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->TREADY(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->CLK(aclk0);
    mp_M00_AXIS_transactor->RST(aresetn0);

    // M00_AXIS' transactor sockets

    mp_impl->M00_AXIS_tlm_axis_socket->bind(*(mp_M00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M01_AXIS' transactor parameters
    xsc::common_cpp::properties M01_AXIS_transactor_param_props;
    M01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M01_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M01_AXIS_transactor", M01_AXIS_transactor_param_props);

    // M01_AXIS' transactor ports

    mp_M01_AXIS_transactor->TDATA(M01_AXIS_tdata);
    mp_M01_AXIS_transactor->TKEEP(M01_AXIS_tkeep);
    mp_M01_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tlast_converter");
    mp_M01_AXIS_tlast_converter->scalar_in(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tlast_converter->vector_out(M01_AXIS_tlast);
    mp_M01_AXIS_transactor->TLAST(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tvalid_converter");
    mp_M01_AXIS_tvalid_converter->scalar_in(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tvalid_converter->vector_out(M01_AXIS_tvalid);
    mp_M01_AXIS_transactor->TVALID(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M01_AXIS_tready_converter");
    mp_M01_AXIS_tready_converter->vector_in(M01_AXIS_tready);
    mp_M01_AXIS_tready_converter->scalar_out(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->TREADY(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->CLK(aclk0);
    mp_M01_AXIS_transactor->RST(aresetn0);

    // M01_AXIS' transactor sockets

    mp_impl->M01_AXIS_tlm_axis_socket->bind(*(mp_M01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M02_AXIS' transactor parameters
    xsc::common_cpp::properties M02_AXIS_transactor_param_props;
    M02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M02_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M02_AXIS_transactor", M02_AXIS_transactor_param_props);

    // M02_AXIS' transactor ports

    mp_M02_AXIS_transactor->TDATA(M02_AXIS_tdata);
    mp_M02_AXIS_transactor->TKEEP(M02_AXIS_tkeep);
    mp_M02_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tlast_converter");
    mp_M02_AXIS_tlast_converter->scalar_in(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tlast_converter->vector_out(M02_AXIS_tlast);
    mp_M02_AXIS_transactor->TLAST(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tvalid_converter");
    mp_M02_AXIS_tvalid_converter->scalar_in(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tvalid_converter->vector_out(M02_AXIS_tvalid);
    mp_M02_AXIS_transactor->TVALID(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M02_AXIS_tready_converter");
    mp_M02_AXIS_tready_converter->vector_in(M02_AXIS_tready);
    mp_M02_AXIS_tready_converter->scalar_out(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->TREADY(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->CLK(aclk0);
    mp_M02_AXIS_transactor->RST(aresetn0);

    // M02_AXIS' transactor sockets

    mp_impl->M02_AXIS_tlm_axis_socket->bind(*(mp_M02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M03_AXIS' transactor parameters
    xsc::common_cpp::properties M03_AXIS_transactor_param_props;
    M03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M03_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M03_AXIS_transactor", M03_AXIS_transactor_param_props);

    // M03_AXIS' transactor ports

    mp_M03_AXIS_transactor->TDATA(M03_AXIS_tdata);
    mp_M03_AXIS_transactor->TKEEP(M03_AXIS_tkeep);
    mp_M03_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tlast_converter");
    mp_M03_AXIS_tlast_converter->scalar_in(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tlast_converter->vector_out(M03_AXIS_tlast);
    mp_M03_AXIS_transactor->TLAST(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tvalid_converter");
    mp_M03_AXIS_tvalid_converter->scalar_in(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tvalid_converter->vector_out(M03_AXIS_tvalid);
    mp_M03_AXIS_transactor->TVALID(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M03_AXIS_tready_converter");
    mp_M03_AXIS_tready_converter->vector_in(M03_AXIS_tready);
    mp_M03_AXIS_tready_converter->scalar_out(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->TREADY(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->CLK(aclk0);
    mp_M03_AXIS_transactor->RST(aresetn0);

    // M03_AXIS' transactor sockets

    mp_impl->M03_AXIS_tlm_axis_socket->bind(*(mp_M03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M04_AXIS' transactor parameters
    xsc::common_cpp::properties M04_AXIS_transactor_param_props;
    M04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M04_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M04_AXIS_transactor", M04_AXIS_transactor_param_props);

    // M04_AXIS' transactor ports

    mp_M04_AXIS_transactor->TDATA(M04_AXIS_tdata);
    mp_M04_AXIS_transactor->TKEEP(M04_AXIS_tkeep);
    mp_M04_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tlast_converter");
    mp_M04_AXIS_tlast_converter->scalar_in(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tlast_converter->vector_out(M04_AXIS_tlast);
    mp_M04_AXIS_transactor->TLAST(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tvalid_converter");
    mp_M04_AXIS_tvalid_converter->scalar_in(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tvalid_converter->vector_out(M04_AXIS_tvalid);
    mp_M04_AXIS_transactor->TVALID(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M04_AXIS_tready_converter");
    mp_M04_AXIS_tready_converter->vector_in(M04_AXIS_tready);
    mp_M04_AXIS_tready_converter->scalar_out(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->TREADY(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->CLK(aclk0);
    mp_M04_AXIS_transactor->RST(aresetn0);

    // M04_AXIS' transactor sockets

    mp_impl->M04_AXIS_tlm_axis_socket->bind(*(mp_M04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M05_AXIS' transactor parameters
    xsc::common_cpp::properties M05_AXIS_transactor_param_props;
    M05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M05_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M05_AXIS_transactor", M05_AXIS_transactor_param_props);

    // M05_AXIS' transactor ports

    mp_M05_AXIS_transactor->TDATA(M05_AXIS_tdata);
    mp_M05_AXIS_transactor->TKEEP(M05_AXIS_tkeep);
    mp_M05_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tlast_converter");
    mp_M05_AXIS_tlast_converter->scalar_in(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tlast_converter->vector_out(M05_AXIS_tlast);
    mp_M05_AXIS_transactor->TLAST(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tvalid_converter");
    mp_M05_AXIS_tvalid_converter->scalar_in(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tvalid_converter->vector_out(M05_AXIS_tvalid);
    mp_M05_AXIS_transactor->TVALID(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M05_AXIS_tready_converter");
    mp_M05_AXIS_tready_converter->vector_in(M05_AXIS_tready);
    mp_M05_AXIS_tready_converter->scalar_out(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->TREADY(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->CLK(aclk0);
    mp_M05_AXIS_transactor->RST(aresetn0);

    // M05_AXIS' transactor sockets

    mp_impl->M05_AXIS_tlm_axis_socket->bind(*(mp_M05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M06_AXIS' transactor parameters
    xsc::common_cpp::properties M06_AXIS_transactor_param_props;
    M06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M06_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M06_AXIS_transactor", M06_AXIS_transactor_param_props);

    // M06_AXIS' transactor ports

    mp_M06_AXIS_transactor->TDATA(M06_AXIS_tdata);
    mp_M06_AXIS_transactor->TKEEP(M06_AXIS_tkeep);
    mp_M06_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tlast_converter");
    mp_M06_AXIS_tlast_converter->scalar_in(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tlast_converter->vector_out(M06_AXIS_tlast);
    mp_M06_AXIS_transactor->TLAST(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tvalid_converter");
    mp_M06_AXIS_tvalid_converter->scalar_in(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tvalid_converter->vector_out(M06_AXIS_tvalid);
    mp_M06_AXIS_transactor->TVALID(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M06_AXIS_tready_converter");
    mp_M06_AXIS_tready_converter->vector_in(M06_AXIS_tready);
    mp_M06_AXIS_tready_converter->scalar_out(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->TREADY(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->CLK(aclk0);
    mp_M06_AXIS_transactor->RST(aresetn0);

    // M06_AXIS' transactor sockets

    mp_impl->M06_AXIS_tlm_axis_socket->bind(*(mp_M06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M07_AXIS' transactor parameters
    xsc::common_cpp::properties M07_AXIS_transactor_param_props;
    M07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M07_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M07_AXIS_transactor", M07_AXIS_transactor_param_props);

    // M07_AXIS' transactor ports

    mp_M07_AXIS_transactor->TDATA(M07_AXIS_tdata);
    mp_M07_AXIS_transactor->TKEEP(M07_AXIS_tkeep);
    mp_M07_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tlast_converter");
    mp_M07_AXIS_tlast_converter->scalar_in(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tlast_converter->vector_out(M07_AXIS_tlast);
    mp_M07_AXIS_transactor->TLAST(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tvalid_converter");
    mp_M07_AXIS_tvalid_converter->scalar_in(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tvalid_converter->vector_out(M07_AXIS_tvalid);
    mp_M07_AXIS_transactor->TVALID(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M07_AXIS_tready_converter");
    mp_M07_AXIS_tready_converter->vector_in(M07_AXIS_tready);
    mp_M07_AXIS_tready_converter->scalar_out(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->TREADY(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->CLK(aclk0);
    mp_M07_AXIS_transactor->RST(aresetn0);

    // M07_AXIS' transactor sockets

    mp_impl->M07_AXIS_tlm_axis_socket->bind(*(mp_M07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M08_AXIS' transactor parameters
    xsc::common_cpp::properties M08_AXIS_transactor_param_props;
    M08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M08_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M08_AXIS_transactor", M08_AXIS_transactor_param_props);

    // M08_AXIS' transactor ports

    mp_M08_AXIS_transactor->TDATA(M08_AXIS_tdata);
    mp_M08_AXIS_transactor->TKEEP(M08_AXIS_tkeep);
    mp_M08_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tlast_converter");
    mp_M08_AXIS_tlast_converter->scalar_in(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tlast_converter->vector_out(M08_AXIS_tlast);
    mp_M08_AXIS_transactor->TLAST(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tvalid_converter");
    mp_M08_AXIS_tvalid_converter->scalar_in(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tvalid_converter->vector_out(M08_AXIS_tvalid);
    mp_M08_AXIS_transactor->TVALID(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M08_AXIS_tready_converter");
    mp_M08_AXIS_tready_converter->vector_in(M08_AXIS_tready);
    mp_M08_AXIS_tready_converter->scalar_out(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->TREADY(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->CLK(aclk0);
    mp_M08_AXIS_transactor->RST(aresetn0);

    // M08_AXIS' transactor sockets

    mp_impl->M08_AXIS_tlm_axis_socket->bind(*(mp_M08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M09_AXIS' transactor parameters
    xsc::common_cpp::properties M09_AXIS_transactor_param_props;
    M09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M09_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M09_AXIS_transactor", M09_AXIS_transactor_param_props);

    // M09_AXIS' transactor ports

    mp_M09_AXIS_transactor->TDATA(M09_AXIS_tdata);
    mp_M09_AXIS_transactor->TKEEP(M09_AXIS_tkeep);
    mp_M09_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tlast_converter");
    mp_M09_AXIS_tlast_converter->scalar_in(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tlast_converter->vector_out(M09_AXIS_tlast);
    mp_M09_AXIS_transactor->TLAST(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tvalid_converter");
    mp_M09_AXIS_tvalid_converter->scalar_in(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tvalid_converter->vector_out(M09_AXIS_tvalid);
    mp_M09_AXIS_transactor->TVALID(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M09_AXIS_tready_converter");
    mp_M09_AXIS_tready_converter->vector_in(M09_AXIS_tready);
    mp_M09_AXIS_tready_converter->scalar_out(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->TREADY(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->CLK(aclk0);
    mp_M09_AXIS_transactor->RST(aresetn0);

    // M09_AXIS' transactor sockets

    mp_impl->M09_AXIS_tlm_axis_socket->bind(*(mp_M09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M10_AXIS' transactor parameters
    xsc::common_cpp::properties M10_AXIS_transactor_param_props;
    M10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M10_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M10_AXIS_transactor", M10_AXIS_transactor_param_props);

    // M10_AXIS' transactor ports

    mp_M10_AXIS_transactor->TDATA(M10_AXIS_tdata);
    mp_M10_AXIS_transactor->TKEEP(M10_AXIS_tkeep);
    mp_M10_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tlast_converter");
    mp_M10_AXIS_tlast_converter->scalar_in(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tlast_converter->vector_out(M10_AXIS_tlast);
    mp_M10_AXIS_transactor->TLAST(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tvalid_converter");
    mp_M10_AXIS_tvalid_converter->scalar_in(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tvalid_converter->vector_out(M10_AXIS_tvalid);
    mp_M10_AXIS_transactor->TVALID(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M10_AXIS_tready_converter");
    mp_M10_AXIS_tready_converter->vector_in(M10_AXIS_tready);
    mp_M10_AXIS_tready_converter->scalar_out(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->TREADY(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->CLK(aclk0);
    mp_M10_AXIS_transactor->RST(aresetn0);

    // M10_AXIS' transactor sockets

    mp_impl->M10_AXIS_tlm_axis_socket->bind(*(mp_M10_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXIS' transactor parameters
    xsc::common_cpp::properties S00_AXIS_transactor_param_props;
    S00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S00_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S00_AXIS_transactor", S00_AXIS_transactor_param_props);

    // S00_AXIS' transactor ports

    mp_S00_AXIS_transactor->TDATA(S00_AXIS_tdata);
    mp_S00_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tlast_converter");
    mp_S00_AXIS_tlast_converter->vector_in(S00_AXIS_tlast);
    mp_S00_AXIS_tlast_converter->scalar_out(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_transactor->TLAST(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tvalid_converter");
    mp_S00_AXIS_tvalid_converter->vector_in(S00_AXIS_tvalid);
    mp_S00_AXIS_tvalid_converter->scalar_out(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_transactor->TVALID(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXIS_tready_converter");
    mp_S00_AXIS_tready_converter->scalar_in(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_tready_converter->vector_out(S00_AXIS_tready);
    mp_S00_AXIS_transactor->TREADY(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_transactor->CLK(aclk0);
    mp_S00_AXIS_transactor->RST(aresetn0);

    // S00_AXIS' transactor sockets

    mp_impl->S00_AXIS_tlm_axis_socket->bind(*(mp_S00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S01_AXIS' transactor parameters
    xsc::common_cpp::properties S01_AXIS_transactor_param_props;
    S01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S01_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S01_AXIS_transactor", S01_AXIS_transactor_param_props);

    // S01_AXIS' transactor ports

    mp_S01_AXIS_transactor->TDATA(S01_AXIS_tdata);
    mp_S01_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tlast_converter");
    mp_S01_AXIS_tlast_converter->vector_in(S01_AXIS_tlast);
    mp_S01_AXIS_tlast_converter->scalar_out(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_transactor->TLAST(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tvalid_converter");
    mp_S01_AXIS_tvalid_converter->vector_in(S01_AXIS_tvalid);
    mp_S01_AXIS_tvalid_converter->scalar_out(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_transactor->TVALID(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S01_AXIS_tready_converter");
    mp_S01_AXIS_tready_converter->scalar_in(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_tready_converter->vector_out(S01_AXIS_tready);
    mp_S01_AXIS_transactor->TREADY(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_transactor->CLK(aclk0);
    mp_S01_AXIS_transactor->RST(aresetn0);

    // S01_AXIS' transactor sockets

    mp_impl->S01_AXIS_tlm_axis_socket->bind(*(mp_S01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S02_AXIS' transactor parameters
    xsc::common_cpp::properties S02_AXIS_transactor_param_props;
    S02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S02_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S02_AXIS_transactor", S02_AXIS_transactor_param_props);

    // S02_AXIS' transactor ports

    mp_S02_AXIS_transactor->TDATA(S02_AXIS_tdata);
    mp_S02_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tlast_converter");
    mp_S02_AXIS_tlast_converter->vector_in(S02_AXIS_tlast);
    mp_S02_AXIS_tlast_converter->scalar_out(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_transactor->TLAST(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tvalid_converter");
    mp_S02_AXIS_tvalid_converter->vector_in(S02_AXIS_tvalid);
    mp_S02_AXIS_tvalid_converter->scalar_out(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_transactor->TVALID(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S02_AXIS_tready_converter");
    mp_S02_AXIS_tready_converter->scalar_in(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_tready_converter->vector_out(S02_AXIS_tready);
    mp_S02_AXIS_transactor->TREADY(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_transactor->CLK(aclk0);
    mp_S02_AXIS_transactor->RST(aresetn0);

    // S02_AXIS' transactor sockets

    mp_impl->S02_AXIS_tlm_axis_socket->bind(*(mp_S02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S03_AXIS' transactor parameters
    xsc::common_cpp::properties S03_AXIS_transactor_param_props;
    S03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S03_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S03_AXIS_transactor", S03_AXIS_transactor_param_props);

    // S03_AXIS' transactor ports

    mp_S03_AXIS_transactor->TDATA(S03_AXIS_tdata);
    mp_S03_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tlast_converter");
    mp_S03_AXIS_tlast_converter->vector_in(S03_AXIS_tlast);
    mp_S03_AXIS_tlast_converter->scalar_out(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_transactor->TLAST(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tvalid_converter");
    mp_S03_AXIS_tvalid_converter->vector_in(S03_AXIS_tvalid);
    mp_S03_AXIS_tvalid_converter->scalar_out(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_transactor->TVALID(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S03_AXIS_tready_converter");
    mp_S03_AXIS_tready_converter->scalar_in(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_tready_converter->vector_out(S03_AXIS_tready);
    mp_S03_AXIS_transactor->TREADY(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_transactor->CLK(aclk0);
    mp_S03_AXIS_transactor->RST(aresetn0);

    // S03_AXIS' transactor sockets

    mp_impl->S03_AXIS_tlm_axis_socket->bind(*(mp_S03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S04_AXIS' transactor parameters
    xsc::common_cpp::properties S04_AXIS_transactor_param_props;
    S04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S04_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S04_AXIS_transactor", S04_AXIS_transactor_param_props);

    // S04_AXIS' transactor ports

    mp_S04_AXIS_transactor->TDATA(S04_AXIS_tdata);
    mp_S04_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tlast_converter");
    mp_S04_AXIS_tlast_converter->vector_in(S04_AXIS_tlast);
    mp_S04_AXIS_tlast_converter->scalar_out(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_transactor->TLAST(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tvalid_converter");
    mp_S04_AXIS_tvalid_converter->vector_in(S04_AXIS_tvalid);
    mp_S04_AXIS_tvalid_converter->scalar_out(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_transactor->TVALID(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S04_AXIS_tready_converter");
    mp_S04_AXIS_tready_converter->scalar_in(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_tready_converter->vector_out(S04_AXIS_tready);
    mp_S04_AXIS_transactor->TREADY(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_transactor->CLK(aclk0);
    mp_S04_AXIS_transactor->RST(aresetn0);

    // S04_AXIS' transactor sockets

    mp_impl->S04_AXIS_tlm_axis_socket->bind(*(mp_S04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S05_AXIS' transactor parameters
    xsc::common_cpp::properties S05_AXIS_transactor_param_props;
    S05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S05_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S05_AXIS_transactor", S05_AXIS_transactor_param_props);

    // S05_AXIS' transactor ports

    mp_S05_AXIS_transactor->TDATA(S05_AXIS_tdata);
    mp_S05_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tlast_converter");
    mp_S05_AXIS_tlast_converter->vector_in(S05_AXIS_tlast);
    mp_S05_AXIS_tlast_converter->scalar_out(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_transactor->TLAST(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tvalid_converter");
    mp_S05_AXIS_tvalid_converter->vector_in(S05_AXIS_tvalid);
    mp_S05_AXIS_tvalid_converter->scalar_out(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_transactor->TVALID(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S05_AXIS_tready_converter");
    mp_S05_AXIS_tready_converter->scalar_in(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_tready_converter->vector_out(S05_AXIS_tready);
    mp_S05_AXIS_transactor->TREADY(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_transactor->CLK(aclk0);
    mp_S05_AXIS_transactor->RST(aresetn0);

    // S05_AXIS' transactor sockets

    mp_impl->S05_AXIS_tlm_axis_socket->bind(*(mp_S05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S06_AXIS' transactor parameters
    xsc::common_cpp::properties S06_AXIS_transactor_param_props;
    S06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S06_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S06_AXIS_transactor", S06_AXIS_transactor_param_props);

    // S06_AXIS' transactor ports

    mp_S06_AXIS_transactor->TDATA(S06_AXIS_tdata);
    mp_S06_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tlast_converter");
    mp_S06_AXIS_tlast_converter->vector_in(S06_AXIS_tlast);
    mp_S06_AXIS_tlast_converter->scalar_out(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_transactor->TLAST(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tvalid_converter");
    mp_S06_AXIS_tvalid_converter->vector_in(S06_AXIS_tvalid);
    mp_S06_AXIS_tvalid_converter->scalar_out(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_transactor->TVALID(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S06_AXIS_tready_converter");
    mp_S06_AXIS_tready_converter->scalar_in(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_tready_converter->vector_out(S06_AXIS_tready);
    mp_S06_AXIS_transactor->TREADY(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_transactor->CLK(aclk0);
    mp_S06_AXIS_transactor->RST(aresetn0);

    // S06_AXIS' transactor sockets

    mp_impl->S06_AXIS_tlm_axis_socket->bind(*(mp_S06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S07_AXIS' transactor parameters
    xsc::common_cpp::properties S07_AXIS_transactor_param_props;
    S07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S07_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S07_AXIS_transactor", S07_AXIS_transactor_param_props);

    // S07_AXIS' transactor ports

    mp_S07_AXIS_transactor->TDATA(S07_AXIS_tdata);
    mp_S07_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tlast_converter");
    mp_S07_AXIS_tlast_converter->vector_in(S07_AXIS_tlast);
    mp_S07_AXIS_tlast_converter->scalar_out(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_transactor->TLAST(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tvalid_converter");
    mp_S07_AXIS_tvalid_converter->vector_in(S07_AXIS_tvalid);
    mp_S07_AXIS_tvalid_converter->scalar_out(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_transactor->TVALID(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S07_AXIS_tready_converter");
    mp_S07_AXIS_tready_converter->scalar_in(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_tready_converter->vector_out(S07_AXIS_tready);
    mp_S07_AXIS_transactor->TREADY(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_transactor->CLK(aclk0);
    mp_S07_AXIS_transactor->RST(aresetn0);

    // S07_AXIS' transactor sockets

    mp_impl->S07_AXIS_tlm_axis_socket->bind(*(mp_S07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S08_AXIS' transactor parameters
    xsc::common_cpp::properties S08_AXIS_transactor_param_props;
    S08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S08_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S08_AXIS_transactor", S08_AXIS_transactor_param_props);

    // S08_AXIS' transactor ports

    mp_S08_AXIS_transactor->TDATA(S08_AXIS_tdata);
    mp_S08_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tlast_converter");
    mp_S08_AXIS_tlast_converter->vector_in(S08_AXIS_tlast);
    mp_S08_AXIS_tlast_converter->scalar_out(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_transactor->TLAST(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tvalid_converter");
    mp_S08_AXIS_tvalid_converter->vector_in(S08_AXIS_tvalid);
    mp_S08_AXIS_tvalid_converter->scalar_out(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_transactor->TVALID(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S08_AXIS_tready_converter");
    mp_S08_AXIS_tready_converter->scalar_in(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_tready_converter->vector_out(S08_AXIS_tready);
    mp_S08_AXIS_transactor->TREADY(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_transactor->CLK(aclk0);
    mp_S08_AXIS_transactor->RST(aresetn0);

    // S08_AXIS' transactor sockets

    mp_impl->S08_AXIS_tlm_axis_socket->bind(*(mp_S08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S09_AXIS' transactor parameters
    xsc::common_cpp::properties S09_AXIS_transactor_param_props;
    S09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S09_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S09_AXIS_transactor", S09_AXIS_transactor_param_props);

    // S09_AXIS' transactor ports

    mp_S09_AXIS_transactor->TDATA(S09_AXIS_tdata);
    mp_S09_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tlast_converter");
    mp_S09_AXIS_tlast_converter->vector_in(S09_AXIS_tlast);
    mp_S09_AXIS_tlast_converter->scalar_out(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_transactor->TLAST(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tvalid_converter");
    mp_S09_AXIS_tvalid_converter->vector_in(S09_AXIS_tvalid);
    mp_S09_AXIS_tvalid_converter->scalar_out(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_transactor->TVALID(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S09_AXIS_tready_converter");
    mp_S09_AXIS_tready_converter->scalar_in(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_tready_converter->vector_out(S09_AXIS_tready);
    mp_S09_AXIS_transactor->TREADY(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_transactor->CLK(aclk0);
    mp_S09_AXIS_transactor->RST(aresetn0);

    // S09_AXIS' transactor sockets

    mp_impl->S09_AXIS_tlm_axis_socket->bind(*(mp_S09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S10_AXIS' transactor parameters
    xsc::common_cpp::properties S10_AXIS_transactor_param_props;
    S10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S10_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S10_AXIS_transactor", S10_AXIS_transactor_param_props);

    // S10_AXIS' transactor ports

    mp_S10_AXIS_transactor->TDATA(S10_AXIS_tdata);
    mp_S10_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tlast_converter");
    mp_S10_AXIS_tlast_converter->vector_in(S10_AXIS_tlast);
    mp_S10_AXIS_tlast_converter->scalar_out(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_transactor->TLAST(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tvalid_converter");
    mp_S10_AXIS_tvalid_converter->vector_in(S10_AXIS_tvalid);
    mp_S10_AXIS_tvalid_converter->scalar_out(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_transactor->TVALID(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S10_AXIS_tready_converter");
    mp_S10_AXIS_tready_converter->scalar_in(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_tready_converter->vector_out(S10_AXIS_tready);
    mp_S10_AXIS_transactor->TREADY(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_transactor->CLK(aclk0);
    mp_S10_AXIS_transactor->RST(aresetn0);

    // S10_AXIS' transactor sockets

    mp_impl->S10_AXIS_tlm_axis_socket->bind(*(mp_S10_AXIS_transactor->socket));
  }
  else
  {
  }

}

#endif // XM_SYSTEMC




#ifdef RIVIERA
integration_platform_ai_engine_0_0::integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm) : integration_platform_ai_engine_0_0_sc(nm), S00_AXI_awid("S00_AXI_awid"), S00_AXI_awaddr("S00_AXI_awaddr"), S00_AXI_awlen("S00_AXI_awlen"), S00_AXI_awsize("S00_AXI_awsize"), S00_AXI_awburst("S00_AXI_awburst"), S00_AXI_awlock("S00_AXI_awlock"), S00_AXI_awcache("S00_AXI_awcache"), S00_AXI_awprot("S00_AXI_awprot"), S00_AXI_awregion("S00_AXI_awregion"), S00_AXI_awqos("S00_AXI_awqos"), S00_AXI_awvalid("S00_AXI_awvalid"), S00_AXI_awready("S00_AXI_awready"), S00_AXI_wdata("S00_AXI_wdata"), S00_AXI_wstrb("S00_AXI_wstrb"), S00_AXI_wlast("S00_AXI_wlast"), S00_AXI_wuser("S00_AXI_wuser"), S00_AXI_wvalid("S00_AXI_wvalid"), S00_AXI_wready("S00_AXI_wready"), S00_AXI_bid("S00_AXI_bid"), S00_AXI_bresp("S00_AXI_bresp"), S00_AXI_bvalid("S00_AXI_bvalid"), S00_AXI_bready("S00_AXI_bready"), S00_AXI_arid("S00_AXI_arid"), S00_AXI_araddr("S00_AXI_araddr"), S00_AXI_arlen("S00_AXI_arlen"), S00_AXI_arsize("S00_AXI_arsize"), S00_AXI_arburst("S00_AXI_arburst"), S00_AXI_arlock("S00_AXI_arlock"), S00_AXI_arcache("S00_AXI_arcache"), S00_AXI_arprot("S00_AXI_arprot"), S00_AXI_arregion("S00_AXI_arregion"), S00_AXI_arqos("S00_AXI_arqos"), S00_AXI_arvalid("S00_AXI_arvalid"), S00_AXI_arready("S00_AXI_arready"), S00_AXI_rid("S00_AXI_rid"), S00_AXI_rdata("S00_AXI_rdata"), S00_AXI_rresp("S00_AXI_rresp"), S00_AXI_rlast("S00_AXI_rlast"), S00_AXI_ruser("S00_AXI_ruser"), S00_AXI_rvalid("S00_AXI_rvalid"), S00_AXI_rready("S00_AXI_rready"), s00_axi_aclk("s00_axi_aclk"), M00_AXIS_tdata("M00_AXIS_tdata"), M00_AXIS_tkeep("M00_AXIS_tkeep"), M00_AXIS_tlast("M00_AXIS_tlast"), M00_AXIS_tvalid("M00_AXIS_tvalid"), M00_AXIS_tready("M00_AXIS_tready"), M01_AXIS_tdata("M01_AXIS_tdata"), M01_AXIS_tkeep("M01_AXIS_tkeep"), M01_AXIS_tlast("M01_AXIS_tlast"), M01_AXIS_tvalid("M01_AXIS_tvalid"), M01_AXIS_tready("M01_AXIS_tready"), M02_AXIS_tdata("M02_AXIS_tdata"), M02_AXIS_tkeep("M02_AXIS_tkeep"), M02_AXIS_tlast("M02_AXIS_tlast"), M02_AXIS_tvalid("M02_AXIS_tvalid"), M02_AXIS_tready("M02_AXIS_tready"), M03_AXIS_tdata("M03_AXIS_tdata"), M03_AXIS_tkeep("M03_AXIS_tkeep"), M03_AXIS_tlast("M03_AXIS_tlast"), M03_AXIS_tvalid("M03_AXIS_tvalid"), M03_AXIS_tready("M03_AXIS_tready"), M04_AXIS_tdata("M04_AXIS_tdata"), M04_AXIS_tkeep("M04_AXIS_tkeep"), M04_AXIS_tlast("M04_AXIS_tlast"), M04_AXIS_tvalid("M04_AXIS_tvalid"), M04_AXIS_tready("M04_AXIS_tready"), M05_AXIS_tdata("M05_AXIS_tdata"), M05_AXIS_tkeep("M05_AXIS_tkeep"), M05_AXIS_tlast("M05_AXIS_tlast"), M05_AXIS_tvalid("M05_AXIS_tvalid"), M05_AXIS_tready("M05_AXIS_tready"), M06_AXIS_tdata("M06_AXIS_tdata"), M06_AXIS_tkeep("M06_AXIS_tkeep"), M06_AXIS_tlast("M06_AXIS_tlast"), M06_AXIS_tvalid("M06_AXIS_tvalid"), M06_AXIS_tready("M06_AXIS_tready"), M07_AXIS_tdata("M07_AXIS_tdata"), M07_AXIS_tkeep("M07_AXIS_tkeep"), M07_AXIS_tlast("M07_AXIS_tlast"), M07_AXIS_tvalid("M07_AXIS_tvalid"), M07_AXIS_tready("M07_AXIS_tready"), M08_AXIS_tdata("M08_AXIS_tdata"), M08_AXIS_tkeep("M08_AXIS_tkeep"), M08_AXIS_tlast("M08_AXIS_tlast"), M08_AXIS_tvalid("M08_AXIS_tvalid"), M08_AXIS_tready("M08_AXIS_tready"), M09_AXIS_tdata("M09_AXIS_tdata"), M09_AXIS_tkeep("M09_AXIS_tkeep"), M09_AXIS_tlast("M09_AXIS_tlast"), M09_AXIS_tvalid("M09_AXIS_tvalid"), M09_AXIS_tready("M09_AXIS_tready"), M10_AXIS_tdata("M10_AXIS_tdata"), M10_AXIS_tkeep("M10_AXIS_tkeep"), M10_AXIS_tlast("M10_AXIS_tlast"), M10_AXIS_tvalid("M10_AXIS_tvalid"), M10_AXIS_tready("M10_AXIS_tready"), S00_AXIS_tdata("S00_AXIS_tdata"), S00_AXIS_tlast("S00_AXIS_tlast"), S00_AXIS_tvalid("S00_AXIS_tvalid"), S00_AXIS_tready("S00_AXIS_tready"), S01_AXIS_tdata("S01_AXIS_tdata"), S01_AXIS_tlast("S01_AXIS_tlast"), S01_AXIS_tvalid("S01_AXIS_tvalid"), S01_AXIS_tready("S01_AXIS_tready"), S02_AXIS_tdata("S02_AXIS_tdata"), S02_AXIS_tlast("S02_AXIS_tlast"), S02_AXIS_tvalid("S02_AXIS_tvalid"), S02_AXIS_tready("S02_AXIS_tready"), S03_AXIS_tdata("S03_AXIS_tdata"), S03_AXIS_tlast("S03_AXIS_tlast"), S03_AXIS_tvalid("S03_AXIS_tvalid"), S03_AXIS_tready("S03_AXIS_tready"), S04_AXIS_tdata("S04_AXIS_tdata"), S04_AXIS_tlast("S04_AXIS_tlast"), S04_AXIS_tvalid("S04_AXIS_tvalid"), S04_AXIS_tready("S04_AXIS_tready"), S05_AXIS_tdata("S05_AXIS_tdata"), S05_AXIS_tlast("S05_AXIS_tlast"), S05_AXIS_tvalid("S05_AXIS_tvalid"), S05_AXIS_tready("S05_AXIS_tready"), S06_AXIS_tdata("S06_AXIS_tdata"), S06_AXIS_tlast("S06_AXIS_tlast"), S06_AXIS_tvalid("S06_AXIS_tvalid"), S06_AXIS_tready("S06_AXIS_tready"), S07_AXIS_tdata("S07_AXIS_tdata"), S07_AXIS_tlast("S07_AXIS_tlast"), S07_AXIS_tvalid("S07_AXIS_tvalid"), S07_AXIS_tready("S07_AXIS_tready"), S08_AXIS_tdata("S08_AXIS_tdata"), S08_AXIS_tlast("S08_AXIS_tlast"), S08_AXIS_tvalid("S08_AXIS_tvalid"), S08_AXIS_tready("S08_AXIS_tready"), S09_AXIS_tdata("S09_AXIS_tdata"), S09_AXIS_tlast("S09_AXIS_tlast"), S09_AXIS_tvalid("S09_AXIS_tvalid"), S09_AXIS_tready("S09_AXIS_tready"), S10_AXIS_tdata("S10_AXIS_tdata"), S10_AXIS_tlast("S10_AXIS_tlast"), S10_AXIS_tvalid("S10_AXIS_tvalid"), S10_AXIS_tready("S10_AXIS_tready"), aclk0("aclk0"), aresetn0("aresetn0")
{

  // initialize pins
  mp_impl->s00_axi_aclk(s00_axi_aclk);
  mp_impl->aclk0(aclk0);
  mp_impl->aresetn0(aresetn0);

  // initialize transactors
  mp_S00_AXI_transactor = NULL;
  mp_S00_AXI_awvalid_converter = NULL;
  mp_S00_AXI_awready_converter = NULL;
  mp_S00_AXI_wlast_converter = NULL;
  mp_S00_AXI_wvalid_converter = NULL;
  mp_S00_AXI_wready_converter = NULL;
  mp_S00_AXI_bvalid_converter = NULL;
  mp_S00_AXI_bready_converter = NULL;
  mp_S00_AXI_arvalid_converter = NULL;
  mp_S00_AXI_arready_converter = NULL;
  mp_S00_AXI_rlast_converter = NULL;
  mp_S00_AXI_rvalid_converter = NULL;
  mp_S00_AXI_rready_converter = NULL;
  mp_M00_AXIS_transactor = NULL;
  mp_M00_AXIS_tlast_converter = NULL;
  mp_M00_AXIS_tvalid_converter = NULL;
  mp_M00_AXIS_tready_converter = NULL;
  mp_M01_AXIS_transactor = NULL;
  mp_M01_AXIS_tlast_converter = NULL;
  mp_M01_AXIS_tvalid_converter = NULL;
  mp_M01_AXIS_tready_converter = NULL;
  mp_M02_AXIS_transactor = NULL;
  mp_M02_AXIS_tlast_converter = NULL;
  mp_M02_AXIS_tvalid_converter = NULL;
  mp_M02_AXIS_tready_converter = NULL;
  mp_M03_AXIS_transactor = NULL;
  mp_M03_AXIS_tlast_converter = NULL;
  mp_M03_AXIS_tvalid_converter = NULL;
  mp_M03_AXIS_tready_converter = NULL;
  mp_M04_AXIS_transactor = NULL;
  mp_M04_AXIS_tlast_converter = NULL;
  mp_M04_AXIS_tvalid_converter = NULL;
  mp_M04_AXIS_tready_converter = NULL;
  mp_M05_AXIS_transactor = NULL;
  mp_M05_AXIS_tlast_converter = NULL;
  mp_M05_AXIS_tvalid_converter = NULL;
  mp_M05_AXIS_tready_converter = NULL;
  mp_M06_AXIS_transactor = NULL;
  mp_M06_AXIS_tlast_converter = NULL;
  mp_M06_AXIS_tvalid_converter = NULL;
  mp_M06_AXIS_tready_converter = NULL;
  mp_M07_AXIS_transactor = NULL;
  mp_M07_AXIS_tlast_converter = NULL;
  mp_M07_AXIS_tvalid_converter = NULL;
  mp_M07_AXIS_tready_converter = NULL;
  mp_M08_AXIS_transactor = NULL;
  mp_M08_AXIS_tlast_converter = NULL;
  mp_M08_AXIS_tvalid_converter = NULL;
  mp_M08_AXIS_tready_converter = NULL;
  mp_M09_AXIS_transactor = NULL;
  mp_M09_AXIS_tlast_converter = NULL;
  mp_M09_AXIS_tvalid_converter = NULL;
  mp_M09_AXIS_tready_converter = NULL;
  mp_M10_AXIS_transactor = NULL;
  mp_M10_AXIS_tlast_converter = NULL;
  mp_M10_AXIS_tvalid_converter = NULL;
  mp_M10_AXIS_tready_converter = NULL;
  mp_S00_AXIS_transactor = NULL;
  mp_S00_AXIS_tlast_converter = NULL;
  mp_S00_AXIS_tvalid_converter = NULL;
  mp_S00_AXIS_tready_converter = NULL;
  mp_S01_AXIS_transactor = NULL;
  mp_S01_AXIS_tlast_converter = NULL;
  mp_S01_AXIS_tvalid_converter = NULL;
  mp_S01_AXIS_tready_converter = NULL;
  mp_S02_AXIS_transactor = NULL;
  mp_S02_AXIS_tlast_converter = NULL;
  mp_S02_AXIS_tvalid_converter = NULL;
  mp_S02_AXIS_tready_converter = NULL;
  mp_S03_AXIS_transactor = NULL;
  mp_S03_AXIS_tlast_converter = NULL;
  mp_S03_AXIS_tvalid_converter = NULL;
  mp_S03_AXIS_tready_converter = NULL;
  mp_S04_AXIS_transactor = NULL;
  mp_S04_AXIS_tlast_converter = NULL;
  mp_S04_AXIS_tvalid_converter = NULL;
  mp_S04_AXIS_tready_converter = NULL;
  mp_S05_AXIS_transactor = NULL;
  mp_S05_AXIS_tlast_converter = NULL;
  mp_S05_AXIS_tvalid_converter = NULL;
  mp_S05_AXIS_tready_converter = NULL;
  mp_S06_AXIS_transactor = NULL;
  mp_S06_AXIS_tlast_converter = NULL;
  mp_S06_AXIS_tvalid_converter = NULL;
  mp_S06_AXIS_tready_converter = NULL;
  mp_S07_AXIS_transactor = NULL;
  mp_S07_AXIS_tlast_converter = NULL;
  mp_S07_AXIS_tvalid_converter = NULL;
  mp_S07_AXIS_tready_converter = NULL;
  mp_S08_AXIS_transactor = NULL;
  mp_S08_AXIS_tlast_converter = NULL;
  mp_S08_AXIS_tvalid_converter = NULL;
  mp_S08_AXIS_tready_converter = NULL;
  mp_S09_AXIS_transactor = NULL;
  mp_S09_AXIS_tlast_converter = NULL;
  mp_S09_AXIS_tvalid_converter = NULL;
  mp_S09_AXIS_tready_converter = NULL;
  mp_S10_AXIS_transactor = NULL;
  mp_S10_AXIS_tlast_converter = NULL;
  mp_S10_AXIS_tvalid_converter = NULL;
  mp_S10_AXIS_tready_converter = NULL;

  // initialize socket stubs

}

void integration_platform_ai_engine_0_0::before_end_of_elaboration()
{
  // configure 'S00_AXI' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXI_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXI' transactor parameters
    xsc::common_cpp::properties S00_AXI_transactor_param_props;
    S00_AXI_transactor_param_props.addLong("DATA_WIDTH", "128");
    S00_AXI_transactor_param_props.addLong("FREQ_HZ", "1250000000");
    S00_AXI_transactor_param_props.addLong("ID_WIDTH", "16");
    S00_AXI_transactor_param_props.addLong("ADDR_WIDTH", "42");
    S00_AXI_transactor_param_props.addLong("AWUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("ARUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("RUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("BUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("HAS_BURST", "1");
    S00_AXI_transactor_param_props.addLong("HAS_LOCK", "1");
    S00_AXI_transactor_param_props.addLong("HAS_PROT", "1");
    S00_AXI_transactor_param_props.addLong("HAS_CACHE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_QOS", "1");
    S00_AXI_transactor_param_props.addLong("HAS_REGION", "1");
    S00_AXI_transactor_param_props.addLong("HAS_WSTRB", "1");
    S00_AXI_transactor_param_props.addLong("HAS_BRESP", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RRESP", "1");
    S00_AXI_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    S00_AXI_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    S00_AXI_transactor_param_props.addLong("NUM_READ_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("HAS_SIZE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXI_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXI_transactor_param_props.addString("PROTOCOL", "AXI4");
    S00_AXI_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    S00_AXI_transactor_param_props.addString("CLK_DOMAIN", "bd_39e0_noc_ai_mm_0_0_s_axi_aclk");
    S00_AXI_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXI_transactor_param_props.addString("CATEGORY", "NOC");
    S00_AXI_transactor_param_props.addString("PHYSICAL_CHANNEL", "NOC_NSU_TO_AIE");

    mp_S00_AXI_transactor = new xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>("S00_AXI_transactor", S00_AXI_transactor_param_props);

    // S00_AXI' transactor ports

    mp_S00_AXI_transactor->AWID(S00_AXI_awid);
    mp_S00_AXI_transactor->AWADDR(S00_AXI_awaddr);
    mp_S00_AXI_transactor->AWLEN(S00_AXI_awlen);
    mp_S00_AXI_transactor->AWSIZE(S00_AXI_awsize);
    mp_S00_AXI_transactor->AWBURST(S00_AXI_awburst);
    mp_S00_AXI_transactor->AWLOCK(S00_AXI_awlock);
    mp_S00_AXI_transactor->AWCACHE(S00_AXI_awcache);
    mp_S00_AXI_transactor->AWPROT(S00_AXI_awprot);
    mp_S00_AXI_transactor->AWREGION(S00_AXI_awregion);
    mp_S00_AXI_transactor->AWQOS(S00_AXI_awqos);
    mp_S00_AXI_awvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_awvalid_converter");
    mp_S00_AXI_awvalid_converter->vector_in(S00_AXI_awvalid);
    mp_S00_AXI_awvalid_converter->scalar_out(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_transactor->AWVALID(m_S00_AXI_awvalid_converter_signal);
    mp_S00_AXI_awready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_awready_converter");
    mp_S00_AXI_awready_converter->scalar_in(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_awready_converter->vector_out(S00_AXI_awready);
    mp_S00_AXI_transactor->AWREADY(m_S00_AXI_awready_converter_signal);
    mp_S00_AXI_transactor->WDATA(S00_AXI_wdata);
    mp_S00_AXI_transactor->WSTRB(S00_AXI_wstrb);
    mp_S00_AXI_wlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wlast_converter");
    mp_S00_AXI_wlast_converter->vector_in(S00_AXI_wlast);
    mp_S00_AXI_wlast_converter->scalar_out(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WLAST(m_S00_AXI_wlast_converter_signal);
    mp_S00_AXI_transactor->WUSER(S00_AXI_wuser);
    mp_S00_AXI_wvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wvalid_converter");
    mp_S00_AXI_wvalid_converter->vector_in(S00_AXI_wvalid);
    mp_S00_AXI_wvalid_converter->scalar_out(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_transactor->WVALID(m_S00_AXI_wvalid_converter_signal);
    mp_S00_AXI_wready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_wready_converter");
    mp_S00_AXI_wready_converter->scalar_in(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_wready_converter->vector_out(S00_AXI_wready);
    mp_S00_AXI_transactor->WREADY(m_S00_AXI_wready_converter_signal);
    mp_S00_AXI_transactor->BID(S00_AXI_bid);
    mp_S00_AXI_transactor->BRESP(S00_AXI_bresp);
    mp_S00_AXI_bvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_bvalid_converter");
    mp_S00_AXI_bvalid_converter->scalar_in(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bvalid_converter->vector_out(S00_AXI_bvalid);
    mp_S00_AXI_transactor->BVALID(m_S00_AXI_bvalid_converter_signal);
    mp_S00_AXI_bready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_bready_converter");
    mp_S00_AXI_bready_converter->vector_in(S00_AXI_bready);
    mp_S00_AXI_bready_converter->scalar_out(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->BREADY(m_S00_AXI_bready_converter_signal);
    mp_S00_AXI_transactor->ARID(S00_AXI_arid);
    mp_S00_AXI_transactor->ARADDR(S00_AXI_araddr);
    mp_S00_AXI_transactor->ARLEN(S00_AXI_arlen);
    mp_S00_AXI_transactor->ARSIZE(S00_AXI_arsize);
    mp_S00_AXI_transactor->ARBURST(S00_AXI_arburst);
    mp_S00_AXI_transactor->ARLOCK(S00_AXI_arlock);
    mp_S00_AXI_transactor->ARCACHE(S00_AXI_arcache);
    mp_S00_AXI_transactor->ARPROT(S00_AXI_arprot);
    mp_S00_AXI_transactor->ARREGION(S00_AXI_arregion);
    mp_S00_AXI_transactor->ARQOS(S00_AXI_arqos);
    mp_S00_AXI_arvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_arvalid_converter");
    mp_S00_AXI_arvalid_converter->vector_in(S00_AXI_arvalid);
    mp_S00_AXI_arvalid_converter->scalar_out(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_transactor->ARVALID(m_S00_AXI_arvalid_converter_signal);
    mp_S00_AXI_arready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_arready_converter");
    mp_S00_AXI_arready_converter->scalar_in(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_arready_converter->vector_out(S00_AXI_arready);
    mp_S00_AXI_transactor->ARREADY(m_S00_AXI_arready_converter_signal);
    mp_S00_AXI_transactor->RID(S00_AXI_rid);
    mp_S00_AXI_transactor->RDATA(S00_AXI_rdata);
    mp_S00_AXI_transactor->RRESP(S00_AXI_rresp);
    mp_S00_AXI_rlast_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rlast_converter");
    mp_S00_AXI_rlast_converter->scalar_in(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_rlast_converter->vector_out(S00_AXI_rlast);
    mp_S00_AXI_transactor->RLAST(m_S00_AXI_rlast_converter_signal);
    mp_S00_AXI_transactor->RUSER(S00_AXI_ruser);
    mp_S00_AXI_rvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rvalid_converter");
    mp_S00_AXI_rvalid_converter->scalar_in(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rvalid_converter->vector_out(S00_AXI_rvalid);
    mp_S00_AXI_transactor->RVALID(m_S00_AXI_rvalid_converter_signal);
    mp_S00_AXI_rready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_rready_converter");
    mp_S00_AXI_rready_converter->vector_in(S00_AXI_rready);
    mp_S00_AXI_rready_converter->scalar_out(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->RREADY(m_S00_AXI_rready_converter_signal);
    mp_S00_AXI_transactor->CLK(s00_axi_aclk);
    mp_S00_AXI_transactor->RST(aresetn0);

    // S00_AXI' transactor sockets

    mp_impl->S00_AXI_tlm_aximm_read_socket->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_impl->S00_AXI_tlm_aximm_write_socket->bind(*(mp_S00_AXI_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'M00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M00_AXIS' transactor parameters
    xsc::common_cpp::properties M00_AXIS_transactor_param_props;
    M00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M00_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M00_AXIS_transactor", M00_AXIS_transactor_param_props);

    // M00_AXIS' transactor ports

    mp_M00_AXIS_transactor->TDATA(M00_AXIS_tdata);
    mp_M00_AXIS_transactor->TKEEP(M00_AXIS_tkeep);
    mp_M00_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tlast_converter");
    mp_M00_AXIS_tlast_converter->scalar_in(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tlast_converter->vector_out(M00_AXIS_tlast);
    mp_M00_AXIS_transactor->TLAST(m_M00_AXIS_tlast_converter_signal);
    mp_M00_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tvalid_converter");
    mp_M00_AXIS_tvalid_converter->scalar_in(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tvalid_converter->vector_out(M00_AXIS_tvalid);
    mp_M00_AXIS_transactor->TVALID(m_M00_AXIS_tvalid_converter_signal);
    mp_M00_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M00_AXIS_tready_converter");
    mp_M00_AXIS_tready_converter->vector_in(M00_AXIS_tready);
    mp_M00_AXIS_tready_converter->scalar_out(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->TREADY(m_M00_AXIS_tready_converter_signal);
    mp_M00_AXIS_transactor->CLK(aclk0);
    mp_M00_AXIS_transactor->RST(aresetn0);

    // M00_AXIS' transactor sockets

    mp_impl->M00_AXIS_tlm_axis_socket->bind(*(mp_M00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M01_AXIS' transactor parameters
    xsc::common_cpp::properties M01_AXIS_transactor_param_props;
    M01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M01_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M01_AXIS_transactor", M01_AXIS_transactor_param_props);

    // M01_AXIS' transactor ports

    mp_M01_AXIS_transactor->TDATA(M01_AXIS_tdata);
    mp_M01_AXIS_transactor->TKEEP(M01_AXIS_tkeep);
    mp_M01_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tlast_converter");
    mp_M01_AXIS_tlast_converter->scalar_in(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tlast_converter->vector_out(M01_AXIS_tlast);
    mp_M01_AXIS_transactor->TLAST(m_M01_AXIS_tlast_converter_signal);
    mp_M01_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tvalid_converter");
    mp_M01_AXIS_tvalid_converter->scalar_in(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tvalid_converter->vector_out(M01_AXIS_tvalid);
    mp_M01_AXIS_transactor->TVALID(m_M01_AXIS_tvalid_converter_signal);
    mp_M01_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M01_AXIS_tready_converter");
    mp_M01_AXIS_tready_converter->vector_in(M01_AXIS_tready);
    mp_M01_AXIS_tready_converter->scalar_out(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->TREADY(m_M01_AXIS_tready_converter_signal);
    mp_M01_AXIS_transactor->CLK(aclk0);
    mp_M01_AXIS_transactor->RST(aresetn0);

    // M01_AXIS' transactor sockets

    mp_impl->M01_AXIS_tlm_axis_socket->bind(*(mp_M01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M02_AXIS' transactor parameters
    xsc::common_cpp::properties M02_AXIS_transactor_param_props;
    M02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M02_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M02_AXIS_transactor", M02_AXIS_transactor_param_props);

    // M02_AXIS' transactor ports

    mp_M02_AXIS_transactor->TDATA(M02_AXIS_tdata);
    mp_M02_AXIS_transactor->TKEEP(M02_AXIS_tkeep);
    mp_M02_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tlast_converter");
    mp_M02_AXIS_tlast_converter->scalar_in(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tlast_converter->vector_out(M02_AXIS_tlast);
    mp_M02_AXIS_transactor->TLAST(m_M02_AXIS_tlast_converter_signal);
    mp_M02_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tvalid_converter");
    mp_M02_AXIS_tvalid_converter->scalar_in(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tvalid_converter->vector_out(M02_AXIS_tvalid);
    mp_M02_AXIS_transactor->TVALID(m_M02_AXIS_tvalid_converter_signal);
    mp_M02_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M02_AXIS_tready_converter");
    mp_M02_AXIS_tready_converter->vector_in(M02_AXIS_tready);
    mp_M02_AXIS_tready_converter->scalar_out(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->TREADY(m_M02_AXIS_tready_converter_signal);
    mp_M02_AXIS_transactor->CLK(aclk0);
    mp_M02_AXIS_transactor->RST(aresetn0);

    // M02_AXIS' transactor sockets

    mp_impl->M02_AXIS_tlm_axis_socket->bind(*(mp_M02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M03_AXIS' transactor parameters
    xsc::common_cpp::properties M03_AXIS_transactor_param_props;
    M03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M03_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M03_AXIS_transactor", M03_AXIS_transactor_param_props);

    // M03_AXIS' transactor ports

    mp_M03_AXIS_transactor->TDATA(M03_AXIS_tdata);
    mp_M03_AXIS_transactor->TKEEP(M03_AXIS_tkeep);
    mp_M03_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tlast_converter");
    mp_M03_AXIS_tlast_converter->scalar_in(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tlast_converter->vector_out(M03_AXIS_tlast);
    mp_M03_AXIS_transactor->TLAST(m_M03_AXIS_tlast_converter_signal);
    mp_M03_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tvalid_converter");
    mp_M03_AXIS_tvalid_converter->scalar_in(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tvalid_converter->vector_out(M03_AXIS_tvalid);
    mp_M03_AXIS_transactor->TVALID(m_M03_AXIS_tvalid_converter_signal);
    mp_M03_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M03_AXIS_tready_converter");
    mp_M03_AXIS_tready_converter->vector_in(M03_AXIS_tready);
    mp_M03_AXIS_tready_converter->scalar_out(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->TREADY(m_M03_AXIS_tready_converter_signal);
    mp_M03_AXIS_transactor->CLK(aclk0);
    mp_M03_AXIS_transactor->RST(aresetn0);

    // M03_AXIS' transactor sockets

    mp_impl->M03_AXIS_tlm_axis_socket->bind(*(mp_M03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M04_AXIS' transactor parameters
    xsc::common_cpp::properties M04_AXIS_transactor_param_props;
    M04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M04_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M04_AXIS_transactor", M04_AXIS_transactor_param_props);

    // M04_AXIS' transactor ports

    mp_M04_AXIS_transactor->TDATA(M04_AXIS_tdata);
    mp_M04_AXIS_transactor->TKEEP(M04_AXIS_tkeep);
    mp_M04_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tlast_converter");
    mp_M04_AXIS_tlast_converter->scalar_in(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tlast_converter->vector_out(M04_AXIS_tlast);
    mp_M04_AXIS_transactor->TLAST(m_M04_AXIS_tlast_converter_signal);
    mp_M04_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tvalid_converter");
    mp_M04_AXIS_tvalid_converter->scalar_in(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tvalid_converter->vector_out(M04_AXIS_tvalid);
    mp_M04_AXIS_transactor->TVALID(m_M04_AXIS_tvalid_converter_signal);
    mp_M04_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M04_AXIS_tready_converter");
    mp_M04_AXIS_tready_converter->vector_in(M04_AXIS_tready);
    mp_M04_AXIS_tready_converter->scalar_out(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->TREADY(m_M04_AXIS_tready_converter_signal);
    mp_M04_AXIS_transactor->CLK(aclk0);
    mp_M04_AXIS_transactor->RST(aresetn0);

    // M04_AXIS' transactor sockets

    mp_impl->M04_AXIS_tlm_axis_socket->bind(*(mp_M04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M05_AXIS' transactor parameters
    xsc::common_cpp::properties M05_AXIS_transactor_param_props;
    M05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M05_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M05_AXIS_transactor", M05_AXIS_transactor_param_props);

    // M05_AXIS' transactor ports

    mp_M05_AXIS_transactor->TDATA(M05_AXIS_tdata);
    mp_M05_AXIS_transactor->TKEEP(M05_AXIS_tkeep);
    mp_M05_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tlast_converter");
    mp_M05_AXIS_tlast_converter->scalar_in(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tlast_converter->vector_out(M05_AXIS_tlast);
    mp_M05_AXIS_transactor->TLAST(m_M05_AXIS_tlast_converter_signal);
    mp_M05_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tvalid_converter");
    mp_M05_AXIS_tvalid_converter->scalar_in(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tvalid_converter->vector_out(M05_AXIS_tvalid);
    mp_M05_AXIS_transactor->TVALID(m_M05_AXIS_tvalid_converter_signal);
    mp_M05_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M05_AXIS_tready_converter");
    mp_M05_AXIS_tready_converter->vector_in(M05_AXIS_tready);
    mp_M05_AXIS_tready_converter->scalar_out(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->TREADY(m_M05_AXIS_tready_converter_signal);
    mp_M05_AXIS_transactor->CLK(aclk0);
    mp_M05_AXIS_transactor->RST(aresetn0);

    // M05_AXIS' transactor sockets

    mp_impl->M05_AXIS_tlm_axis_socket->bind(*(mp_M05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M06_AXIS' transactor parameters
    xsc::common_cpp::properties M06_AXIS_transactor_param_props;
    M06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M06_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M06_AXIS_transactor", M06_AXIS_transactor_param_props);

    // M06_AXIS' transactor ports

    mp_M06_AXIS_transactor->TDATA(M06_AXIS_tdata);
    mp_M06_AXIS_transactor->TKEEP(M06_AXIS_tkeep);
    mp_M06_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tlast_converter");
    mp_M06_AXIS_tlast_converter->scalar_in(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tlast_converter->vector_out(M06_AXIS_tlast);
    mp_M06_AXIS_transactor->TLAST(m_M06_AXIS_tlast_converter_signal);
    mp_M06_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tvalid_converter");
    mp_M06_AXIS_tvalid_converter->scalar_in(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tvalid_converter->vector_out(M06_AXIS_tvalid);
    mp_M06_AXIS_transactor->TVALID(m_M06_AXIS_tvalid_converter_signal);
    mp_M06_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M06_AXIS_tready_converter");
    mp_M06_AXIS_tready_converter->vector_in(M06_AXIS_tready);
    mp_M06_AXIS_tready_converter->scalar_out(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->TREADY(m_M06_AXIS_tready_converter_signal);
    mp_M06_AXIS_transactor->CLK(aclk0);
    mp_M06_AXIS_transactor->RST(aresetn0);

    // M06_AXIS' transactor sockets

    mp_impl->M06_AXIS_tlm_axis_socket->bind(*(mp_M06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M07_AXIS' transactor parameters
    xsc::common_cpp::properties M07_AXIS_transactor_param_props;
    M07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M07_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M07_AXIS_transactor", M07_AXIS_transactor_param_props);

    // M07_AXIS' transactor ports

    mp_M07_AXIS_transactor->TDATA(M07_AXIS_tdata);
    mp_M07_AXIS_transactor->TKEEP(M07_AXIS_tkeep);
    mp_M07_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tlast_converter");
    mp_M07_AXIS_tlast_converter->scalar_in(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tlast_converter->vector_out(M07_AXIS_tlast);
    mp_M07_AXIS_transactor->TLAST(m_M07_AXIS_tlast_converter_signal);
    mp_M07_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tvalid_converter");
    mp_M07_AXIS_tvalid_converter->scalar_in(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tvalid_converter->vector_out(M07_AXIS_tvalid);
    mp_M07_AXIS_transactor->TVALID(m_M07_AXIS_tvalid_converter_signal);
    mp_M07_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M07_AXIS_tready_converter");
    mp_M07_AXIS_tready_converter->vector_in(M07_AXIS_tready);
    mp_M07_AXIS_tready_converter->scalar_out(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->TREADY(m_M07_AXIS_tready_converter_signal);
    mp_M07_AXIS_transactor->CLK(aclk0);
    mp_M07_AXIS_transactor->RST(aresetn0);

    // M07_AXIS' transactor sockets

    mp_impl->M07_AXIS_tlm_axis_socket->bind(*(mp_M07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M08_AXIS' transactor parameters
    xsc::common_cpp::properties M08_AXIS_transactor_param_props;
    M08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M08_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M08_AXIS_transactor", M08_AXIS_transactor_param_props);

    // M08_AXIS' transactor ports

    mp_M08_AXIS_transactor->TDATA(M08_AXIS_tdata);
    mp_M08_AXIS_transactor->TKEEP(M08_AXIS_tkeep);
    mp_M08_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tlast_converter");
    mp_M08_AXIS_tlast_converter->scalar_in(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tlast_converter->vector_out(M08_AXIS_tlast);
    mp_M08_AXIS_transactor->TLAST(m_M08_AXIS_tlast_converter_signal);
    mp_M08_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tvalid_converter");
    mp_M08_AXIS_tvalid_converter->scalar_in(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tvalid_converter->vector_out(M08_AXIS_tvalid);
    mp_M08_AXIS_transactor->TVALID(m_M08_AXIS_tvalid_converter_signal);
    mp_M08_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M08_AXIS_tready_converter");
    mp_M08_AXIS_tready_converter->vector_in(M08_AXIS_tready);
    mp_M08_AXIS_tready_converter->scalar_out(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->TREADY(m_M08_AXIS_tready_converter_signal);
    mp_M08_AXIS_transactor->CLK(aclk0);
    mp_M08_AXIS_transactor->RST(aresetn0);

    // M08_AXIS' transactor sockets

    mp_impl->M08_AXIS_tlm_axis_socket->bind(*(mp_M08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M09_AXIS' transactor parameters
    xsc::common_cpp::properties M09_AXIS_transactor_param_props;
    M09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M09_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M09_AXIS_transactor", M09_AXIS_transactor_param_props);

    // M09_AXIS' transactor ports

    mp_M09_AXIS_transactor->TDATA(M09_AXIS_tdata);
    mp_M09_AXIS_transactor->TKEEP(M09_AXIS_tkeep);
    mp_M09_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tlast_converter");
    mp_M09_AXIS_tlast_converter->scalar_in(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tlast_converter->vector_out(M09_AXIS_tlast);
    mp_M09_AXIS_transactor->TLAST(m_M09_AXIS_tlast_converter_signal);
    mp_M09_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tvalid_converter");
    mp_M09_AXIS_tvalid_converter->scalar_in(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tvalid_converter->vector_out(M09_AXIS_tvalid);
    mp_M09_AXIS_transactor->TVALID(m_M09_AXIS_tvalid_converter_signal);
    mp_M09_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M09_AXIS_tready_converter");
    mp_M09_AXIS_tready_converter->vector_in(M09_AXIS_tready);
    mp_M09_AXIS_tready_converter->scalar_out(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->TREADY(m_M09_AXIS_tready_converter_signal);
    mp_M09_AXIS_transactor->CLK(aclk0);
    mp_M09_AXIS_transactor->RST(aresetn0);

    // M09_AXIS' transactor sockets

    mp_impl->M09_AXIS_tlm_axis_socket->bind(*(mp_M09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'M10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'M10_AXIS' transactor parameters
    xsc::common_cpp::properties M10_AXIS_transactor_param_props;
    M10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M10_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M10_AXIS_transactor", M10_AXIS_transactor_param_props);

    // M10_AXIS' transactor ports

    mp_M10_AXIS_transactor->TDATA(M10_AXIS_tdata);
    mp_M10_AXIS_transactor->TKEEP(M10_AXIS_tkeep);
    mp_M10_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tlast_converter");
    mp_M10_AXIS_tlast_converter->scalar_in(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tlast_converter->vector_out(M10_AXIS_tlast);
    mp_M10_AXIS_transactor->TLAST(m_M10_AXIS_tlast_converter_signal);
    mp_M10_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tvalid_converter");
    mp_M10_AXIS_tvalid_converter->scalar_in(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tvalid_converter->vector_out(M10_AXIS_tvalid);
    mp_M10_AXIS_transactor->TVALID(m_M10_AXIS_tvalid_converter_signal);
    mp_M10_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M10_AXIS_tready_converter");
    mp_M10_AXIS_tready_converter->vector_in(M10_AXIS_tready);
    mp_M10_AXIS_tready_converter->scalar_out(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->TREADY(m_M10_AXIS_tready_converter_signal);
    mp_M10_AXIS_transactor->CLK(aclk0);
    mp_M10_AXIS_transactor->RST(aresetn0);

    // M10_AXIS' transactor sockets

    mp_impl->M10_AXIS_tlm_axis_socket->bind(*(mp_M10_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S00_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S00_AXIS' transactor parameters
    xsc::common_cpp::properties S00_AXIS_transactor_param_props;
    S00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S00_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S00_AXIS_transactor", S00_AXIS_transactor_param_props);

    // S00_AXIS' transactor ports

    mp_S00_AXIS_transactor->TDATA(S00_AXIS_tdata);
    mp_S00_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tlast_converter");
    mp_S00_AXIS_tlast_converter->vector_in(S00_AXIS_tlast);
    mp_S00_AXIS_tlast_converter->scalar_out(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_transactor->TLAST(m_S00_AXIS_tlast_converter_signal);
    mp_S00_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tvalid_converter");
    mp_S00_AXIS_tvalid_converter->vector_in(S00_AXIS_tvalid);
    mp_S00_AXIS_tvalid_converter->scalar_out(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_transactor->TVALID(m_S00_AXIS_tvalid_converter_signal);
    mp_S00_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXIS_tready_converter");
    mp_S00_AXIS_tready_converter->scalar_in(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_tready_converter->vector_out(S00_AXIS_tready);
    mp_S00_AXIS_transactor->TREADY(m_S00_AXIS_tready_converter_signal);
    mp_S00_AXIS_transactor->CLK(aclk0);
    mp_S00_AXIS_transactor->RST(aresetn0);

    // S00_AXIS' transactor sockets

    mp_impl->S00_AXIS_tlm_axis_socket->bind(*(mp_S00_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S01_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S01_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S01_AXIS' transactor parameters
    xsc::common_cpp::properties S01_AXIS_transactor_param_props;
    S01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S01_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S01_AXIS_transactor", S01_AXIS_transactor_param_props);

    // S01_AXIS' transactor ports

    mp_S01_AXIS_transactor->TDATA(S01_AXIS_tdata);
    mp_S01_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tlast_converter");
    mp_S01_AXIS_tlast_converter->vector_in(S01_AXIS_tlast);
    mp_S01_AXIS_tlast_converter->scalar_out(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_transactor->TLAST(m_S01_AXIS_tlast_converter_signal);
    mp_S01_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tvalid_converter");
    mp_S01_AXIS_tvalid_converter->vector_in(S01_AXIS_tvalid);
    mp_S01_AXIS_tvalid_converter->scalar_out(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_transactor->TVALID(m_S01_AXIS_tvalid_converter_signal);
    mp_S01_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S01_AXIS_tready_converter");
    mp_S01_AXIS_tready_converter->scalar_in(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_tready_converter->vector_out(S01_AXIS_tready);
    mp_S01_AXIS_transactor->TREADY(m_S01_AXIS_tready_converter_signal);
    mp_S01_AXIS_transactor->CLK(aclk0);
    mp_S01_AXIS_transactor->RST(aresetn0);

    // S01_AXIS' transactor sockets

    mp_impl->S01_AXIS_tlm_axis_socket->bind(*(mp_S01_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S02_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S02_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S02_AXIS' transactor parameters
    xsc::common_cpp::properties S02_AXIS_transactor_param_props;
    S02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S02_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S02_AXIS_transactor", S02_AXIS_transactor_param_props);

    // S02_AXIS' transactor ports

    mp_S02_AXIS_transactor->TDATA(S02_AXIS_tdata);
    mp_S02_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tlast_converter");
    mp_S02_AXIS_tlast_converter->vector_in(S02_AXIS_tlast);
    mp_S02_AXIS_tlast_converter->scalar_out(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_transactor->TLAST(m_S02_AXIS_tlast_converter_signal);
    mp_S02_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tvalid_converter");
    mp_S02_AXIS_tvalid_converter->vector_in(S02_AXIS_tvalid);
    mp_S02_AXIS_tvalid_converter->scalar_out(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_transactor->TVALID(m_S02_AXIS_tvalid_converter_signal);
    mp_S02_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S02_AXIS_tready_converter");
    mp_S02_AXIS_tready_converter->scalar_in(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_tready_converter->vector_out(S02_AXIS_tready);
    mp_S02_AXIS_transactor->TREADY(m_S02_AXIS_tready_converter_signal);
    mp_S02_AXIS_transactor->CLK(aclk0);
    mp_S02_AXIS_transactor->RST(aresetn0);

    // S02_AXIS' transactor sockets

    mp_impl->S02_AXIS_tlm_axis_socket->bind(*(mp_S02_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S03_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S03_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S03_AXIS' transactor parameters
    xsc::common_cpp::properties S03_AXIS_transactor_param_props;
    S03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S03_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S03_AXIS_transactor", S03_AXIS_transactor_param_props);

    // S03_AXIS' transactor ports

    mp_S03_AXIS_transactor->TDATA(S03_AXIS_tdata);
    mp_S03_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tlast_converter");
    mp_S03_AXIS_tlast_converter->vector_in(S03_AXIS_tlast);
    mp_S03_AXIS_tlast_converter->scalar_out(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_transactor->TLAST(m_S03_AXIS_tlast_converter_signal);
    mp_S03_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tvalid_converter");
    mp_S03_AXIS_tvalid_converter->vector_in(S03_AXIS_tvalid);
    mp_S03_AXIS_tvalid_converter->scalar_out(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_transactor->TVALID(m_S03_AXIS_tvalid_converter_signal);
    mp_S03_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S03_AXIS_tready_converter");
    mp_S03_AXIS_tready_converter->scalar_in(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_tready_converter->vector_out(S03_AXIS_tready);
    mp_S03_AXIS_transactor->TREADY(m_S03_AXIS_tready_converter_signal);
    mp_S03_AXIS_transactor->CLK(aclk0);
    mp_S03_AXIS_transactor->RST(aresetn0);

    // S03_AXIS' transactor sockets

    mp_impl->S03_AXIS_tlm_axis_socket->bind(*(mp_S03_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S04_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S04_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S04_AXIS' transactor parameters
    xsc::common_cpp::properties S04_AXIS_transactor_param_props;
    S04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S04_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S04_AXIS_transactor", S04_AXIS_transactor_param_props);

    // S04_AXIS' transactor ports

    mp_S04_AXIS_transactor->TDATA(S04_AXIS_tdata);
    mp_S04_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tlast_converter");
    mp_S04_AXIS_tlast_converter->vector_in(S04_AXIS_tlast);
    mp_S04_AXIS_tlast_converter->scalar_out(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_transactor->TLAST(m_S04_AXIS_tlast_converter_signal);
    mp_S04_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tvalid_converter");
    mp_S04_AXIS_tvalid_converter->vector_in(S04_AXIS_tvalid);
    mp_S04_AXIS_tvalid_converter->scalar_out(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_transactor->TVALID(m_S04_AXIS_tvalid_converter_signal);
    mp_S04_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S04_AXIS_tready_converter");
    mp_S04_AXIS_tready_converter->scalar_in(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_tready_converter->vector_out(S04_AXIS_tready);
    mp_S04_AXIS_transactor->TREADY(m_S04_AXIS_tready_converter_signal);
    mp_S04_AXIS_transactor->CLK(aclk0);
    mp_S04_AXIS_transactor->RST(aresetn0);

    // S04_AXIS' transactor sockets

    mp_impl->S04_AXIS_tlm_axis_socket->bind(*(mp_S04_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S05_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S05_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S05_AXIS' transactor parameters
    xsc::common_cpp::properties S05_AXIS_transactor_param_props;
    S05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S05_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S05_AXIS_transactor", S05_AXIS_transactor_param_props);

    // S05_AXIS' transactor ports

    mp_S05_AXIS_transactor->TDATA(S05_AXIS_tdata);
    mp_S05_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tlast_converter");
    mp_S05_AXIS_tlast_converter->vector_in(S05_AXIS_tlast);
    mp_S05_AXIS_tlast_converter->scalar_out(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_transactor->TLAST(m_S05_AXIS_tlast_converter_signal);
    mp_S05_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tvalid_converter");
    mp_S05_AXIS_tvalid_converter->vector_in(S05_AXIS_tvalid);
    mp_S05_AXIS_tvalid_converter->scalar_out(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_transactor->TVALID(m_S05_AXIS_tvalid_converter_signal);
    mp_S05_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S05_AXIS_tready_converter");
    mp_S05_AXIS_tready_converter->scalar_in(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_tready_converter->vector_out(S05_AXIS_tready);
    mp_S05_AXIS_transactor->TREADY(m_S05_AXIS_tready_converter_signal);
    mp_S05_AXIS_transactor->CLK(aclk0);
    mp_S05_AXIS_transactor->RST(aresetn0);

    // S05_AXIS' transactor sockets

    mp_impl->S05_AXIS_tlm_axis_socket->bind(*(mp_S05_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S06_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S06_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S06_AXIS' transactor parameters
    xsc::common_cpp::properties S06_AXIS_transactor_param_props;
    S06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S06_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S06_AXIS_transactor", S06_AXIS_transactor_param_props);

    // S06_AXIS' transactor ports

    mp_S06_AXIS_transactor->TDATA(S06_AXIS_tdata);
    mp_S06_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tlast_converter");
    mp_S06_AXIS_tlast_converter->vector_in(S06_AXIS_tlast);
    mp_S06_AXIS_tlast_converter->scalar_out(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_transactor->TLAST(m_S06_AXIS_tlast_converter_signal);
    mp_S06_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tvalid_converter");
    mp_S06_AXIS_tvalid_converter->vector_in(S06_AXIS_tvalid);
    mp_S06_AXIS_tvalid_converter->scalar_out(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_transactor->TVALID(m_S06_AXIS_tvalid_converter_signal);
    mp_S06_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S06_AXIS_tready_converter");
    mp_S06_AXIS_tready_converter->scalar_in(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_tready_converter->vector_out(S06_AXIS_tready);
    mp_S06_AXIS_transactor->TREADY(m_S06_AXIS_tready_converter_signal);
    mp_S06_AXIS_transactor->CLK(aclk0);
    mp_S06_AXIS_transactor->RST(aresetn0);

    // S06_AXIS' transactor sockets

    mp_impl->S06_AXIS_tlm_axis_socket->bind(*(mp_S06_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S07_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S07_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S07_AXIS' transactor parameters
    xsc::common_cpp::properties S07_AXIS_transactor_param_props;
    S07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S07_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S07_AXIS_transactor", S07_AXIS_transactor_param_props);

    // S07_AXIS' transactor ports

    mp_S07_AXIS_transactor->TDATA(S07_AXIS_tdata);
    mp_S07_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tlast_converter");
    mp_S07_AXIS_tlast_converter->vector_in(S07_AXIS_tlast);
    mp_S07_AXIS_tlast_converter->scalar_out(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_transactor->TLAST(m_S07_AXIS_tlast_converter_signal);
    mp_S07_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tvalid_converter");
    mp_S07_AXIS_tvalid_converter->vector_in(S07_AXIS_tvalid);
    mp_S07_AXIS_tvalid_converter->scalar_out(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_transactor->TVALID(m_S07_AXIS_tvalid_converter_signal);
    mp_S07_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S07_AXIS_tready_converter");
    mp_S07_AXIS_tready_converter->scalar_in(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_tready_converter->vector_out(S07_AXIS_tready);
    mp_S07_AXIS_transactor->TREADY(m_S07_AXIS_tready_converter_signal);
    mp_S07_AXIS_transactor->CLK(aclk0);
    mp_S07_AXIS_transactor->RST(aresetn0);

    // S07_AXIS' transactor sockets

    mp_impl->S07_AXIS_tlm_axis_socket->bind(*(mp_S07_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S08_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S08_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S08_AXIS' transactor parameters
    xsc::common_cpp::properties S08_AXIS_transactor_param_props;
    S08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S08_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S08_AXIS_transactor", S08_AXIS_transactor_param_props);

    // S08_AXIS' transactor ports

    mp_S08_AXIS_transactor->TDATA(S08_AXIS_tdata);
    mp_S08_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tlast_converter");
    mp_S08_AXIS_tlast_converter->vector_in(S08_AXIS_tlast);
    mp_S08_AXIS_tlast_converter->scalar_out(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_transactor->TLAST(m_S08_AXIS_tlast_converter_signal);
    mp_S08_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tvalid_converter");
    mp_S08_AXIS_tvalid_converter->vector_in(S08_AXIS_tvalid);
    mp_S08_AXIS_tvalid_converter->scalar_out(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_transactor->TVALID(m_S08_AXIS_tvalid_converter_signal);
    mp_S08_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S08_AXIS_tready_converter");
    mp_S08_AXIS_tready_converter->scalar_in(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_tready_converter->vector_out(S08_AXIS_tready);
    mp_S08_AXIS_transactor->TREADY(m_S08_AXIS_tready_converter_signal);
    mp_S08_AXIS_transactor->CLK(aclk0);
    mp_S08_AXIS_transactor->RST(aresetn0);

    // S08_AXIS' transactor sockets

    mp_impl->S08_AXIS_tlm_axis_socket->bind(*(mp_S08_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S09_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S09_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S09_AXIS' transactor parameters
    xsc::common_cpp::properties S09_AXIS_transactor_param_props;
    S09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S09_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S09_AXIS_transactor", S09_AXIS_transactor_param_props);

    // S09_AXIS' transactor ports

    mp_S09_AXIS_transactor->TDATA(S09_AXIS_tdata);
    mp_S09_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tlast_converter");
    mp_S09_AXIS_tlast_converter->vector_in(S09_AXIS_tlast);
    mp_S09_AXIS_tlast_converter->scalar_out(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_transactor->TLAST(m_S09_AXIS_tlast_converter_signal);
    mp_S09_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tvalid_converter");
    mp_S09_AXIS_tvalid_converter->vector_in(S09_AXIS_tvalid);
    mp_S09_AXIS_tvalid_converter->scalar_out(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_transactor->TVALID(m_S09_AXIS_tvalid_converter_signal);
    mp_S09_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S09_AXIS_tready_converter");
    mp_S09_AXIS_tready_converter->scalar_in(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_tready_converter->vector_out(S09_AXIS_tready);
    mp_S09_AXIS_transactor->TREADY(m_S09_AXIS_tready_converter_signal);
    mp_S09_AXIS_transactor->CLK(aclk0);
    mp_S09_AXIS_transactor->RST(aresetn0);

    // S09_AXIS' transactor sockets

    mp_impl->S09_AXIS_tlm_axis_socket->bind(*(mp_S09_AXIS_transactor->socket));
  }
  else
  {
  }

  // configure 'S10_AXIS' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S10_AXIS_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'S10_AXIS' transactor parameters
    xsc::common_cpp::properties S10_AXIS_transactor_param_props;
    S10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S10_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S10_AXIS_transactor", S10_AXIS_transactor_param_props);

    // S10_AXIS' transactor ports

    mp_S10_AXIS_transactor->TDATA(S10_AXIS_tdata);
    mp_S10_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tlast_converter");
    mp_S10_AXIS_tlast_converter->vector_in(S10_AXIS_tlast);
    mp_S10_AXIS_tlast_converter->scalar_out(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_transactor->TLAST(m_S10_AXIS_tlast_converter_signal);
    mp_S10_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tvalid_converter");
    mp_S10_AXIS_tvalid_converter->vector_in(S10_AXIS_tvalid);
    mp_S10_AXIS_tvalid_converter->scalar_out(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_transactor->TVALID(m_S10_AXIS_tvalid_converter_signal);
    mp_S10_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S10_AXIS_tready_converter");
    mp_S10_AXIS_tready_converter->scalar_in(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_tready_converter->vector_out(S10_AXIS_tready);
    mp_S10_AXIS_transactor->TREADY(m_S10_AXIS_tready_converter_signal);
    mp_S10_AXIS_transactor->CLK(aclk0);
    mp_S10_AXIS_transactor->RST(aresetn0);

    // S10_AXIS' transactor sockets

    mp_impl->S10_AXIS_tlm_axis_socket->bind(*(mp_S10_AXIS_transactor->socket));
  }
  else
  {
  }

}

#endif // RIVIERA




#ifdef VCSSYSTEMC
integration_platform_ai_engine_0_0::integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm) : integration_platform_ai_engine_0_0_sc(nm),  S00_AXI_awid("S00_AXI_awid"), S00_AXI_awaddr("S00_AXI_awaddr"), S00_AXI_awlen("S00_AXI_awlen"), S00_AXI_awsize("S00_AXI_awsize"), S00_AXI_awburst("S00_AXI_awburst"), S00_AXI_awlock("S00_AXI_awlock"), S00_AXI_awcache("S00_AXI_awcache"), S00_AXI_awprot("S00_AXI_awprot"), S00_AXI_awregion("S00_AXI_awregion"), S00_AXI_awqos("S00_AXI_awqos"), S00_AXI_awvalid("S00_AXI_awvalid"), S00_AXI_awready("S00_AXI_awready"), S00_AXI_wdata("S00_AXI_wdata"), S00_AXI_wstrb("S00_AXI_wstrb"), S00_AXI_wlast("S00_AXI_wlast"), S00_AXI_wuser("S00_AXI_wuser"), S00_AXI_wvalid("S00_AXI_wvalid"), S00_AXI_wready("S00_AXI_wready"), S00_AXI_bid("S00_AXI_bid"), S00_AXI_bresp("S00_AXI_bresp"), S00_AXI_bvalid("S00_AXI_bvalid"), S00_AXI_bready("S00_AXI_bready"), S00_AXI_arid("S00_AXI_arid"), S00_AXI_araddr("S00_AXI_araddr"), S00_AXI_arlen("S00_AXI_arlen"), S00_AXI_arsize("S00_AXI_arsize"), S00_AXI_arburst("S00_AXI_arburst"), S00_AXI_arlock("S00_AXI_arlock"), S00_AXI_arcache("S00_AXI_arcache"), S00_AXI_arprot("S00_AXI_arprot"), S00_AXI_arregion("S00_AXI_arregion"), S00_AXI_arqos("S00_AXI_arqos"), S00_AXI_arvalid("S00_AXI_arvalid"), S00_AXI_arready("S00_AXI_arready"), S00_AXI_rid("S00_AXI_rid"), S00_AXI_rdata("S00_AXI_rdata"), S00_AXI_rresp("S00_AXI_rresp"), S00_AXI_rlast("S00_AXI_rlast"), S00_AXI_ruser("S00_AXI_ruser"), S00_AXI_rvalid("S00_AXI_rvalid"), S00_AXI_rready("S00_AXI_rready"), s00_axi_aclk("s00_axi_aclk"), M00_AXIS_tdata("M00_AXIS_tdata"), M00_AXIS_tkeep("M00_AXIS_tkeep"), M00_AXIS_tlast("M00_AXIS_tlast"), M00_AXIS_tvalid("M00_AXIS_tvalid"), M00_AXIS_tready("M00_AXIS_tready"), M01_AXIS_tdata("M01_AXIS_tdata"), M01_AXIS_tkeep("M01_AXIS_tkeep"), M01_AXIS_tlast("M01_AXIS_tlast"), M01_AXIS_tvalid("M01_AXIS_tvalid"), M01_AXIS_tready("M01_AXIS_tready"), M02_AXIS_tdata("M02_AXIS_tdata"), M02_AXIS_tkeep("M02_AXIS_tkeep"), M02_AXIS_tlast("M02_AXIS_tlast"), M02_AXIS_tvalid("M02_AXIS_tvalid"), M02_AXIS_tready("M02_AXIS_tready"), M03_AXIS_tdata("M03_AXIS_tdata"), M03_AXIS_tkeep("M03_AXIS_tkeep"), M03_AXIS_tlast("M03_AXIS_tlast"), M03_AXIS_tvalid("M03_AXIS_tvalid"), M03_AXIS_tready("M03_AXIS_tready"), M04_AXIS_tdata("M04_AXIS_tdata"), M04_AXIS_tkeep("M04_AXIS_tkeep"), M04_AXIS_tlast("M04_AXIS_tlast"), M04_AXIS_tvalid("M04_AXIS_tvalid"), M04_AXIS_tready("M04_AXIS_tready"), M05_AXIS_tdata("M05_AXIS_tdata"), M05_AXIS_tkeep("M05_AXIS_tkeep"), M05_AXIS_tlast("M05_AXIS_tlast"), M05_AXIS_tvalid("M05_AXIS_tvalid"), M05_AXIS_tready("M05_AXIS_tready"), M06_AXIS_tdata("M06_AXIS_tdata"), M06_AXIS_tkeep("M06_AXIS_tkeep"), M06_AXIS_tlast("M06_AXIS_tlast"), M06_AXIS_tvalid("M06_AXIS_tvalid"), M06_AXIS_tready("M06_AXIS_tready"), M07_AXIS_tdata("M07_AXIS_tdata"), M07_AXIS_tkeep("M07_AXIS_tkeep"), M07_AXIS_tlast("M07_AXIS_tlast"), M07_AXIS_tvalid("M07_AXIS_tvalid"), M07_AXIS_tready("M07_AXIS_tready"), M08_AXIS_tdata("M08_AXIS_tdata"), M08_AXIS_tkeep("M08_AXIS_tkeep"), M08_AXIS_tlast("M08_AXIS_tlast"), M08_AXIS_tvalid("M08_AXIS_tvalid"), M08_AXIS_tready("M08_AXIS_tready"), M09_AXIS_tdata("M09_AXIS_tdata"), M09_AXIS_tkeep("M09_AXIS_tkeep"), M09_AXIS_tlast("M09_AXIS_tlast"), M09_AXIS_tvalid("M09_AXIS_tvalid"), M09_AXIS_tready("M09_AXIS_tready"), M10_AXIS_tdata("M10_AXIS_tdata"), M10_AXIS_tkeep("M10_AXIS_tkeep"), M10_AXIS_tlast("M10_AXIS_tlast"), M10_AXIS_tvalid("M10_AXIS_tvalid"), M10_AXIS_tready("M10_AXIS_tready"), S00_AXIS_tdata("S00_AXIS_tdata"), S00_AXIS_tlast("S00_AXIS_tlast"), S00_AXIS_tvalid("S00_AXIS_tvalid"), S00_AXIS_tready("S00_AXIS_tready"), S01_AXIS_tdata("S01_AXIS_tdata"), S01_AXIS_tlast("S01_AXIS_tlast"), S01_AXIS_tvalid("S01_AXIS_tvalid"), S01_AXIS_tready("S01_AXIS_tready"), S02_AXIS_tdata("S02_AXIS_tdata"), S02_AXIS_tlast("S02_AXIS_tlast"), S02_AXIS_tvalid("S02_AXIS_tvalid"), S02_AXIS_tready("S02_AXIS_tready"), S03_AXIS_tdata("S03_AXIS_tdata"), S03_AXIS_tlast("S03_AXIS_tlast"), S03_AXIS_tvalid("S03_AXIS_tvalid"), S03_AXIS_tready("S03_AXIS_tready"), S04_AXIS_tdata("S04_AXIS_tdata"), S04_AXIS_tlast("S04_AXIS_tlast"), S04_AXIS_tvalid("S04_AXIS_tvalid"), S04_AXIS_tready("S04_AXIS_tready"), S05_AXIS_tdata("S05_AXIS_tdata"), S05_AXIS_tlast("S05_AXIS_tlast"), S05_AXIS_tvalid("S05_AXIS_tvalid"), S05_AXIS_tready("S05_AXIS_tready"), S06_AXIS_tdata("S06_AXIS_tdata"), S06_AXIS_tlast("S06_AXIS_tlast"), S06_AXIS_tvalid("S06_AXIS_tvalid"), S06_AXIS_tready("S06_AXIS_tready"), S07_AXIS_tdata("S07_AXIS_tdata"), S07_AXIS_tlast("S07_AXIS_tlast"), S07_AXIS_tvalid("S07_AXIS_tvalid"), S07_AXIS_tready("S07_AXIS_tready"), S08_AXIS_tdata("S08_AXIS_tdata"), S08_AXIS_tlast("S08_AXIS_tlast"), S08_AXIS_tvalid("S08_AXIS_tvalid"), S08_AXIS_tready("S08_AXIS_tready"), S09_AXIS_tdata("S09_AXIS_tdata"), S09_AXIS_tlast("S09_AXIS_tlast"), S09_AXIS_tvalid("S09_AXIS_tvalid"), S09_AXIS_tready("S09_AXIS_tready"), S10_AXIS_tdata("S10_AXIS_tdata"), S10_AXIS_tlast("S10_AXIS_tlast"), S10_AXIS_tvalid("S10_AXIS_tvalid"), S10_AXIS_tready("S10_AXIS_tready"), aclk0("aclk0"), aresetn0("aresetn0")
{
  // initialize pins
  mp_impl->s00_axi_aclk(s00_axi_aclk);
  mp_impl->aclk0(aclk0);
  mp_impl->aresetn0(aresetn0);

  // initialize transactors
  mp_S00_AXI_transactor = NULL;
  mp_S00_AXI_awvalid_converter = NULL;
  mp_S00_AXI_awready_converter = NULL;
  mp_S00_AXI_wlast_converter = NULL;
  mp_S00_AXI_wvalid_converter = NULL;
  mp_S00_AXI_wready_converter = NULL;
  mp_S00_AXI_bvalid_converter = NULL;
  mp_S00_AXI_bready_converter = NULL;
  mp_S00_AXI_arvalid_converter = NULL;
  mp_S00_AXI_arready_converter = NULL;
  mp_S00_AXI_rlast_converter = NULL;
  mp_S00_AXI_rvalid_converter = NULL;
  mp_S00_AXI_rready_converter = NULL;
  mp_M00_AXIS_transactor = NULL;
  mp_M00_AXIS_tlast_converter = NULL;
  mp_M00_AXIS_tvalid_converter = NULL;
  mp_M00_AXIS_tready_converter = NULL;
  mp_M01_AXIS_transactor = NULL;
  mp_M01_AXIS_tlast_converter = NULL;
  mp_M01_AXIS_tvalid_converter = NULL;
  mp_M01_AXIS_tready_converter = NULL;
  mp_M02_AXIS_transactor = NULL;
  mp_M02_AXIS_tlast_converter = NULL;
  mp_M02_AXIS_tvalid_converter = NULL;
  mp_M02_AXIS_tready_converter = NULL;
  mp_M03_AXIS_transactor = NULL;
  mp_M03_AXIS_tlast_converter = NULL;
  mp_M03_AXIS_tvalid_converter = NULL;
  mp_M03_AXIS_tready_converter = NULL;
  mp_M04_AXIS_transactor = NULL;
  mp_M04_AXIS_tlast_converter = NULL;
  mp_M04_AXIS_tvalid_converter = NULL;
  mp_M04_AXIS_tready_converter = NULL;
  mp_M05_AXIS_transactor = NULL;
  mp_M05_AXIS_tlast_converter = NULL;
  mp_M05_AXIS_tvalid_converter = NULL;
  mp_M05_AXIS_tready_converter = NULL;
  mp_M06_AXIS_transactor = NULL;
  mp_M06_AXIS_tlast_converter = NULL;
  mp_M06_AXIS_tvalid_converter = NULL;
  mp_M06_AXIS_tready_converter = NULL;
  mp_M07_AXIS_transactor = NULL;
  mp_M07_AXIS_tlast_converter = NULL;
  mp_M07_AXIS_tvalid_converter = NULL;
  mp_M07_AXIS_tready_converter = NULL;
  mp_M08_AXIS_transactor = NULL;
  mp_M08_AXIS_tlast_converter = NULL;
  mp_M08_AXIS_tvalid_converter = NULL;
  mp_M08_AXIS_tready_converter = NULL;
  mp_M09_AXIS_transactor = NULL;
  mp_M09_AXIS_tlast_converter = NULL;
  mp_M09_AXIS_tvalid_converter = NULL;
  mp_M09_AXIS_tready_converter = NULL;
  mp_M10_AXIS_transactor = NULL;
  mp_M10_AXIS_tlast_converter = NULL;
  mp_M10_AXIS_tvalid_converter = NULL;
  mp_M10_AXIS_tready_converter = NULL;
  mp_S00_AXIS_transactor = NULL;
  mp_S00_AXIS_tlast_converter = NULL;
  mp_S00_AXIS_tvalid_converter = NULL;
  mp_S00_AXIS_tready_converter = NULL;
  mp_S01_AXIS_transactor = NULL;
  mp_S01_AXIS_tlast_converter = NULL;
  mp_S01_AXIS_tvalid_converter = NULL;
  mp_S01_AXIS_tready_converter = NULL;
  mp_S02_AXIS_transactor = NULL;
  mp_S02_AXIS_tlast_converter = NULL;
  mp_S02_AXIS_tvalid_converter = NULL;
  mp_S02_AXIS_tready_converter = NULL;
  mp_S03_AXIS_transactor = NULL;
  mp_S03_AXIS_tlast_converter = NULL;
  mp_S03_AXIS_tvalid_converter = NULL;
  mp_S03_AXIS_tready_converter = NULL;
  mp_S04_AXIS_transactor = NULL;
  mp_S04_AXIS_tlast_converter = NULL;
  mp_S04_AXIS_tvalid_converter = NULL;
  mp_S04_AXIS_tready_converter = NULL;
  mp_S05_AXIS_transactor = NULL;
  mp_S05_AXIS_tlast_converter = NULL;
  mp_S05_AXIS_tvalid_converter = NULL;
  mp_S05_AXIS_tready_converter = NULL;
  mp_S06_AXIS_transactor = NULL;
  mp_S06_AXIS_tlast_converter = NULL;
  mp_S06_AXIS_tvalid_converter = NULL;
  mp_S06_AXIS_tready_converter = NULL;
  mp_S07_AXIS_transactor = NULL;
  mp_S07_AXIS_tlast_converter = NULL;
  mp_S07_AXIS_tvalid_converter = NULL;
  mp_S07_AXIS_tready_converter = NULL;
  mp_S08_AXIS_transactor = NULL;
  mp_S08_AXIS_tlast_converter = NULL;
  mp_S08_AXIS_tvalid_converter = NULL;
  mp_S08_AXIS_tready_converter = NULL;
  mp_S09_AXIS_transactor = NULL;
  mp_S09_AXIS_tlast_converter = NULL;
  mp_S09_AXIS_tvalid_converter = NULL;
  mp_S09_AXIS_tready_converter = NULL;
  mp_S10_AXIS_transactor = NULL;
  mp_S10_AXIS_tlast_converter = NULL;
  mp_S10_AXIS_tvalid_converter = NULL;
  mp_S10_AXIS_tready_converter = NULL;

  // Instantiate Socket Stubs

  // configure S00_AXI_transactor
    xsc::common_cpp::properties S00_AXI_transactor_param_props;
    S00_AXI_transactor_param_props.addLong("DATA_WIDTH", "128");
    S00_AXI_transactor_param_props.addLong("FREQ_HZ", "1250000000");
    S00_AXI_transactor_param_props.addLong("ID_WIDTH", "16");
    S00_AXI_transactor_param_props.addLong("ADDR_WIDTH", "42");
    S00_AXI_transactor_param_props.addLong("AWUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("ARUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("RUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("BUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("HAS_BURST", "1");
    S00_AXI_transactor_param_props.addLong("HAS_LOCK", "1");
    S00_AXI_transactor_param_props.addLong("HAS_PROT", "1");
    S00_AXI_transactor_param_props.addLong("HAS_CACHE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_QOS", "1");
    S00_AXI_transactor_param_props.addLong("HAS_REGION", "1");
    S00_AXI_transactor_param_props.addLong("HAS_WSTRB", "1");
    S00_AXI_transactor_param_props.addLong("HAS_BRESP", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RRESP", "1");
    S00_AXI_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    S00_AXI_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    S00_AXI_transactor_param_props.addLong("NUM_READ_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("HAS_SIZE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXI_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXI_transactor_param_props.addString("PROTOCOL", "AXI4");
    S00_AXI_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    S00_AXI_transactor_param_props.addString("CLK_DOMAIN", "bd_39e0_noc_ai_mm_0_0_s_axi_aclk");
    S00_AXI_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXI_transactor_param_props.addString("CATEGORY", "NOC");
    S00_AXI_transactor_param_props.addString("PHYSICAL_CHANNEL", "NOC_NSU_TO_AIE");

    mp_S00_AXI_transactor = new xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>("S00_AXI_transactor", S00_AXI_transactor_param_props);
  mp_S00_AXI_transactor->AWID(S00_AXI_awid);
  mp_S00_AXI_transactor->AWADDR(S00_AXI_awaddr);
  mp_S00_AXI_transactor->AWLEN(S00_AXI_awlen);
  mp_S00_AXI_transactor->AWSIZE(S00_AXI_awsize);
  mp_S00_AXI_transactor->AWBURST(S00_AXI_awburst);
  mp_S00_AXI_transactor->AWLOCK(S00_AXI_awlock);
  mp_S00_AXI_transactor->AWCACHE(S00_AXI_awcache);
  mp_S00_AXI_transactor->AWPROT(S00_AXI_awprot);
  mp_S00_AXI_transactor->AWREGION(S00_AXI_awregion);
  mp_S00_AXI_transactor->AWQOS(S00_AXI_awqos);
  mp_S00_AXI_awvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_awvalid_converter");
  mp_S00_AXI_awvalid_converter->vector_in(S00_AXI_awvalid);
  mp_S00_AXI_awvalid_converter->scalar_out(m_S00_AXI_awvalid_converter_signal);
  mp_S00_AXI_transactor->AWVALID(m_S00_AXI_awvalid_converter_signal);
  mp_S00_AXI_awready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_awready_converter");
  mp_S00_AXI_awready_converter->scalar_in(m_S00_AXI_awready_converter_signal);
  mp_S00_AXI_awready_converter->vector_out(S00_AXI_awready);
  mp_S00_AXI_transactor->AWREADY(m_S00_AXI_awready_converter_signal);
  mp_S00_AXI_transactor->WDATA(S00_AXI_wdata);
  mp_S00_AXI_transactor->WSTRB(S00_AXI_wstrb);
  mp_S00_AXI_wlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wlast_converter");
  mp_S00_AXI_wlast_converter->vector_in(S00_AXI_wlast);
  mp_S00_AXI_wlast_converter->scalar_out(m_S00_AXI_wlast_converter_signal);
  mp_S00_AXI_transactor->WLAST(m_S00_AXI_wlast_converter_signal);
  mp_S00_AXI_transactor->WUSER(S00_AXI_wuser);
  mp_S00_AXI_wvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wvalid_converter");
  mp_S00_AXI_wvalid_converter->vector_in(S00_AXI_wvalid);
  mp_S00_AXI_wvalid_converter->scalar_out(m_S00_AXI_wvalid_converter_signal);
  mp_S00_AXI_transactor->WVALID(m_S00_AXI_wvalid_converter_signal);
  mp_S00_AXI_wready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_wready_converter");
  mp_S00_AXI_wready_converter->scalar_in(m_S00_AXI_wready_converter_signal);
  mp_S00_AXI_wready_converter->vector_out(S00_AXI_wready);
  mp_S00_AXI_transactor->WREADY(m_S00_AXI_wready_converter_signal);
  mp_S00_AXI_transactor->BID(S00_AXI_bid);
  mp_S00_AXI_transactor->BRESP(S00_AXI_bresp);
  mp_S00_AXI_bvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_bvalid_converter");
  mp_S00_AXI_bvalid_converter->scalar_in(m_S00_AXI_bvalid_converter_signal);
  mp_S00_AXI_bvalid_converter->vector_out(S00_AXI_bvalid);
  mp_S00_AXI_transactor->BVALID(m_S00_AXI_bvalid_converter_signal);
  mp_S00_AXI_bready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_bready_converter");
  mp_S00_AXI_bready_converter->vector_in(S00_AXI_bready);
  mp_S00_AXI_bready_converter->scalar_out(m_S00_AXI_bready_converter_signal);
  mp_S00_AXI_transactor->BREADY(m_S00_AXI_bready_converter_signal);
  mp_S00_AXI_transactor->ARID(S00_AXI_arid);
  mp_S00_AXI_transactor->ARADDR(S00_AXI_araddr);
  mp_S00_AXI_transactor->ARLEN(S00_AXI_arlen);
  mp_S00_AXI_transactor->ARSIZE(S00_AXI_arsize);
  mp_S00_AXI_transactor->ARBURST(S00_AXI_arburst);
  mp_S00_AXI_transactor->ARLOCK(S00_AXI_arlock);
  mp_S00_AXI_transactor->ARCACHE(S00_AXI_arcache);
  mp_S00_AXI_transactor->ARPROT(S00_AXI_arprot);
  mp_S00_AXI_transactor->ARREGION(S00_AXI_arregion);
  mp_S00_AXI_transactor->ARQOS(S00_AXI_arqos);
  mp_S00_AXI_arvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_arvalid_converter");
  mp_S00_AXI_arvalid_converter->vector_in(S00_AXI_arvalid);
  mp_S00_AXI_arvalid_converter->scalar_out(m_S00_AXI_arvalid_converter_signal);
  mp_S00_AXI_transactor->ARVALID(m_S00_AXI_arvalid_converter_signal);
  mp_S00_AXI_arready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_arready_converter");
  mp_S00_AXI_arready_converter->scalar_in(m_S00_AXI_arready_converter_signal);
  mp_S00_AXI_arready_converter->vector_out(S00_AXI_arready);
  mp_S00_AXI_transactor->ARREADY(m_S00_AXI_arready_converter_signal);
  mp_S00_AXI_transactor->RID(S00_AXI_rid);
  mp_S00_AXI_transactor->RDATA(S00_AXI_rdata);
  mp_S00_AXI_transactor->RRESP(S00_AXI_rresp);
  mp_S00_AXI_rlast_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rlast_converter");
  mp_S00_AXI_rlast_converter->scalar_in(m_S00_AXI_rlast_converter_signal);
  mp_S00_AXI_rlast_converter->vector_out(S00_AXI_rlast);
  mp_S00_AXI_transactor->RLAST(m_S00_AXI_rlast_converter_signal);
  mp_S00_AXI_transactor->RUSER(S00_AXI_ruser);
  mp_S00_AXI_rvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rvalid_converter");
  mp_S00_AXI_rvalid_converter->scalar_in(m_S00_AXI_rvalid_converter_signal);
  mp_S00_AXI_rvalid_converter->vector_out(S00_AXI_rvalid);
  mp_S00_AXI_transactor->RVALID(m_S00_AXI_rvalid_converter_signal);
  mp_S00_AXI_rready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_rready_converter");
  mp_S00_AXI_rready_converter->vector_in(S00_AXI_rready);
  mp_S00_AXI_rready_converter->scalar_out(m_S00_AXI_rready_converter_signal);
  mp_S00_AXI_transactor->RREADY(m_S00_AXI_rready_converter_signal);
  mp_S00_AXI_transactor->CLK(s00_axi_aclk);
  mp_S00_AXI_transactor->RST(aresetn0);
  // configure M00_AXIS_transactor
    xsc::common_cpp::properties M00_AXIS_transactor_param_props;
    M00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M00_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M00_AXIS_transactor", M00_AXIS_transactor_param_props);
  mp_M00_AXIS_transactor->TDATA(M00_AXIS_tdata);
  mp_M00_AXIS_transactor->TKEEP(M00_AXIS_tkeep);
  mp_M00_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tlast_converter");
  mp_M00_AXIS_tlast_converter->scalar_in(m_M00_AXIS_tlast_converter_signal);
  mp_M00_AXIS_tlast_converter->vector_out(M00_AXIS_tlast);
  mp_M00_AXIS_transactor->TLAST(m_M00_AXIS_tlast_converter_signal);
  mp_M00_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tvalid_converter");
  mp_M00_AXIS_tvalid_converter->scalar_in(m_M00_AXIS_tvalid_converter_signal);
  mp_M00_AXIS_tvalid_converter->vector_out(M00_AXIS_tvalid);
  mp_M00_AXIS_transactor->TVALID(m_M00_AXIS_tvalid_converter_signal);
  mp_M00_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M00_AXIS_tready_converter");
  mp_M00_AXIS_tready_converter->vector_in(M00_AXIS_tready);
  mp_M00_AXIS_tready_converter->scalar_out(m_M00_AXIS_tready_converter_signal);
  mp_M00_AXIS_transactor->TREADY(m_M00_AXIS_tready_converter_signal);
  mp_M00_AXIS_transactor->CLK(aclk0);
  mp_M00_AXIS_transactor->RST(aresetn0);
  // configure M01_AXIS_transactor
    xsc::common_cpp::properties M01_AXIS_transactor_param_props;
    M01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M01_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M01_AXIS_transactor", M01_AXIS_transactor_param_props);
  mp_M01_AXIS_transactor->TDATA(M01_AXIS_tdata);
  mp_M01_AXIS_transactor->TKEEP(M01_AXIS_tkeep);
  mp_M01_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tlast_converter");
  mp_M01_AXIS_tlast_converter->scalar_in(m_M01_AXIS_tlast_converter_signal);
  mp_M01_AXIS_tlast_converter->vector_out(M01_AXIS_tlast);
  mp_M01_AXIS_transactor->TLAST(m_M01_AXIS_tlast_converter_signal);
  mp_M01_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tvalid_converter");
  mp_M01_AXIS_tvalid_converter->scalar_in(m_M01_AXIS_tvalid_converter_signal);
  mp_M01_AXIS_tvalid_converter->vector_out(M01_AXIS_tvalid);
  mp_M01_AXIS_transactor->TVALID(m_M01_AXIS_tvalid_converter_signal);
  mp_M01_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M01_AXIS_tready_converter");
  mp_M01_AXIS_tready_converter->vector_in(M01_AXIS_tready);
  mp_M01_AXIS_tready_converter->scalar_out(m_M01_AXIS_tready_converter_signal);
  mp_M01_AXIS_transactor->TREADY(m_M01_AXIS_tready_converter_signal);
  mp_M01_AXIS_transactor->CLK(aclk0);
  mp_M01_AXIS_transactor->RST(aresetn0);
  // configure M02_AXIS_transactor
    xsc::common_cpp::properties M02_AXIS_transactor_param_props;
    M02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M02_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M02_AXIS_transactor", M02_AXIS_transactor_param_props);
  mp_M02_AXIS_transactor->TDATA(M02_AXIS_tdata);
  mp_M02_AXIS_transactor->TKEEP(M02_AXIS_tkeep);
  mp_M02_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tlast_converter");
  mp_M02_AXIS_tlast_converter->scalar_in(m_M02_AXIS_tlast_converter_signal);
  mp_M02_AXIS_tlast_converter->vector_out(M02_AXIS_tlast);
  mp_M02_AXIS_transactor->TLAST(m_M02_AXIS_tlast_converter_signal);
  mp_M02_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tvalid_converter");
  mp_M02_AXIS_tvalid_converter->scalar_in(m_M02_AXIS_tvalid_converter_signal);
  mp_M02_AXIS_tvalid_converter->vector_out(M02_AXIS_tvalid);
  mp_M02_AXIS_transactor->TVALID(m_M02_AXIS_tvalid_converter_signal);
  mp_M02_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M02_AXIS_tready_converter");
  mp_M02_AXIS_tready_converter->vector_in(M02_AXIS_tready);
  mp_M02_AXIS_tready_converter->scalar_out(m_M02_AXIS_tready_converter_signal);
  mp_M02_AXIS_transactor->TREADY(m_M02_AXIS_tready_converter_signal);
  mp_M02_AXIS_transactor->CLK(aclk0);
  mp_M02_AXIS_transactor->RST(aresetn0);
  // configure M03_AXIS_transactor
    xsc::common_cpp::properties M03_AXIS_transactor_param_props;
    M03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M03_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M03_AXIS_transactor", M03_AXIS_transactor_param_props);
  mp_M03_AXIS_transactor->TDATA(M03_AXIS_tdata);
  mp_M03_AXIS_transactor->TKEEP(M03_AXIS_tkeep);
  mp_M03_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tlast_converter");
  mp_M03_AXIS_tlast_converter->scalar_in(m_M03_AXIS_tlast_converter_signal);
  mp_M03_AXIS_tlast_converter->vector_out(M03_AXIS_tlast);
  mp_M03_AXIS_transactor->TLAST(m_M03_AXIS_tlast_converter_signal);
  mp_M03_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tvalid_converter");
  mp_M03_AXIS_tvalid_converter->scalar_in(m_M03_AXIS_tvalid_converter_signal);
  mp_M03_AXIS_tvalid_converter->vector_out(M03_AXIS_tvalid);
  mp_M03_AXIS_transactor->TVALID(m_M03_AXIS_tvalid_converter_signal);
  mp_M03_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M03_AXIS_tready_converter");
  mp_M03_AXIS_tready_converter->vector_in(M03_AXIS_tready);
  mp_M03_AXIS_tready_converter->scalar_out(m_M03_AXIS_tready_converter_signal);
  mp_M03_AXIS_transactor->TREADY(m_M03_AXIS_tready_converter_signal);
  mp_M03_AXIS_transactor->CLK(aclk0);
  mp_M03_AXIS_transactor->RST(aresetn0);
  // configure M04_AXIS_transactor
    xsc::common_cpp::properties M04_AXIS_transactor_param_props;
    M04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M04_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M04_AXIS_transactor", M04_AXIS_transactor_param_props);
  mp_M04_AXIS_transactor->TDATA(M04_AXIS_tdata);
  mp_M04_AXIS_transactor->TKEEP(M04_AXIS_tkeep);
  mp_M04_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tlast_converter");
  mp_M04_AXIS_tlast_converter->scalar_in(m_M04_AXIS_tlast_converter_signal);
  mp_M04_AXIS_tlast_converter->vector_out(M04_AXIS_tlast);
  mp_M04_AXIS_transactor->TLAST(m_M04_AXIS_tlast_converter_signal);
  mp_M04_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tvalid_converter");
  mp_M04_AXIS_tvalid_converter->scalar_in(m_M04_AXIS_tvalid_converter_signal);
  mp_M04_AXIS_tvalid_converter->vector_out(M04_AXIS_tvalid);
  mp_M04_AXIS_transactor->TVALID(m_M04_AXIS_tvalid_converter_signal);
  mp_M04_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M04_AXIS_tready_converter");
  mp_M04_AXIS_tready_converter->vector_in(M04_AXIS_tready);
  mp_M04_AXIS_tready_converter->scalar_out(m_M04_AXIS_tready_converter_signal);
  mp_M04_AXIS_transactor->TREADY(m_M04_AXIS_tready_converter_signal);
  mp_M04_AXIS_transactor->CLK(aclk0);
  mp_M04_AXIS_transactor->RST(aresetn0);
  // configure M05_AXIS_transactor
    xsc::common_cpp::properties M05_AXIS_transactor_param_props;
    M05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M05_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M05_AXIS_transactor", M05_AXIS_transactor_param_props);
  mp_M05_AXIS_transactor->TDATA(M05_AXIS_tdata);
  mp_M05_AXIS_transactor->TKEEP(M05_AXIS_tkeep);
  mp_M05_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tlast_converter");
  mp_M05_AXIS_tlast_converter->scalar_in(m_M05_AXIS_tlast_converter_signal);
  mp_M05_AXIS_tlast_converter->vector_out(M05_AXIS_tlast);
  mp_M05_AXIS_transactor->TLAST(m_M05_AXIS_tlast_converter_signal);
  mp_M05_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tvalid_converter");
  mp_M05_AXIS_tvalid_converter->scalar_in(m_M05_AXIS_tvalid_converter_signal);
  mp_M05_AXIS_tvalid_converter->vector_out(M05_AXIS_tvalid);
  mp_M05_AXIS_transactor->TVALID(m_M05_AXIS_tvalid_converter_signal);
  mp_M05_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M05_AXIS_tready_converter");
  mp_M05_AXIS_tready_converter->vector_in(M05_AXIS_tready);
  mp_M05_AXIS_tready_converter->scalar_out(m_M05_AXIS_tready_converter_signal);
  mp_M05_AXIS_transactor->TREADY(m_M05_AXIS_tready_converter_signal);
  mp_M05_AXIS_transactor->CLK(aclk0);
  mp_M05_AXIS_transactor->RST(aresetn0);
  // configure M06_AXIS_transactor
    xsc::common_cpp::properties M06_AXIS_transactor_param_props;
    M06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M06_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M06_AXIS_transactor", M06_AXIS_transactor_param_props);
  mp_M06_AXIS_transactor->TDATA(M06_AXIS_tdata);
  mp_M06_AXIS_transactor->TKEEP(M06_AXIS_tkeep);
  mp_M06_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tlast_converter");
  mp_M06_AXIS_tlast_converter->scalar_in(m_M06_AXIS_tlast_converter_signal);
  mp_M06_AXIS_tlast_converter->vector_out(M06_AXIS_tlast);
  mp_M06_AXIS_transactor->TLAST(m_M06_AXIS_tlast_converter_signal);
  mp_M06_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tvalid_converter");
  mp_M06_AXIS_tvalid_converter->scalar_in(m_M06_AXIS_tvalid_converter_signal);
  mp_M06_AXIS_tvalid_converter->vector_out(M06_AXIS_tvalid);
  mp_M06_AXIS_transactor->TVALID(m_M06_AXIS_tvalid_converter_signal);
  mp_M06_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M06_AXIS_tready_converter");
  mp_M06_AXIS_tready_converter->vector_in(M06_AXIS_tready);
  mp_M06_AXIS_tready_converter->scalar_out(m_M06_AXIS_tready_converter_signal);
  mp_M06_AXIS_transactor->TREADY(m_M06_AXIS_tready_converter_signal);
  mp_M06_AXIS_transactor->CLK(aclk0);
  mp_M06_AXIS_transactor->RST(aresetn0);
  // configure M07_AXIS_transactor
    xsc::common_cpp::properties M07_AXIS_transactor_param_props;
    M07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M07_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M07_AXIS_transactor", M07_AXIS_transactor_param_props);
  mp_M07_AXIS_transactor->TDATA(M07_AXIS_tdata);
  mp_M07_AXIS_transactor->TKEEP(M07_AXIS_tkeep);
  mp_M07_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tlast_converter");
  mp_M07_AXIS_tlast_converter->scalar_in(m_M07_AXIS_tlast_converter_signal);
  mp_M07_AXIS_tlast_converter->vector_out(M07_AXIS_tlast);
  mp_M07_AXIS_transactor->TLAST(m_M07_AXIS_tlast_converter_signal);
  mp_M07_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tvalid_converter");
  mp_M07_AXIS_tvalid_converter->scalar_in(m_M07_AXIS_tvalid_converter_signal);
  mp_M07_AXIS_tvalid_converter->vector_out(M07_AXIS_tvalid);
  mp_M07_AXIS_transactor->TVALID(m_M07_AXIS_tvalid_converter_signal);
  mp_M07_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M07_AXIS_tready_converter");
  mp_M07_AXIS_tready_converter->vector_in(M07_AXIS_tready);
  mp_M07_AXIS_tready_converter->scalar_out(m_M07_AXIS_tready_converter_signal);
  mp_M07_AXIS_transactor->TREADY(m_M07_AXIS_tready_converter_signal);
  mp_M07_AXIS_transactor->CLK(aclk0);
  mp_M07_AXIS_transactor->RST(aresetn0);
  // configure M08_AXIS_transactor
    xsc::common_cpp::properties M08_AXIS_transactor_param_props;
    M08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M08_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M08_AXIS_transactor", M08_AXIS_transactor_param_props);
  mp_M08_AXIS_transactor->TDATA(M08_AXIS_tdata);
  mp_M08_AXIS_transactor->TKEEP(M08_AXIS_tkeep);
  mp_M08_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tlast_converter");
  mp_M08_AXIS_tlast_converter->scalar_in(m_M08_AXIS_tlast_converter_signal);
  mp_M08_AXIS_tlast_converter->vector_out(M08_AXIS_tlast);
  mp_M08_AXIS_transactor->TLAST(m_M08_AXIS_tlast_converter_signal);
  mp_M08_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tvalid_converter");
  mp_M08_AXIS_tvalid_converter->scalar_in(m_M08_AXIS_tvalid_converter_signal);
  mp_M08_AXIS_tvalid_converter->vector_out(M08_AXIS_tvalid);
  mp_M08_AXIS_transactor->TVALID(m_M08_AXIS_tvalid_converter_signal);
  mp_M08_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M08_AXIS_tready_converter");
  mp_M08_AXIS_tready_converter->vector_in(M08_AXIS_tready);
  mp_M08_AXIS_tready_converter->scalar_out(m_M08_AXIS_tready_converter_signal);
  mp_M08_AXIS_transactor->TREADY(m_M08_AXIS_tready_converter_signal);
  mp_M08_AXIS_transactor->CLK(aclk0);
  mp_M08_AXIS_transactor->RST(aresetn0);
  // configure M09_AXIS_transactor
    xsc::common_cpp::properties M09_AXIS_transactor_param_props;
    M09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M09_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M09_AXIS_transactor", M09_AXIS_transactor_param_props);
  mp_M09_AXIS_transactor->TDATA(M09_AXIS_tdata);
  mp_M09_AXIS_transactor->TKEEP(M09_AXIS_tkeep);
  mp_M09_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tlast_converter");
  mp_M09_AXIS_tlast_converter->scalar_in(m_M09_AXIS_tlast_converter_signal);
  mp_M09_AXIS_tlast_converter->vector_out(M09_AXIS_tlast);
  mp_M09_AXIS_transactor->TLAST(m_M09_AXIS_tlast_converter_signal);
  mp_M09_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tvalid_converter");
  mp_M09_AXIS_tvalid_converter->scalar_in(m_M09_AXIS_tvalid_converter_signal);
  mp_M09_AXIS_tvalid_converter->vector_out(M09_AXIS_tvalid);
  mp_M09_AXIS_transactor->TVALID(m_M09_AXIS_tvalid_converter_signal);
  mp_M09_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M09_AXIS_tready_converter");
  mp_M09_AXIS_tready_converter->vector_in(M09_AXIS_tready);
  mp_M09_AXIS_tready_converter->scalar_out(m_M09_AXIS_tready_converter_signal);
  mp_M09_AXIS_transactor->TREADY(m_M09_AXIS_tready_converter_signal);
  mp_M09_AXIS_transactor->CLK(aclk0);
  mp_M09_AXIS_transactor->RST(aresetn0);
  // configure M10_AXIS_transactor
    xsc::common_cpp::properties M10_AXIS_transactor_param_props;
    M10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M10_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M10_AXIS_transactor", M10_AXIS_transactor_param_props);
  mp_M10_AXIS_transactor->TDATA(M10_AXIS_tdata);
  mp_M10_AXIS_transactor->TKEEP(M10_AXIS_tkeep);
  mp_M10_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tlast_converter");
  mp_M10_AXIS_tlast_converter->scalar_in(m_M10_AXIS_tlast_converter_signal);
  mp_M10_AXIS_tlast_converter->vector_out(M10_AXIS_tlast);
  mp_M10_AXIS_transactor->TLAST(m_M10_AXIS_tlast_converter_signal);
  mp_M10_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tvalid_converter");
  mp_M10_AXIS_tvalid_converter->scalar_in(m_M10_AXIS_tvalid_converter_signal);
  mp_M10_AXIS_tvalid_converter->vector_out(M10_AXIS_tvalid);
  mp_M10_AXIS_transactor->TVALID(m_M10_AXIS_tvalid_converter_signal);
  mp_M10_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M10_AXIS_tready_converter");
  mp_M10_AXIS_tready_converter->vector_in(M10_AXIS_tready);
  mp_M10_AXIS_tready_converter->scalar_out(m_M10_AXIS_tready_converter_signal);
  mp_M10_AXIS_transactor->TREADY(m_M10_AXIS_tready_converter_signal);
  mp_M10_AXIS_transactor->CLK(aclk0);
  mp_M10_AXIS_transactor->RST(aresetn0);
  // configure S00_AXIS_transactor
    xsc::common_cpp::properties S00_AXIS_transactor_param_props;
    S00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S00_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S00_AXIS_transactor", S00_AXIS_transactor_param_props);
  mp_S00_AXIS_transactor->TDATA(S00_AXIS_tdata);
  mp_S00_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tlast_converter");
  mp_S00_AXIS_tlast_converter->vector_in(S00_AXIS_tlast);
  mp_S00_AXIS_tlast_converter->scalar_out(m_S00_AXIS_tlast_converter_signal);
  mp_S00_AXIS_transactor->TLAST(m_S00_AXIS_tlast_converter_signal);
  mp_S00_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tvalid_converter");
  mp_S00_AXIS_tvalid_converter->vector_in(S00_AXIS_tvalid);
  mp_S00_AXIS_tvalid_converter->scalar_out(m_S00_AXIS_tvalid_converter_signal);
  mp_S00_AXIS_transactor->TVALID(m_S00_AXIS_tvalid_converter_signal);
  mp_S00_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXIS_tready_converter");
  mp_S00_AXIS_tready_converter->scalar_in(m_S00_AXIS_tready_converter_signal);
  mp_S00_AXIS_tready_converter->vector_out(S00_AXIS_tready);
  mp_S00_AXIS_transactor->TREADY(m_S00_AXIS_tready_converter_signal);
  mp_S00_AXIS_transactor->CLK(aclk0);
  mp_S00_AXIS_transactor->RST(aresetn0);
  // configure S01_AXIS_transactor
    xsc::common_cpp::properties S01_AXIS_transactor_param_props;
    S01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S01_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S01_AXIS_transactor", S01_AXIS_transactor_param_props);
  mp_S01_AXIS_transactor->TDATA(S01_AXIS_tdata);
  mp_S01_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tlast_converter");
  mp_S01_AXIS_tlast_converter->vector_in(S01_AXIS_tlast);
  mp_S01_AXIS_tlast_converter->scalar_out(m_S01_AXIS_tlast_converter_signal);
  mp_S01_AXIS_transactor->TLAST(m_S01_AXIS_tlast_converter_signal);
  mp_S01_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tvalid_converter");
  mp_S01_AXIS_tvalid_converter->vector_in(S01_AXIS_tvalid);
  mp_S01_AXIS_tvalid_converter->scalar_out(m_S01_AXIS_tvalid_converter_signal);
  mp_S01_AXIS_transactor->TVALID(m_S01_AXIS_tvalid_converter_signal);
  mp_S01_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S01_AXIS_tready_converter");
  mp_S01_AXIS_tready_converter->scalar_in(m_S01_AXIS_tready_converter_signal);
  mp_S01_AXIS_tready_converter->vector_out(S01_AXIS_tready);
  mp_S01_AXIS_transactor->TREADY(m_S01_AXIS_tready_converter_signal);
  mp_S01_AXIS_transactor->CLK(aclk0);
  mp_S01_AXIS_transactor->RST(aresetn0);
  // configure S02_AXIS_transactor
    xsc::common_cpp::properties S02_AXIS_transactor_param_props;
    S02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S02_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S02_AXIS_transactor", S02_AXIS_transactor_param_props);
  mp_S02_AXIS_transactor->TDATA(S02_AXIS_tdata);
  mp_S02_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tlast_converter");
  mp_S02_AXIS_tlast_converter->vector_in(S02_AXIS_tlast);
  mp_S02_AXIS_tlast_converter->scalar_out(m_S02_AXIS_tlast_converter_signal);
  mp_S02_AXIS_transactor->TLAST(m_S02_AXIS_tlast_converter_signal);
  mp_S02_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tvalid_converter");
  mp_S02_AXIS_tvalid_converter->vector_in(S02_AXIS_tvalid);
  mp_S02_AXIS_tvalid_converter->scalar_out(m_S02_AXIS_tvalid_converter_signal);
  mp_S02_AXIS_transactor->TVALID(m_S02_AXIS_tvalid_converter_signal);
  mp_S02_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S02_AXIS_tready_converter");
  mp_S02_AXIS_tready_converter->scalar_in(m_S02_AXIS_tready_converter_signal);
  mp_S02_AXIS_tready_converter->vector_out(S02_AXIS_tready);
  mp_S02_AXIS_transactor->TREADY(m_S02_AXIS_tready_converter_signal);
  mp_S02_AXIS_transactor->CLK(aclk0);
  mp_S02_AXIS_transactor->RST(aresetn0);
  // configure S03_AXIS_transactor
    xsc::common_cpp::properties S03_AXIS_transactor_param_props;
    S03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S03_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S03_AXIS_transactor", S03_AXIS_transactor_param_props);
  mp_S03_AXIS_transactor->TDATA(S03_AXIS_tdata);
  mp_S03_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tlast_converter");
  mp_S03_AXIS_tlast_converter->vector_in(S03_AXIS_tlast);
  mp_S03_AXIS_tlast_converter->scalar_out(m_S03_AXIS_tlast_converter_signal);
  mp_S03_AXIS_transactor->TLAST(m_S03_AXIS_tlast_converter_signal);
  mp_S03_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tvalid_converter");
  mp_S03_AXIS_tvalid_converter->vector_in(S03_AXIS_tvalid);
  mp_S03_AXIS_tvalid_converter->scalar_out(m_S03_AXIS_tvalid_converter_signal);
  mp_S03_AXIS_transactor->TVALID(m_S03_AXIS_tvalid_converter_signal);
  mp_S03_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S03_AXIS_tready_converter");
  mp_S03_AXIS_tready_converter->scalar_in(m_S03_AXIS_tready_converter_signal);
  mp_S03_AXIS_tready_converter->vector_out(S03_AXIS_tready);
  mp_S03_AXIS_transactor->TREADY(m_S03_AXIS_tready_converter_signal);
  mp_S03_AXIS_transactor->CLK(aclk0);
  mp_S03_AXIS_transactor->RST(aresetn0);
  // configure S04_AXIS_transactor
    xsc::common_cpp::properties S04_AXIS_transactor_param_props;
    S04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S04_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S04_AXIS_transactor", S04_AXIS_transactor_param_props);
  mp_S04_AXIS_transactor->TDATA(S04_AXIS_tdata);
  mp_S04_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tlast_converter");
  mp_S04_AXIS_tlast_converter->vector_in(S04_AXIS_tlast);
  mp_S04_AXIS_tlast_converter->scalar_out(m_S04_AXIS_tlast_converter_signal);
  mp_S04_AXIS_transactor->TLAST(m_S04_AXIS_tlast_converter_signal);
  mp_S04_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tvalid_converter");
  mp_S04_AXIS_tvalid_converter->vector_in(S04_AXIS_tvalid);
  mp_S04_AXIS_tvalid_converter->scalar_out(m_S04_AXIS_tvalid_converter_signal);
  mp_S04_AXIS_transactor->TVALID(m_S04_AXIS_tvalid_converter_signal);
  mp_S04_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S04_AXIS_tready_converter");
  mp_S04_AXIS_tready_converter->scalar_in(m_S04_AXIS_tready_converter_signal);
  mp_S04_AXIS_tready_converter->vector_out(S04_AXIS_tready);
  mp_S04_AXIS_transactor->TREADY(m_S04_AXIS_tready_converter_signal);
  mp_S04_AXIS_transactor->CLK(aclk0);
  mp_S04_AXIS_transactor->RST(aresetn0);
  // configure S05_AXIS_transactor
    xsc::common_cpp::properties S05_AXIS_transactor_param_props;
    S05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S05_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S05_AXIS_transactor", S05_AXIS_transactor_param_props);
  mp_S05_AXIS_transactor->TDATA(S05_AXIS_tdata);
  mp_S05_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tlast_converter");
  mp_S05_AXIS_tlast_converter->vector_in(S05_AXIS_tlast);
  mp_S05_AXIS_tlast_converter->scalar_out(m_S05_AXIS_tlast_converter_signal);
  mp_S05_AXIS_transactor->TLAST(m_S05_AXIS_tlast_converter_signal);
  mp_S05_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tvalid_converter");
  mp_S05_AXIS_tvalid_converter->vector_in(S05_AXIS_tvalid);
  mp_S05_AXIS_tvalid_converter->scalar_out(m_S05_AXIS_tvalid_converter_signal);
  mp_S05_AXIS_transactor->TVALID(m_S05_AXIS_tvalid_converter_signal);
  mp_S05_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S05_AXIS_tready_converter");
  mp_S05_AXIS_tready_converter->scalar_in(m_S05_AXIS_tready_converter_signal);
  mp_S05_AXIS_tready_converter->vector_out(S05_AXIS_tready);
  mp_S05_AXIS_transactor->TREADY(m_S05_AXIS_tready_converter_signal);
  mp_S05_AXIS_transactor->CLK(aclk0);
  mp_S05_AXIS_transactor->RST(aresetn0);
  // configure S06_AXIS_transactor
    xsc::common_cpp::properties S06_AXIS_transactor_param_props;
    S06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S06_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S06_AXIS_transactor", S06_AXIS_transactor_param_props);
  mp_S06_AXIS_transactor->TDATA(S06_AXIS_tdata);
  mp_S06_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tlast_converter");
  mp_S06_AXIS_tlast_converter->vector_in(S06_AXIS_tlast);
  mp_S06_AXIS_tlast_converter->scalar_out(m_S06_AXIS_tlast_converter_signal);
  mp_S06_AXIS_transactor->TLAST(m_S06_AXIS_tlast_converter_signal);
  mp_S06_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tvalid_converter");
  mp_S06_AXIS_tvalid_converter->vector_in(S06_AXIS_tvalid);
  mp_S06_AXIS_tvalid_converter->scalar_out(m_S06_AXIS_tvalid_converter_signal);
  mp_S06_AXIS_transactor->TVALID(m_S06_AXIS_tvalid_converter_signal);
  mp_S06_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S06_AXIS_tready_converter");
  mp_S06_AXIS_tready_converter->scalar_in(m_S06_AXIS_tready_converter_signal);
  mp_S06_AXIS_tready_converter->vector_out(S06_AXIS_tready);
  mp_S06_AXIS_transactor->TREADY(m_S06_AXIS_tready_converter_signal);
  mp_S06_AXIS_transactor->CLK(aclk0);
  mp_S06_AXIS_transactor->RST(aresetn0);
  // configure S07_AXIS_transactor
    xsc::common_cpp::properties S07_AXIS_transactor_param_props;
    S07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S07_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S07_AXIS_transactor", S07_AXIS_transactor_param_props);
  mp_S07_AXIS_transactor->TDATA(S07_AXIS_tdata);
  mp_S07_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tlast_converter");
  mp_S07_AXIS_tlast_converter->vector_in(S07_AXIS_tlast);
  mp_S07_AXIS_tlast_converter->scalar_out(m_S07_AXIS_tlast_converter_signal);
  mp_S07_AXIS_transactor->TLAST(m_S07_AXIS_tlast_converter_signal);
  mp_S07_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tvalid_converter");
  mp_S07_AXIS_tvalid_converter->vector_in(S07_AXIS_tvalid);
  mp_S07_AXIS_tvalid_converter->scalar_out(m_S07_AXIS_tvalid_converter_signal);
  mp_S07_AXIS_transactor->TVALID(m_S07_AXIS_tvalid_converter_signal);
  mp_S07_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S07_AXIS_tready_converter");
  mp_S07_AXIS_tready_converter->scalar_in(m_S07_AXIS_tready_converter_signal);
  mp_S07_AXIS_tready_converter->vector_out(S07_AXIS_tready);
  mp_S07_AXIS_transactor->TREADY(m_S07_AXIS_tready_converter_signal);
  mp_S07_AXIS_transactor->CLK(aclk0);
  mp_S07_AXIS_transactor->RST(aresetn0);
  // configure S08_AXIS_transactor
    xsc::common_cpp::properties S08_AXIS_transactor_param_props;
    S08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S08_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S08_AXIS_transactor", S08_AXIS_transactor_param_props);
  mp_S08_AXIS_transactor->TDATA(S08_AXIS_tdata);
  mp_S08_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tlast_converter");
  mp_S08_AXIS_tlast_converter->vector_in(S08_AXIS_tlast);
  mp_S08_AXIS_tlast_converter->scalar_out(m_S08_AXIS_tlast_converter_signal);
  mp_S08_AXIS_transactor->TLAST(m_S08_AXIS_tlast_converter_signal);
  mp_S08_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tvalid_converter");
  mp_S08_AXIS_tvalid_converter->vector_in(S08_AXIS_tvalid);
  mp_S08_AXIS_tvalid_converter->scalar_out(m_S08_AXIS_tvalid_converter_signal);
  mp_S08_AXIS_transactor->TVALID(m_S08_AXIS_tvalid_converter_signal);
  mp_S08_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S08_AXIS_tready_converter");
  mp_S08_AXIS_tready_converter->scalar_in(m_S08_AXIS_tready_converter_signal);
  mp_S08_AXIS_tready_converter->vector_out(S08_AXIS_tready);
  mp_S08_AXIS_transactor->TREADY(m_S08_AXIS_tready_converter_signal);
  mp_S08_AXIS_transactor->CLK(aclk0);
  mp_S08_AXIS_transactor->RST(aresetn0);
  // configure S09_AXIS_transactor
    xsc::common_cpp::properties S09_AXIS_transactor_param_props;
    S09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S09_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S09_AXIS_transactor", S09_AXIS_transactor_param_props);
  mp_S09_AXIS_transactor->TDATA(S09_AXIS_tdata);
  mp_S09_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tlast_converter");
  mp_S09_AXIS_tlast_converter->vector_in(S09_AXIS_tlast);
  mp_S09_AXIS_tlast_converter->scalar_out(m_S09_AXIS_tlast_converter_signal);
  mp_S09_AXIS_transactor->TLAST(m_S09_AXIS_tlast_converter_signal);
  mp_S09_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tvalid_converter");
  mp_S09_AXIS_tvalid_converter->vector_in(S09_AXIS_tvalid);
  mp_S09_AXIS_tvalid_converter->scalar_out(m_S09_AXIS_tvalid_converter_signal);
  mp_S09_AXIS_transactor->TVALID(m_S09_AXIS_tvalid_converter_signal);
  mp_S09_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S09_AXIS_tready_converter");
  mp_S09_AXIS_tready_converter->scalar_in(m_S09_AXIS_tready_converter_signal);
  mp_S09_AXIS_tready_converter->vector_out(S09_AXIS_tready);
  mp_S09_AXIS_transactor->TREADY(m_S09_AXIS_tready_converter_signal);
  mp_S09_AXIS_transactor->CLK(aclk0);
  mp_S09_AXIS_transactor->RST(aresetn0);
  // configure S10_AXIS_transactor
    xsc::common_cpp::properties S10_AXIS_transactor_param_props;
    S10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S10_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S10_AXIS_transactor", S10_AXIS_transactor_param_props);
  mp_S10_AXIS_transactor->TDATA(S10_AXIS_tdata);
  mp_S10_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tlast_converter");
  mp_S10_AXIS_tlast_converter->vector_in(S10_AXIS_tlast);
  mp_S10_AXIS_tlast_converter->scalar_out(m_S10_AXIS_tlast_converter_signal);
  mp_S10_AXIS_transactor->TLAST(m_S10_AXIS_tlast_converter_signal);
  mp_S10_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tvalid_converter");
  mp_S10_AXIS_tvalid_converter->vector_in(S10_AXIS_tvalid);
  mp_S10_AXIS_tvalid_converter->scalar_out(m_S10_AXIS_tvalid_converter_signal);
  mp_S10_AXIS_transactor->TVALID(m_S10_AXIS_tvalid_converter_signal);
  mp_S10_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S10_AXIS_tready_converter");
  mp_S10_AXIS_tready_converter->scalar_in(m_S10_AXIS_tready_converter_signal);
  mp_S10_AXIS_tready_converter->vector_out(S10_AXIS_tready);
  mp_S10_AXIS_transactor->TREADY(m_S10_AXIS_tready_converter_signal);
  mp_S10_AXIS_transactor->CLK(aclk0);
  mp_S10_AXIS_transactor->RST(aresetn0);

  // initialize transactors stubs
  S00_AXI_transactor_target_wr_socket_stub = nullptr;
  S00_AXI_transactor_target_rd_socket_stub = nullptr;
  M00_AXIS_transactor_initiator_socket_stub = nullptr;
  M01_AXIS_transactor_initiator_socket_stub = nullptr;
  M02_AXIS_transactor_initiator_socket_stub = nullptr;
  M03_AXIS_transactor_initiator_socket_stub = nullptr;
  M04_AXIS_transactor_initiator_socket_stub = nullptr;
  M05_AXIS_transactor_initiator_socket_stub = nullptr;
  M06_AXIS_transactor_initiator_socket_stub = nullptr;
  M07_AXIS_transactor_initiator_socket_stub = nullptr;
  M08_AXIS_transactor_initiator_socket_stub = nullptr;
  M09_AXIS_transactor_initiator_socket_stub = nullptr;
  M10_AXIS_transactor_initiator_socket_stub = nullptr;
  S00_AXIS_transactor_target_socket_stub = nullptr;
  S01_AXIS_transactor_target_socket_stub = nullptr;
  S02_AXIS_transactor_target_socket_stub = nullptr;
  S03_AXIS_transactor_target_socket_stub = nullptr;
  S04_AXIS_transactor_target_socket_stub = nullptr;
  S05_AXIS_transactor_target_socket_stub = nullptr;
  S06_AXIS_transactor_target_socket_stub = nullptr;
  S07_AXIS_transactor_target_socket_stub = nullptr;
  S08_AXIS_transactor_target_socket_stub = nullptr;
  S09_AXIS_transactor_target_socket_stub = nullptr;
  S10_AXIS_transactor_target_socket_stub = nullptr;

}

void integration_platform_ai_engine_0_0::before_end_of_elaboration()
{
  // configure 'S00_AXI' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXI_TLM_MODE") != 1)
  {
    mp_impl->S00_AXI_tlm_aximm_read_socket->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_impl->S00_AXI_tlm_aximm_write_socket->bind(*(mp_S00_AXI_transactor->wr_socket));
  
  }
  else
  {
    S00_AXI_transactor_target_wr_socket_stub = new xtlm::xtlm_aximm_target_stub("wr_socket",0);
    S00_AXI_transactor_target_wr_socket_stub->bind(*(mp_S00_AXI_transactor->wr_socket));
    S00_AXI_transactor_target_rd_socket_stub = new xtlm::xtlm_aximm_target_stub("rd_socket",0);
    S00_AXI_transactor_target_rd_socket_stub->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_S00_AXI_transactor->disable_transactor();
  }

  // configure 'M00_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M00_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M00_AXIS_tlm_axis_socket->bind(*(mp_M00_AXIS_transactor->socket));
  
  }
  else
  {
    M00_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M00_AXIS_transactor_initiator_socket_stub->bind(*(mp_M00_AXIS_transactor->socket));
    mp_M00_AXIS_transactor->disable_transactor();
  }

  // configure 'M01_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M01_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M01_AXIS_tlm_axis_socket->bind(*(mp_M01_AXIS_transactor->socket));
  
  }
  else
  {
    M01_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M01_AXIS_transactor_initiator_socket_stub->bind(*(mp_M01_AXIS_transactor->socket));
    mp_M01_AXIS_transactor->disable_transactor();
  }

  // configure 'M02_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M02_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M02_AXIS_tlm_axis_socket->bind(*(mp_M02_AXIS_transactor->socket));
  
  }
  else
  {
    M02_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M02_AXIS_transactor_initiator_socket_stub->bind(*(mp_M02_AXIS_transactor->socket));
    mp_M02_AXIS_transactor->disable_transactor();
  }

  // configure 'M03_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M03_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M03_AXIS_tlm_axis_socket->bind(*(mp_M03_AXIS_transactor->socket));
  
  }
  else
  {
    M03_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M03_AXIS_transactor_initiator_socket_stub->bind(*(mp_M03_AXIS_transactor->socket));
    mp_M03_AXIS_transactor->disable_transactor();
  }

  // configure 'M04_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M04_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M04_AXIS_tlm_axis_socket->bind(*(mp_M04_AXIS_transactor->socket));
  
  }
  else
  {
    M04_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M04_AXIS_transactor_initiator_socket_stub->bind(*(mp_M04_AXIS_transactor->socket));
    mp_M04_AXIS_transactor->disable_transactor();
  }

  // configure 'M05_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M05_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M05_AXIS_tlm_axis_socket->bind(*(mp_M05_AXIS_transactor->socket));
  
  }
  else
  {
    M05_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M05_AXIS_transactor_initiator_socket_stub->bind(*(mp_M05_AXIS_transactor->socket));
    mp_M05_AXIS_transactor->disable_transactor();
  }

  // configure 'M06_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M06_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M06_AXIS_tlm_axis_socket->bind(*(mp_M06_AXIS_transactor->socket));
  
  }
  else
  {
    M06_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M06_AXIS_transactor_initiator_socket_stub->bind(*(mp_M06_AXIS_transactor->socket));
    mp_M06_AXIS_transactor->disable_transactor();
  }

  // configure 'M07_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M07_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M07_AXIS_tlm_axis_socket->bind(*(mp_M07_AXIS_transactor->socket));
  
  }
  else
  {
    M07_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M07_AXIS_transactor_initiator_socket_stub->bind(*(mp_M07_AXIS_transactor->socket));
    mp_M07_AXIS_transactor->disable_transactor();
  }

  // configure 'M08_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M08_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M08_AXIS_tlm_axis_socket->bind(*(mp_M08_AXIS_transactor->socket));
  
  }
  else
  {
    M08_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M08_AXIS_transactor_initiator_socket_stub->bind(*(mp_M08_AXIS_transactor->socket));
    mp_M08_AXIS_transactor->disable_transactor();
  }

  // configure 'M09_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M09_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M09_AXIS_tlm_axis_socket->bind(*(mp_M09_AXIS_transactor->socket));
  
  }
  else
  {
    M09_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M09_AXIS_transactor_initiator_socket_stub->bind(*(mp_M09_AXIS_transactor->socket));
    mp_M09_AXIS_transactor->disable_transactor();
  }

  // configure 'M10_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M10_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M10_AXIS_tlm_axis_socket->bind(*(mp_M10_AXIS_transactor->socket));
  
  }
  else
  {
    M10_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M10_AXIS_transactor_initiator_socket_stub->bind(*(mp_M10_AXIS_transactor->socket));
    mp_M10_AXIS_transactor->disable_transactor();
  }

  // configure 'S00_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S00_AXIS_tlm_axis_socket->bind(*(mp_S00_AXIS_transactor->socket));
  
  }
  else
  {
    S00_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S00_AXIS_transactor_target_socket_stub->bind(*(mp_S00_AXIS_transactor->socket));
    mp_S00_AXIS_transactor->disable_transactor();
  }

  // configure 'S01_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S01_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S01_AXIS_tlm_axis_socket->bind(*(mp_S01_AXIS_transactor->socket));
  
  }
  else
  {
    S01_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S01_AXIS_transactor_target_socket_stub->bind(*(mp_S01_AXIS_transactor->socket));
    mp_S01_AXIS_transactor->disable_transactor();
  }

  // configure 'S02_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S02_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S02_AXIS_tlm_axis_socket->bind(*(mp_S02_AXIS_transactor->socket));
  
  }
  else
  {
    S02_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S02_AXIS_transactor_target_socket_stub->bind(*(mp_S02_AXIS_transactor->socket));
    mp_S02_AXIS_transactor->disable_transactor();
  }

  // configure 'S03_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S03_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S03_AXIS_tlm_axis_socket->bind(*(mp_S03_AXIS_transactor->socket));
  
  }
  else
  {
    S03_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S03_AXIS_transactor_target_socket_stub->bind(*(mp_S03_AXIS_transactor->socket));
    mp_S03_AXIS_transactor->disable_transactor();
  }

  // configure 'S04_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S04_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S04_AXIS_tlm_axis_socket->bind(*(mp_S04_AXIS_transactor->socket));
  
  }
  else
  {
    S04_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S04_AXIS_transactor_target_socket_stub->bind(*(mp_S04_AXIS_transactor->socket));
    mp_S04_AXIS_transactor->disable_transactor();
  }

  // configure 'S05_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S05_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S05_AXIS_tlm_axis_socket->bind(*(mp_S05_AXIS_transactor->socket));
  
  }
  else
  {
    S05_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S05_AXIS_transactor_target_socket_stub->bind(*(mp_S05_AXIS_transactor->socket));
    mp_S05_AXIS_transactor->disable_transactor();
  }

  // configure 'S06_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S06_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S06_AXIS_tlm_axis_socket->bind(*(mp_S06_AXIS_transactor->socket));
  
  }
  else
  {
    S06_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S06_AXIS_transactor_target_socket_stub->bind(*(mp_S06_AXIS_transactor->socket));
    mp_S06_AXIS_transactor->disable_transactor();
  }

  // configure 'S07_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S07_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S07_AXIS_tlm_axis_socket->bind(*(mp_S07_AXIS_transactor->socket));
  
  }
  else
  {
    S07_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S07_AXIS_transactor_target_socket_stub->bind(*(mp_S07_AXIS_transactor->socket));
    mp_S07_AXIS_transactor->disable_transactor();
  }

  // configure 'S08_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S08_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S08_AXIS_tlm_axis_socket->bind(*(mp_S08_AXIS_transactor->socket));
  
  }
  else
  {
    S08_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S08_AXIS_transactor_target_socket_stub->bind(*(mp_S08_AXIS_transactor->socket));
    mp_S08_AXIS_transactor->disable_transactor();
  }

  // configure 'S09_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S09_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S09_AXIS_tlm_axis_socket->bind(*(mp_S09_AXIS_transactor->socket));
  
  }
  else
  {
    S09_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S09_AXIS_transactor_target_socket_stub->bind(*(mp_S09_AXIS_transactor->socket));
    mp_S09_AXIS_transactor->disable_transactor();
  }

  // configure 'S10_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S10_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S10_AXIS_tlm_axis_socket->bind(*(mp_S10_AXIS_transactor->socket));
  
  }
  else
  {
    S10_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S10_AXIS_transactor_target_socket_stub->bind(*(mp_S10_AXIS_transactor->socket));
    mp_S10_AXIS_transactor->disable_transactor();
  }

}

#endif // VCSSYSTEMC




#ifdef MTI_SYSTEMC
integration_platform_ai_engine_0_0::integration_platform_ai_engine_0_0(const sc_core::sc_module_name& nm) : integration_platform_ai_engine_0_0_sc(nm),  S00_AXI_awid("S00_AXI_awid"), S00_AXI_awaddr("S00_AXI_awaddr"), S00_AXI_awlen("S00_AXI_awlen"), S00_AXI_awsize("S00_AXI_awsize"), S00_AXI_awburst("S00_AXI_awburst"), S00_AXI_awlock("S00_AXI_awlock"), S00_AXI_awcache("S00_AXI_awcache"), S00_AXI_awprot("S00_AXI_awprot"), S00_AXI_awregion("S00_AXI_awregion"), S00_AXI_awqos("S00_AXI_awqos"), S00_AXI_awvalid("S00_AXI_awvalid"), S00_AXI_awready("S00_AXI_awready"), S00_AXI_wdata("S00_AXI_wdata"), S00_AXI_wstrb("S00_AXI_wstrb"), S00_AXI_wlast("S00_AXI_wlast"), S00_AXI_wuser("S00_AXI_wuser"), S00_AXI_wvalid("S00_AXI_wvalid"), S00_AXI_wready("S00_AXI_wready"), S00_AXI_bid("S00_AXI_bid"), S00_AXI_bresp("S00_AXI_bresp"), S00_AXI_bvalid("S00_AXI_bvalid"), S00_AXI_bready("S00_AXI_bready"), S00_AXI_arid("S00_AXI_arid"), S00_AXI_araddr("S00_AXI_araddr"), S00_AXI_arlen("S00_AXI_arlen"), S00_AXI_arsize("S00_AXI_arsize"), S00_AXI_arburst("S00_AXI_arburst"), S00_AXI_arlock("S00_AXI_arlock"), S00_AXI_arcache("S00_AXI_arcache"), S00_AXI_arprot("S00_AXI_arprot"), S00_AXI_arregion("S00_AXI_arregion"), S00_AXI_arqos("S00_AXI_arqos"), S00_AXI_arvalid("S00_AXI_arvalid"), S00_AXI_arready("S00_AXI_arready"), S00_AXI_rid("S00_AXI_rid"), S00_AXI_rdata("S00_AXI_rdata"), S00_AXI_rresp("S00_AXI_rresp"), S00_AXI_rlast("S00_AXI_rlast"), S00_AXI_ruser("S00_AXI_ruser"), S00_AXI_rvalid("S00_AXI_rvalid"), S00_AXI_rready("S00_AXI_rready"), s00_axi_aclk("s00_axi_aclk"), M00_AXIS_tdata("M00_AXIS_tdata"), M00_AXIS_tkeep("M00_AXIS_tkeep"), M00_AXIS_tlast("M00_AXIS_tlast"), M00_AXIS_tvalid("M00_AXIS_tvalid"), M00_AXIS_tready("M00_AXIS_tready"), M01_AXIS_tdata("M01_AXIS_tdata"), M01_AXIS_tkeep("M01_AXIS_tkeep"), M01_AXIS_tlast("M01_AXIS_tlast"), M01_AXIS_tvalid("M01_AXIS_tvalid"), M01_AXIS_tready("M01_AXIS_tready"), M02_AXIS_tdata("M02_AXIS_tdata"), M02_AXIS_tkeep("M02_AXIS_tkeep"), M02_AXIS_tlast("M02_AXIS_tlast"), M02_AXIS_tvalid("M02_AXIS_tvalid"), M02_AXIS_tready("M02_AXIS_tready"), M03_AXIS_tdata("M03_AXIS_tdata"), M03_AXIS_tkeep("M03_AXIS_tkeep"), M03_AXIS_tlast("M03_AXIS_tlast"), M03_AXIS_tvalid("M03_AXIS_tvalid"), M03_AXIS_tready("M03_AXIS_tready"), M04_AXIS_tdata("M04_AXIS_tdata"), M04_AXIS_tkeep("M04_AXIS_tkeep"), M04_AXIS_tlast("M04_AXIS_tlast"), M04_AXIS_tvalid("M04_AXIS_tvalid"), M04_AXIS_tready("M04_AXIS_tready"), M05_AXIS_tdata("M05_AXIS_tdata"), M05_AXIS_tkeep("M05_AXIS_tkeep"), M05_AXIS_tlast("M05_AXIS_tlast"), M05_AXIS_tvalid("M05_AXIS_tvalid"), M05_AXIS_tready("M05_AXIS_tready"), M06_AXIS_tdata("M06_AXIS_tdata"), M06_AXIS_tkeep("M06_AXIS_tkeep"), M06_AXIS_tlast("M06_AXIS_tlast"), M06_AXIS_tvalid("M06_AXIS_tvalid"), M06_AXIS_tready("M06_AXIS_tready"), M07_AXIS_tdata("M07_AXIS_tdata"), M07_AXIS_tkeep("M07_AXIS_tkeep"), M07_AXIS_tlast("M07_AXIS_tlast"), M07_AXIS_tvalid("M07_AXIS_tvalid"), M07_AXIS_tready("M07_AXIS_tready"), M08_AXIS_tdata("M08_AXIS_tdata"), M08_AXIS_tkeep("M08_AXIS_tkeep"), M08_AXIS_tlast("M08_AXIS_tlast"), M08_AXIS_tvalid("M08_AXIS_tvalid"), M08_AXIS_tready("M08_AXIS_tready"), M09_AXIS_tdata("M09_AXIS_tdata"), M09_AXIS_tkeep("M09_AXIS_tkeep"), M09_AXIS_tlast("M09_AXIS_tlast"), M09_AXIS_tvalid("M09_AXIS_tvalid"), M09_AXIS_tready("M09_AXIS_tready"), M10_AXIS_tdata("M10_AXIS_tdata"), M10_AXIS_tkeep("M10_AXIS_tkeep"), M10_AXIS_tlast("M10_AXIS_tlast"), M10_AXIS_tvalid("M10_AXIS_tvalid"), M10_AXIS_tready("M10_AXIS_tready"), S00_AXIS_tdata("S00_AXIS_tdata"), S00_AXIS_tlast("S00_AXIS_tlast"), S00_AXIS_tvalid("S00_AXIS_tvalid"), S00_AXIS_tready("S00_AXIS_tready"), S01_AXIS_tdata("S01_AXIS_tdata"), S01_AXIS_tlast("S01_AXIS_tlast"), S01_AXIS_tvalid("S01_AXIS_tvalid"), S01_AXIS_tready("S01_AXIS_tready"), S02_AXIS_tdata("S02_AXIS_tdata"), S02_AXIS_tlast("S02_AXIS_tlast"), S02_AXIS_tvalid("S02_AXIS_tvalid"), S02_AXIS_tready("S02_AXIS_tready"), S03_AXIS_tdata("S03_AXIS_tdata"), S03_AXIS_tlast("S03_AXIS_tlast"), S03_AXIS_tvalid("S03_AXIS_tvalid"), S03_AXIS_tready("S03_AXIS_tready"), S04_AXIS_tdata("S04_AXIS_tdata"), S04_AXIS_tlast("S04_AXIS_tlast"), S04_AXIS_tvalid("S04_AXIS_tvalid"), S04_AXIS_tready("S04_AXIS_tready"), S05_AXIS_tdata("S05_AXIS_tdata"), S05_AXIS_tlast("S05_AXIS_tlast"), S05_AXIS_tvalid("S05_AXIS_tvalid"), S05_AXIS_tready("S05_AXIS_tready"), S06_AXIS_tdata("S06_AXIS_tdata"), S06_AXIS_tlast("S06_AXIS_tlast"), S06_AXIS_tvalid("S06_AXIS_tvalid"), S06_AXIS_tready("S06_AXIS_tready"), S07_AXIS_tdata("S07_AXIS_tdata"), S07_AXIS_tlast("S07_AXIS_tlast"), S07_AXIS_tvalid("S07_AXIS_tvalid"), S07_AXIS_tready("S07_AXIS_tready"), S08_AXIS_tdata("S08_AXIS_tdata"), S08_AXIS_tlast("S08_AXIS_tlast"), S08_AXIS_tvalid("S08_AXIS_tvalid"), S08_AXIS_tready("S08_AXIS_tready"), S09_AXIS_tdata("S09_AXIS_tdata"), S09_AXIS_tlast("S09_AXIS_tlast"), S09_AXIS_tvalid("S09_AXIS_tvalid"), S09_AXIS_tready("S09_AXIS_tready"), S10_AXIS_tdata("S10_AXIS_tdata"), S10_AXIS_tlast("S10_AXIS_tlast"), S10_AXIS_tvalid("S10_AXIS_tvalid"), S10_AXIS_tready("S10_AXIS_tready"), aclk0("aclk0"), aresetn0("aresetn0")
{
  // initialize pins
  mp_impl->s00_axi_aclk(s00_axi_aclk);
  mp_impl->aclk0(aclk0);
  mp_impl->aresetn0(aresetn0);

  // initialize transactors
  mp_S00_AXI_transactor = NULL;
  mp_S00_AXI_awvalid_converter = NULL;
  mp_S00_AXI_awready_converter = NULL;
  mp_S00_AXI_wlast_converter = NULL;
  mp_S00_AXI_wvalid_converter = NULL;
  mp_S00_AXI_wready_converter = NULL;
  mp_S00_AXI_bvalid_converter = NULL;
  mp_S00_AXI_bready_converter = NULL;
  mp_S00_AXI_arvalid_converter = NULL;
  mp_S00_AXI_arready_converter = NULL;
  mp_S00_AXI_rlast_converter = NULL;
  mp_S00_AXI_rvalid_converter = NULL;
  mp_S00_AXI_rready_converter = NULL;
  mp_M00_AXIS_transactor = NULL;
  mp_M00_AXIS_tlast_converter = NULL;
  mp_M00_AXIS_tvalid_converter = NULL;
  mp_M00_AXIS_tready_converter = NULL;
  mp_M01_AXIS_transactor = NULL;
  mp_M01_AXIS_tlast_converter = NULL;
  mp_M01_AXIS_tvalid_converter = NULL;
  mp_M01_AXIS_tready_converter = NULL;
  mp_M02_AXIS_transactor = NULL;
  mp_M02_AXIS_tlast_converter = NULL;
  mp_M02_AXIS_tvalid_converter = NULL;
  mp_M02_AXIS_tready_converter = NULL;
  mp_M03_AXIS_transactor = NULL;
  mp_M03_AXIS_tlast_converter = NULL;
  mp_M03_AXIS_tvalid_converter = NULL;
  mp_M03_AXIS_tready_converter = NULL;
  mp_M04_AXIS_transactor = NULL;
  mp_M04_AXIS_tlast_converter = NULL;
  mp_M04_AXIS_tvalid_converter = NULL;
  mp_M04_AXIS_tready_converter = NULL;
  mp_M05_AXIS_transactor = NULL;
  mp_M05_AXIS_tlast_converter = NULL;
  mp_M05_AXIS_tvalid_converter = NULL;
  mp_M05_AXIS_tready_converter = NULL;
  mp_M06_AXIS_transactor = NULL;
  mp_M06_AXIS_tlast_converter = NULL;
  mp_M06_AXIS_tvalid_converter = NULL;
  mp_M06_AXIS_tready_converter = NULL;
  mp_M07_AXIS_transactor = NULL;
  mp_M07_AXIS_tlast_converter = NULL;
  mp_M07_AXIS_tvalid_converter = NULL;
  mp_M07_AXIS_tready_converter = NULL;
  mp_M08_AXIS_transactor = NULL;
  mp_M08_AXIS_tlast_converter = NULL;
  mp_M08_AXIS_tvalid_converter = NULL;
  mp_M08_AXIS_tready_converter = NULL;
  mp_M09_AXIS_transactor = NULL;
  mp_M09_AXIS_tlast_converter = NULL;
  mp_M09_AXIS_tvalid_converter = NULL;
  mp_M09_AXIS_tready_converter = NULL;
  mp_M10_AXIS_transactor = NULL;
  mp_M10_AXIS_tlast_converter = NULL;
  mp_M10_AXIS_tvalid_converter = NULL;
  mp_M10_AXIS_tready_converter = NULL;
  mp_S00_AXIS_transactor = NULL;
  mp_S00_AXIS_tlast_converter = NULL;
  mp_S00_AXIS_tvalid_converter = NULL;
  mp_S00_AXIS_tready_converter = NULL;
  mp_S01_AXIS_transactor = NULL;
  mp_S01_AXIS_tlast_converter = NULL;
  mp_S01_AXIS_tvalid_converter = NULL;
  mp_S01_AXIS_tready_converter = NULL;
  mp_S02_AXIS_transactor = NULL;
  mp_S02_AXIS_tlast_converter = NULL;
  mp_S02_AXIS_tvalid_converter = NULL;
  mp_S02_AXIS_tready_converter = NULL;
  mp_S03_AXIS_transactor = NULL;
  mp_S03_AXIS_tlast_converter = NULL;
  mp_S03_AXIS_tvalid_converter = NULL;
  mp_S03_AXIS_tready_converter = NULL;
  mp_S04_AXIS_transactor = NULL;
  mp_S04_AXIS_tlast_converter = NULL;
  mp_S04_AXIS_tvalid_converter = NULL;
  mp_S04_AXIS_tready_converter = NULL;
  mp_S05_AXIS_transactor = NULL;
  mp_S05_AXIS_tlast_converter = NULL;
  mp_S05_AXIS_tvalid_converter = NULL;
  mp_S05_AXIS_tready_converter = NULL;
  mp_S06_AXIS_transactor = NULL;
  mp_S06_AXIS_tlast_converter = NULL;
  mp_S06_AXIS_tvalid_converter = NULL;
  mp_S06_AXIS_tready_converter = NULL;
  mp_S07_AXIS_transactor = NULL;
  mp_S07_AXIS_tlast_converter = NULL;
  mp_S07_AXIS_tvalid_converter = NULL;
  mp_S07_AXIS_tready_converter = NULL;
  mp_S08_AXIS_transactor = NULL;
  mp_S08_AXIS_tlast_converter = NULL;
  mp_S08_AXIS_tvalid_converter = NULL;
  mp_S08_AXIS_tready_converter = NULL;
  mp_S09_AXIS_transactor = NULL;
  mp_S09_AXIS_tlast_converter = NULL;
  mp_S09_AXIS_tvalid_converter = NULL;
  mp_S09_AXIS_tready_converter = NULL;
  mp_S10_AXIS_transactor = NULL;
  mp_S10_AXIS_tlast_converter = NULL;
  mp_S10_AXIS_tvalid_converter = NULL;
  mp_S10_AXIS_tready_converter = NULL;

  // Instantiate Socket Stubs

  // configure S00_AXI_transactor
    xsc::common_cpp::properties S00_AXI_transactor_param_props;
    S00_AXI_transactor_param_props.addLong("DATA_WIDTH", "128");
    S00_AXI_transactor_param_props.addLong("FREQ_HZ", "1250000000");
    S00_AXI_transactor_param_props.addLong("ID_WIDTH", "16");
    S00_AXI_transactor_param_props.addLong("ADDR_WIDTH", "42");
    S00_AXI_transactor_param_props.addLong("AWUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("ARUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("RUSER_WIDTH", "17");
    S00_AXI_transactor_param_props.addLong("BUSER_WIDTH", "0");
    S00_AXI_transactor_param_props.addLong("HAS_BURST", "1");
    S00_AXI_transactor_param_props.addLong("HAS_LOCK", "1");
    S00_AXI_transactor_param_props.addLong("HAS_PROT", "1");
    S00_AXI_transactor_param_props.addLong("HAS_CACHE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_QOS", "1");
    S00_AXI_transactor_param_props.addLong("HAS_REGION", "1");
    S00_AXI_transactor_param_props.addLong("HAS_WSTRB", "1");
    S00_AXI_transactor_param_props.addLong("HAS_BRESP", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RRESP", "1");
    S00_AXI_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    S00_AXI_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "32");
    S00_AXI_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    S00_AXI_transactor_param_props.addLong("NUM_READ_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("NUM_WRITE_THREADS", "4");
    S00_AXI_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    S00_AXI_transactor_param_props.addLong("HAS_SIZE", "1");
    S00_AXI_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXI_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXI_transactor_param_props.addString("PROTOCOL", "AXI4");
    S00_AXI_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    S00_AXI_transactor_param_props.addString("CLK_DOMAIN", "bd_39e0_noc_ai_mm_0_0_s_axi_aclk");
    S00_AXI_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXI_transactor_param_props.addString("CATEGORY", "NOC");
    S00_AXI_transactor_param_props.addString("PHYSICAL_CHANNEL", "NOC_NSU_TO_AIE");

    mp_S00_AXI_transactor = new xtlm::xaximm_pin2xtlm_t<128,64,16,1,17,1,1,17>("S00_AXI_transactor", S00_AXI_transactor_param_props);
  mp_S00_AXI_transactor->AWID(S00_AXI_awid);
  mp_S00_AXI_transactor->AWADDR(S00_AXI_awaddr);
  mp_S00_AXI_transactor->AWLEN(S00_AXI_awlen);
  mp_S00_AXI_transactor->AWSIZE(S00_AXI_awsize);
  mp_S00_AXI_transactor->AWBURST(S00_AXI_awburst);
  mp_S00_AXI_transactor->AWLOCK(S00_AXI_awlock);
  mp_S00_AXI_transactor->AWCACHE(S00_AXI_awcache);
  mp_S00_AXI_transactor->AWPROT(S00_AXI_awprot);
  mp_S00_AXI_transactor->AWREGION(S00_AXI_awregion);
  mp_S00_AXI_transactor->AWQOS(S00_AXI_awqos);
  mp_S00_AXI_awvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_awvalid_converter");
  mp_S00_AXI_awvalid_converter->vector_in(S00_AXI_awvalid);
  mp_S00_AXI_awvalid_converter->scalar_out(m_S00_AXI_awvalid_converter_signal);
  mp_S00_AXI_transactor->AWVALID(m_S00_AXI_awvalid_converter_signal);
  mp_S00_AXI_awready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_awready_converter");
  mp_S00_AXI_awready_converter->scalar_in(m_S00_AXI_awready_converter_signal);
  mp_S00_AXI_awready_converter->vector_out(S00_AXI_awready);
  mp_S00_AXI_transactor->AWREADY(m_S00_AXI_awready_converter_signal);
  mp_S00_AXI_transactor->WDATA(S00_AXI_wdata);
  mp_S00_AXI_transactor->WSTRB(S00_AXI_wstrb);
  mp_S00_AXI_wlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wlast_converter");
  mp_S00_AXI_wlast_converter->vector_in(S00_AXI_wlast);
  mp_S00_AXI_wlast_converter->scalar_out(m_S00_AXI_wlast_converter_signal);
  mp_S00_AXI_transactor->WLAST(m_S00_AXI_wlast_converter_signal);
  mp_S00_AXI_transactor->WUSER(S00_AXI_wuser);
  mp_S00_AXI_wvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_wvalid_converter");
  mp_S00_AXI_wvalid_converter->vector_in(S00_AXI_wvalid);
  mp_S00_AXI_wvalid_converter->scalar_out(m_S00_AXI_wvalid_converter_signal);
  mp_S00_AXI_transactor->WVALID(m_S00_AXI_wvalid_converter_signal);
  mp_S00_AXI_wready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_wready_converter");
  mp_S00_AXI_wready_converter->scalar_in(m_S00_AXI_wready_converter_signal);
  mp_S00_AXI_wready_converter->vector_out(S00_AXI_wready);
  mp_S00_AXI_transactor->WREADY(m_S00_AXI_wready_converter_signal);
  mp_S00_AXI_transactor->BID(S00_AXI_bid);
  mp_S00_AXI_transactor->BRESP(S00_AXI_bresp);
  mp_S00_AXI_bvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_bvalid_converter");
  mp_S00_AXI_bvalid_converter->scalar_in(m_S00_AXI_bvalid_converter_signal);
  mp_S00_AXI_bvalid_converter->vector_out(S00_AXI_bvalid);
  mp_S00_AXI_transactor->BVALID(m_S00_AXI_bvalid_converter_signal);
  mp_S00_AXI_bready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_bready_converter");
  mp_S00_AXI_bready_converter->vector_in(S00_AXI_bready);
  mp_S00_AXI_bready_converter->scalar_out(m_S00_AXI_bready_converter_signal);
  mp_S00_AXI_transactor->BREADY(m_S00_AXI_bready_converter_signal);
  mp_S00_AXI_transactor->ARID(S00_AXI_arid);
  mp_S00_AXI_transactor->ARADDR(S00_AXI_araddr);
  mp_S00_AXI_transactor->ARLEN(S00_AXI_arlen);
  mp_S00_AXI_transactor->ARSIZE(S00_AXI_arsize);
  mp_S00_AXI_transactor->ARBURST(S00_AXI_arburst);
  mp_S00_AXI_transactor->ARLOCK(S00_AXI_arlock);
  mp_S00_AXI_transactor->ARCACHE(S00_AXI_arcache);
  mp_S00_AXI_transactor->ARPROT(S00_AXI_arprot);
  mp_S00_AXI_transactor->ARREGION(S00_AXI_arregion);
  mp_S00_AXI_transactor->ARQOS(S00_AXI_arqos);
  mp_S00_AXI_arvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_arvalid_converter");
  mp_S00_AXI_arvalid_converter->vector_in(S00_AXI_arvalid);
  mp_S00_AXI_arvalid_converter->scalar_out(m_S00_AXI_arvalid_converter_signal);
  mp_S00_AXI_transactor->ARVALID(m_S00_AXI_arvalid_converter_signal);
  mp_S00_AXI_arready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_arready_converter");
  mp_S00_AXI_arready_converter->scalar_in(m_S00_AXI_arready_converter_signal);
  mp_S00_AXI_arready_converter->vector_out(S00_AXI_arready);
  mp_S00_AXI_transactor->ARREADY(m_S00_AXI_arready_converter_signal);
  mp_S00_AXI_transactor->RID(S00_AXI_rid);
  mp_S00_AXI_transactor->RDATA(S00_AXI_rdata);
  mp_S00_AXI_transactor->RRESP(S00_AXI_rresp);
  mp_S00_AXI_rlast_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rlast_converter");
  mp_S00_AXI_rlast_converter->scalar_in(m_S00_AXI_rlast_converter_signal);
  mp_S00_AXI_rlast_converter->vector_out(S00_AXI_rlast);
  mp_S00_AXI_transactor->RLAST(m_S00_AXI_rlast_converter_signal);
  mp_S00_AXI_transactor->RUSER(S00_AXI_ruser);
  mp_S00_AXI_rvalid_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXI_rvalid_converter");
  mp_S00_AXI_rvalid_converter->scalar_in(m_S00_AXI_rvalid_converter_signal);
  mp_S00_AXI_rvalid_converter->vector_out(S00_AXI_rvalid);
  mp_S00_AXI_transactor->RVALID(m_S00_AXI_rvalid_converter_signal);
  mp_S00_AXI_rready_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXI_rready_converter");
  mp_S00_AXI_rready_converter->vector_in(S00_AXI_rready);
  mp_S00_AXI_rready_converter->scalar_out(m_S00_AXI_rready_converter_signal);
  mp_S00_AXI_transactor->RREADY(m_S00_AXI_rready_converter_signal);
  mp_S00_AXI_transactor->CLK(s00_axi_aclk);
  mp_S00_AXI_transactor->RST(aresetn0);
  // configure M00_AXIS_transactor
    xsc::common_cpp::properties M00_AXIS_transactor_param_props;
    M00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M00_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M00_AXIS_transactor", M00_AXIS_transactor_param_props);
  mp_M00_AXIS_transactor->TDATA(M00_AXIS_tdata);
  mp_M00_AXIS_transactor->TKEEP(M00_AXIS_tkeep);
  mp_M00_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tlast_converter");
  mp_M00_AXIS_tlast_converter->scalar_in(m_M00_AXIS_tlast_converter_signal);
  mp_M00_AXIS_tlast_converter->vector_out(M00_AXIS_tlast);
  mp_M00_AXIS_transactor->TLAST(m_M00_AXIS_tlast_converter_signal);
  mp_M00_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M00_AXIS_tvalid_converter");
  mp_M00_AXIS_tvalid_converter->scalar_in(m_M00_AXIS_tvalid_converter_signal);
  mp_M00_AXIS_tvalid_converter->vector_out(M00_AXIS_tvalid);
  mp_M00_AXIS_transactor->TVALID(m_M00_AXIS_tvalid_converter_signal);
  mp_M00_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M00_AXIS_tready_converter");
  mp_M00_AXIS_tready_converter->vector_in(M00_AXIS_tready);
  mp_M00_AXIS_tready_converter->scalar_out(m_M00_AXIS_tready_converter_signal);
  mp_M00_AXIS_transactor->TREADY(m_M00_AXIS_tready_converter_signal);
  mp_M00_AXIS_transactor->CLK(aclk0);
  mp_M00_AXIS_transactor->RST(aresetn0);
  // configure M01_AXIS_transactor
    xsc::common_cpp::properties M01_AXIS_transactor_param_props;
    M01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M01_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M01_AXIS_transactor", M01_AXIS_transactor_param_props);
  mp_M01_AXIS_transactor->TDATA(M01_AXIS_tdata);
  mp_M01_AXIS_transactor->TKEEP(M01_AXIS_tkeep);
  mp_M01_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tlast_converter");
  mp_M01_AXIS_tlast_converter->scalar_in(m_M01_AXIS_tlast_converter_signal);
  mp_M01_AXIS_tlast_converter->vector_out(M01_AXIS_tlast);
  mp_M01_AXIS_transactor->TLAST(m_M01_AXIS_tlast_converter_signal);
  mp_M01_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M01_AXIS_tvalid_converter");
  mp_M01_AXIS_tvalid_converter->scalar_in(m_M01_AXIS_tvalid_converter_signal);
  mp_M01_AXIS_tvalid_converter->vector_out(M01_AXIS_tvalid);
  mp_M01_AXIS_transactor->TVALID(m_M01_AXIS_tvalid_converter_signal);
  mp_M01_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M01_AXIS_tready_converter");
  mp_M01_AXIS_tready_converter->vector_in(M01_AXIS_tready);
  mp_M01_AXIS_tready_converter->scalar_out(m_M01_AXIS_tready_converter_signal);
  mp_M01_AXIS_transactor->TREADY(m_M01_AXIS_tready_converter_signal);
  mp_M01_AXIS_transactor->CLK(aclk0);
  mp_M01_AXIS_transactor->RST(aresetn0);
  // configure M02_AXIS_transactor
    xsc::common_cpp::properties M02_AXIS_transactor_param_props;
    M02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M02_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M02_AXIS_transactor", M02_AXIS_transactor_param_props);
  mp_M02_AXIS_transactor->TDATA(M02_AXIS_tdata);
  mp_M02_AXIS_transactor->TKEEP(M02_AXIS_tkeep);
  mp_M02_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tlast_converter");
  mp_M02_AXIS_tlast_converter->scalar_in(m_M02_AXIS_tlast_converter_signal);
  mp_M02_AXIS_tlast_converter->vector_out(M02_AXIS_tlast);
  mp_M02_AXIS_transactor->TLAST(m_M02_AXIS_tlast_converter_signal);
  mp_M02_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M02_AXIS_tvalid_converter");
  mp_M02_AXIS_tvalid_converter->scalar_in(m_M02_AXIS_tvalid_converter_signal);
  mp_M02_AXIS_tvalid_converter->vector_out(M02_AXIS_tvalid);
  mp_M02_AXIS_transactor->TVALID(m_M02_AXIS_tvalid_converter_signal);
  mp_M02_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M02_AXIS_tready_converter");
  mp_M02_AXIS_tready_converter->vector_in(M02_AXIS_tready);
  mp_M02_AXIS_tready_converter->scalar_out(m_M02_AXIS_tready_converter_signal);
  mp_M02_AXIS_transactor->TREADY(m_M02_AXIS_tready_converter_signal);
  mp_M02_AXIS_transactor->CLK(aclk0);
  mp_M02_AXIS_transactor->RST(aresetn0);
  // configure M03_AXIS_transactor
    xsc::common_cpp::properties M03_AXIS_transactor_param_props;
    M03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M03_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M03_AXIS_transactor", M03_AXIS_transactor_param_props);
  mp_M03_AXIS_transactor->TDATA(M03_AXIS_tdata);
  mp_M03_AXIS_transactor->TKEEP(M03_AXIS_tkeep);
  mp_M03_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tlast_converter");
  mp_M03_AXIS_tlast_converter->scalar_in(m_M03_AXIS_tlast_converter_signal);
  mp_M03_AXIS_tlast_converter->vector_out(M03_AXIS_tlast);
  mp_M03_AXIS_transactor->TLAST(m_M03_AXIS_tlast_converter_signal);
  mp_M03_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M03_AXIS_tvalid_converter");
  mp_M03_AXIS_tvalid_converter->scalar_in(m_M03_AXIS_tvalid_converter_signal);
  mp_M03_AXIS_tvalid_converter->vector_out(M03_AXIS_tvalid);
  mp_M03_AXIS_transactor->TVALID(m_M03_AXIS_tvalid_converter_signal);
  mp_M03_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M03_AXIS_tready_converter");
  mp_M03_AXIS_tready_converter->vector_in(M03_AXIS_tready);
  mp_M03_AXIS_tready_converter->scalar_out(m_M03_AXIS_tready_converter_signal);
  mp_M03_AXIS_transactor->TREADY(m_M03_AXIS_tready_converter_signal);
  mp_M03_AXIS_transactor->CLK(aclk0);
  mp_M03_AXIS_transactor->RST(aresetn0);
  // configure M04_AXIS_transactor
    xsc::common_cpp::properties M04_AXIS_transactor_param_props;
    M04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M04_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M04_AXIS_transactor", M04_AXIS_transactor_param_props);
  mp_M04_AXIS_transactor->TDATA(M04_AXIS_tdata);
  mp_M04_AXIS_transactor->TKEEP(M04_AXIS_tkeep);
  mp_M04_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tlast_converter");
  mp_M04_AXIS_tlast_converter->scalar_in(m_M04_AXIS_tlast_converter_signal);
  mp_M04_AXIS_tlast_converter->vector_out(M04_AXIS_tlast);
  mp_M04_AXIS_transactor->TLAST(m_M04_AXIS_tlast_converter_signal);
  mp_M04_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M04_AXIS_tvalid_converter");
  mp_M04_AXIS_tvalid_converter->scalar_in(m_M04_AXIS_tvalid_converter_signal);
  mp_M04_AXIS_tvalid_converter->vector_out(M04_AXIS_tvalid);
  mp_M04_AXIS_transactor->TVALID(m_M04_AXIS_tvalid_converter_signal);
  mp_M04_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M04_AXIS_tready_converter");
  mp_M04_AXIS_tready_converter->vector_in(M04_AXIS_tready);
  mp_M04_AXIS_tready_converter->scalar_out(m_M04_AXIS_tready_converter_signal);
  mp_M04_AXIS_transactor->TREADY(m_M04_AXIS_tready_converter_signal);
  mp_M04_AXIS_transactor->CLK(aclk0);
  mp_M04_AXIS_transactor->RST(aresetn0);
  // configure M05_AXIS_transactor
    xsc::common_cpp::properties M05_AXIS_transactor_param_props;
    M05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M05_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M05_AXIS_transactor", M05_AXIS_transactor_param_props);
  mp_M05_AXIS_transactor->TDATA(M05_AXIS_tdata);
  mp_M05_AXIS_transactor->TKEEP(M05_AXIS_tkeep);
  mp_M05_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tlast_converter");
  mp_M05_AXIS_tlast_converter->scalar_in(m_M05_AXIS_tlast_converter_signal);
  mp_M05_AXIS_tlast_converter->vector_out(M05_AXIS_tlast);
  mp_M05_AXIS_transactor->TLAST(m_M05_AXIS_tlast_converter_signal);
  mp_M05_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M05_AXIS_tvalid_converter");
  mp_M05_AXIS_tvalid_converter->scalar_in(m_M05_AXIS_tvalid_converter_signal);
  mp_M05_AXIS_tvalid_converter->vector_out(M05_AXIS_tvalid);
  mp_M05_AXIS_transactor->TVALID(m_M05_AXIS_tvalid_converter_signal);
  mp_M05_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M05_AXIS_tready_converter");
  mp_M05_AXIS_tready_converter->vector_in(M05_AXIS_tready);
  mp_M05_AXIS_tready_converter->scalar_out(m_M05_AXIS_tready_converter_signal);
  mp_M05_AXIS_transactor->TREADY(m_M05_AXIS_tready_converter_signal);
  mp_M05_AXIS_transactor->CLK(aclk0);
  mp_M05_AXIS_transactor->RST(aresetn0);
  // configure M06_AXIS_transactor
    xsc::common_cpp::properties M06_AXIS_transactor_param_props;
    M06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M06_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M06_AXIS_transactor", M06_AXIS_transactor_param_props);
  mp_M06_AXIS_transactor->TDATA(M06_AXIS_tdata);
  mp_M06_AXIS_transactor->TKEEP(M06_AXIS_tkeep);
  mp_M06_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tlast_converter");
  mp_M06_AXIS_tlast_converter->scalar_in(m_M06_AXIS_tlast_converter_signal);
  mp_M06_AXIS_tlast_converter->vector_out(M06_AXIS_tlast);
  mp_M06_AXIS_transactor->TLAST(m_M06_AXIS_tlast_converter_signal);
  mp_M06_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M06_AXIS_tvalid_converter");
  mp_M06_AXIS_tvalid_converter->scalar_in(m_M06_AXIS_tvalid_converter_signal);
  mp_M06_AXIS_tvalid_converter->vector_out(M06_AXIS_tvalid);
  mp_M06_AXIS_transactor->TVALID(m_M06_AXIS_tvalid_converter_signal);
  mp_M06_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M06_AXIS_tready_converter");
  mp_M06_AXIS_tready_converter->vector_in(M06_AXIS_tready);
  mp_M06_AXIS_tready_converter->scalar_out(m_M06_AXIS_tready_converter_signal);
  mp_M06_AXIS_transactor->TREADY(m_M06_AXIS_tready_converter_signal);
  mp_M06_AXIS_transactor->CLK(aclk0);
  mp_M06_AXIS_transactor->RST(aresetn0);
  // configure M07_AXIS_transactor
    xsc::common_cpp::properties M07_AXIS_transactor_param_props;
    M07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M07_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M07_AXIS_transactor", M07_AXIS_transactor_param_props);
  mp_M07_AXIS_transactor->TDATA(M07_AXIS_tdata);
  mp_M07_AXIS_transactor->TKEEP(M07_AXIS_tkeep);
  mp_M07_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tlast_converter");
  mp_M07_AXIS_tlast_converter->scalar_in(m_M07_AXIS_tlast_converter_signal);
  mp_M07_AXIS_tlast_converter->vector_out(M07_AXIS_tlast);
  mp_M07_AXIS_transactor->TLAST(m_M07_AXIS_tlast_converter_signal);
  mp_M07_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M07_AXIS_tvalid_converter");
  mp_M07_AXIS_tvalid_converter->scalar_in(m_M07_AXIS_tvalid_converter_signal);
  mp_M07_AXIS_tvalid_converter->vector_out(M07_AXIS_tvalid);
  mp_M07_AXIS_transactor->TVALID(m_M07_AXIS_tvalid_converter_signal);
  mp_M07_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M07_AXIS_tready_converter");
  mp_M07_AXIS_tready_converter->vector_in(M07_AXIS_tready);
  mp_M07_AXIS_tready_converter->scalar_out(m_M07_AXIS_tready_converter_signal);
  mp_M07_AXIS_transactor->TREADY(m_M07_AXIS_tready_converter_signal);
  mp_M07_AXIS_transactor->CLK(aclk0);
  mp_M07_AXIS_transactor->RST(aresetn0);
  // configure M08_AXIS_transactor
    xsc::common_cpp::properties M08_AXIS_transactor_param_props;
    M08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M08_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M08_AXIS_transactor", M08_AXIS_transactor_param_props);
  mp_M08_AXIS_transactor->TDATA(M08_AXIS_tdata);
  mp_M08_AXIS_transactor->TKEEP(M08_AXIS_tkeep);
  mp_M08_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tlast_converter");
  mp_M08_AXIS_tlast_converter->scalar_in(m_M08_AXIS_tlast_converter_signal);
  mp_M08_AXIS_tlast_converter->vector_out(M08_AXIS_tlast);
  mp_M08_AXIS_transactor->TLAST(m_M08_AXIS_tlast_converter_signal);
  mp_M08_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M08_AXIS_tvalid_converter");
  mp_M08_AXIS_tvalid_converter->scalar_in(m_M08_AXIS_tvalid_converter_signal);
  mp_M08_AXIS_tvalid_converter->vector_out(M08_AXIS_tvalid);
  mp_M08_AXIS_transactor->TVALID(m_M08_AXIS_tvalid_converter_signal);
  mp_M08_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M08_AXIS_tready_converter");
  mp_M08_AXIS_tready_converter->vector_in(M08_AXIS_tready);
  mp_M08_AXIS_tready_converter->scalar_out(m_M08_AXIS_tready_converter_signal);
  mp_M08_AXIS_transactor->TREADY(m_M08_AXIS_tready_converter_signal);
  mp_M08_AXIS_transactor->CLK(aclk0);
  mp_M08_AXIS_transactor->RST(aresetn0);
  // configure M09_AXIS_transactor
    xsc::common_cpp::properties M09_AXIS_transactor_param_props;
    M09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M09_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M09_AXIS_transactor", M09_AXIS_transactor_param_props);
  mp_M09_AXIS_transactor->TDATA(M09_AXIS_tdata);
  mp_M09_AXIS_transactor->TKEEP(M09_AXIS_tkeep);
  mp_M09_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tlast_converter");
  mp_M09_AXIS_tlast_converter->scalar_in(m_M09_AXIS_tlast_converter_signal);
  mp_M09_AXIS_tlast_converter->vector_out(M09_AXIS_tlast);
  mp_M09_AXIS_transactor->TLAST(m_M09_AXIS_tlast_converter_signal);
  mp_M09_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M09_AXIS_tvalid_converter");
  mp_M09_AXIS_tvalid_converter->scalar_in(m_M09_AXIS_tvalid_converter_signal);
  mp_M09_AXIS_tvalid_converter->vector_out(M09_AXIS_tvalid);
  mp_M09_AXIS_transactor->TVALID(m_M09_AXIS_tvalid_converter_signal);
  mp_M09_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M09_AXIS_tready_converter");
  mp_M09_AXIS_tready_converter->vector_in(M09_AXIS_tready);
  mp_M09_AXIS_tready_converter->scalar_out(m_M09_AXIS_tready_converter_signal);
  mp_M09_AXIS_transactor->TREADY(m_M09_AXIS_tready_converter_signal);
  mp_M09_AXIS_transactor->CLK(aclk0);
  mp_M09_AXIS_transactor->RST(aresetn0);
  // configure M10_AXIS_transactor
    xsc::common_cpp::properties M10_AXIS_transactor_param_props;
    M10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    M10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    M10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "1");
    M10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    M10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    M10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    M10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    M10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    M10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    M10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    M10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    M10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    M10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_M10_AXIS_transactor = new xtlm::xaxis_xtlm2pin_t<16,1,1,1,1,1>("M10_AXIS_transactor", M10_AXIS_transactor_param_props);
  mp_M10_AXIS_transactor->TDATA(M10_AXIS_tdata);
  mp_M10_AXIS_transactor->TKEEP(M10_AXIS_tkeep);
  mp_M10_AXIS_tlast_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tlast_converter");
  mp_M10_AXIS_tlast_converter->scalar_in(m_M10_AXIS_tlast_converter_signal);
  mp_M10_AXIS_tlast_converter->vector_out(M10_AXIS_tlast);
  mp_M10_AXIS_transactor->TLAST(m_M10_AXIS_tlast_converter_signal);
  mp_M10_AXIS_tvalid_converter = new xsc::common::scalar2vectorN_converter<1>("M10_AXIS_tvalid_converter");
  mp_M10_AXIS_tvalid_converter->scalar_in(m_M10_AXIS_tvalid_converter_signal);
  mp_M10_AXIS_tvalid_converter->vector_out(M10_AXIS_tvalid);
  mp_M10_AXIS_transactor->TVALID(m_M10_AXIS_tvalid_converter_signal);
  mp_M10_AXIS_tready_converter = new xsc::common::vectorN2scalar_converter<1>("M10_AXIS_tready_converter");
  mp_M10_AXIS_tready_converter->vector_in(M10_AXIS_tready);
  mp_M10_AXIS_tready_converter->scalar_out(m_M10_AXIS_tready_converter_signal);
  mp_M10_AXIS_transactor->TREADY(m_M10_AXIS_tready_converter_signal);
  mp_M10_AXIS_transactor->CLK(aclk0);
  mp_M10_AXIS_transactor->RST(aresetn0);
  // configure S00_AXIS_transactor
    xsc::common_cpp::properties S00_AXIS_transactor_param_props;
    S00_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S00_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S00_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S00_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S00_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S00_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S00_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S00_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S00_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S00_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S00_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S00_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S00_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S00_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S00_AXIS_transactor", S00_AXIS_transactor_param_props);
  mp_S00_AXIS_transactor->TDATA(S00_AXIS_tdata);
  mp_S00_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tlast_converter");
  mp_S00_AXIS_tlast_converter->vector_in(S00_AXIS_tlast);
  mp_S00_AXIS_tlast_converter->scalar_out(m_S00_AXIS_tlast_converter_signal);
  mp_S00_AXIS_transactor->TLAST(m_S00_AXIS_tlast_converter_signal);
  mp_S00_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S00_AXIS_tvalid_converter");
  mp_S00_AXIS_tvalid_converter->vector_in(S00_AXIS_tvalid);
  mp_S00_AXIS_tvalid_converter->scalar_out(m_S00_AXIS_tvalid_converter_signal);
  mp_S00_AXIS_transactor->TVALID(m_S00_AXIS_tvalid_converter_signal);
  mp_S00_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S00_AXIS_tready_converter");
  mp_S00_AXIS_tready_converter->scalar_in(m_S00_AXIS_tready_converter_signal);
  mp_S00_AXIS_tready_converter->vector_out(S00_AXIS_tready);
  mp_S00_AXIS_transactor->TREADY(m_S00_AXIS_tready_converter_signal);
  mp_S00_AXIS_transactor->CLK(aclk0);
  mp_S00_AXIS_transactor->RST(aresetn0);
  // configure S01_AXIS_transactor
    xsc::common_cpp::properties S01_AXIS_transactor_param_props;
    S01_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S01_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S01_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S01_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S01_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S01_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S01_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S01_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S01_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S01_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S01_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S01_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S01_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S01_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S01_AXIS_transactor", S01_AXIS_transactor_param_props);
  mp_S01_AXIS_transactor->TDATA(S01_AXIS_tdata);
  mp_S01_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tlast_converter");
  mp_S01_AXIS_tlast_converter->vector_in(S01_AXIS_tlast);
  mp_S01_AXIS_tlast_converter->scalar_out(m_S01_AXIS_tlast_converter_signal);
  mp_S01_AXIS_transactor->TLAST(m_S01_AXIS_tlast_converter_signal);
  mp_S01_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S01_AXIS_tvalid_converter");
  mp_S01_AXIS_tvalid_converter->vector_in(S01_AXIS_tvalid);
  mp_S01_AXIS_tvalid_converter->scalar_out(m_S01_AXIS_tvalid_converter_signal);
  mp_S01_AXIS_transactor->TVALID(m_S01_AXIS_tvalid_converter_signal);
  mp_S01_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S01_AXIS_tready_converter");
  mp_S01_AXIS_tready_converter->scalar_in(m_S01_AXIS_tready_converter_signal);
  mp_S01_AXIS_tready_converter->vector_out(S01_AXIS_tready);
  mp_S01_AXIS_transactor->TREADY(m_S01_AXIS_tready_converter_signal);
  mp_S01_AXIS_transactor->CLK(aclk0);
  mp_S01_AXIS_transactor->RST(aresetn0);
  // configure S02_AXIS_transactor
    xsc::common_cpp::properties S02_AXIS_transactor_param_props;
    S02_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S02_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S02_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S02_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S02_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S02_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S02_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S02_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S02_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S02_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S02_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S02_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S02_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S02_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S02_AXIS_transactor", S02_AXIS_transactor_param_props);
  mp_S02_AXIS_transactor->TDATA(S02_AXIS_tdata);
  mp_S02_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tlast_converter");
  mp_S02_AXIS_tlast_converter->vector_in(S02_AXIS_tlast);
  mp_S02_AXIS_tlast_converter->scalar_out(m_S02_AXIS_tlast_converter_signal);
  mp_S02_AXIS_transactor->TLAST(m_S02_AXIS_tlast_converter_signal);
  mp_S02_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S02_AXIS_tvalid_converter");
  mp_S02_AXIS_tvalid_converter->vector_in(S02_AXIS_tvalid);
  mp_S02_AXIS_tvalid_converter->scalar_out(m_S02_AXIS_tvalid_converter_signal);
  mp_S02_AXIS_transactor->TVALID(m_S02_AXIS_tvalid_converter_signal);
  mp_S02_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S02_AXIS_tready_converter");
  mp_S02_AXIS_tready_converter->scalar_in(m_S02_AXIS_tready_converter_signal);
  mp_S02_AXIS_tready_converter->vector_out(S02_AXIS_tready);
  mp_S02_AXIS_transactor->TREADY(m_S02_AXIS_tready_converter_signal);
  mp_S02_AXIS_transactor->CLK(aclk0);
  mp_S02_AXIS_transactor->RST(aresetn0);
  // configure S03_AXIS_transactor
    xsc::common_cpp::properties S03_AXIS_transactor_param_props;
    S03_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S03_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S03_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S03_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S03_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S03_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S03_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S03_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S03_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S03_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S03_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S03_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S03_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S03_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S03_AXIS_transactor", S03_AXIS_transactor_param_props);
  mp_S03_AXIS_transactor->TDATA(S03_AXIS_tdata);
  mp_S03_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tlast_converter");
  mp_S03_AXIS_tlast_converter->vector_in(S03_AXIS_tlast);
  mp_S03_AXIS_tlast_converter->scalar_out(m_S03_AXIS_tlast_converter_signal);
  mp_S03_AXIS_transactor->TLAST(m_S03_AXIS_tlast_converter_signal);
  mp_S03_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S03_AXIS_tvalid_converter");
  mp_S03_AXIS_tvalid_converter->vector_in(S03_AXIS_tvalid);
  mp_S03_AXIS_tvalid_converter->scalar_out(m_S03_AXIS_tvalid_converter_signal);
  mp_S03_AXIS_transactor->TVALID(m_S03_AXIS_tvalid_converter_signal);
  mp_S03_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S03_AXIS_tready_converter");
  mp_S03_AXIS_tready_converter->scalar_in(m_S03_AXIS_tready_converter_signal);
  mp_S03_AXIS_tready_converter->vector_out(S03_AXIS_tready);
  mp_S03_AXIS_transactor->TREADY(m_S03_AXIS_tready_converter_signal);
  mp_S03_AXIS_transactor->CLK(aclk0);
  mp_S03_AXIS_transactor->RST(aresetn0);
  // configure S04_AXIS_transactor
    xsc::common_cpp::properties S04_AXIS_transactor_param_props;
    S04_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S04_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S04_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S04_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S04_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S04_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S04_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S04_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S04_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S04_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S04_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S04_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S04_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S04_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S04_AXIS_transactor", S04_AXIS_transactor_param_props);
  mp_S04_AXIS_transactor->TDATA(S04_AXIS_tdata);
  mp_S04_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tlast_converter");
  mp_S04_AXIS_tlast_converter->vector_in(S04_AXIS_tlast);
  mp_S04_AXIS_tlast_converter->scalar_out(m_S04_AXIS_tlast_converter_signal);
  mp_S04_AXIS_transactor->TLAST(m_S04_AXIS_tlast_converter_signal);
  mp_S04_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S04_AXIS_tvalid_converter");
  mp_S04_AXIS_tvalid_converter->vector_in(S04_AXIS_tvalid);
  mp_S04_AXIS_tvalid_converter->scalar_out(m_S04_AXIS_tvalid_converter_signal);
  mp_S04_AXIS_transactor->TVALID(m_S04_AXIS_tvalid_converter_signal);
  mp_S04_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S04_AXIS_tready_converter");
  mp_S04_AXIS_tready_converter->scalar_in(m_S04_AXIS_tready_converter_signal);
  mp_S04_AXIS_tready_converter->vector_out(S04_AXIS_tready);
  mp_S04_AXIS_transactor->TREADY(m_S04_AXIS_tready_converter_signal);
  mp_S04_AXIS_transactor->CLK(aclk0);
  mp_S04_AXIS_transactor->RST(aresetn0);
  // configure S05_AXIS_transactor
    xsc::common_cpp::properties S05_AXIS_transactor_param_props;
    S05_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S05_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S05_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S05_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S05_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S05_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S05_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S05_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S05_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S05_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S05_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S05_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S05_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S05_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S05_AXIS_transactor", S05_AXIS_transactor_param_props);
  mp_S05_AXIS_transactor->TDATA(S05_AXIS_tdata);
  mp_S05_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tlast_converter");
  mp_S05_AXIS_tlast_converter->vector_in(S05_AXIS_tlast);
  mp_S05_AXIS_tlast_converter->scalar_out(m_S05_AXIS_tlast_converter_signal);
  mp_S05_AXIS_transactor->TLAST(m_S05_AXIS_tlast_converter_signal);
  mp_S05_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S05_AXIS_tvalid_converter");
  mp_S05_AXIS_tvalid_converter->vector_in(S05_AXIS_tvalid);
  mp_S05_AXIS_tvalid_converter->scalar_out(m_S05_AXIS_tvalid_converter_signal);
  mp_S05_AXIS_transactor->TVALID(m_S05_AXIS_tvalid_converter_signal);
  mp_S05_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S05_AXIS_tready_converter");
  mp_S05_AXIS_tready_converter->scalar_in(m_S05_AXIS_tready_converter_signal);
  mp_S05_AXIS_tready_converter->vector_out(S05_AXIS_tready);
  mp_S05_AXIS_transactor->TREADY(m_S05_AXIS_tready_converter_signal);
  mp_S05_AXIS_transactor->CLK(aclk0);
  mp_S05_AXIS_transactor->RST(aresetn0);
  // configure S06_AXIS_transactor
    xsc::common_cpp::properties S06_AXIS_transactor_param_props;
    S06_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S06_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S06_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S06_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S06_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S06_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S06_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S06_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S06_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S06_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S06_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S06_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S06_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S06_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S06_AXIS_transactor", S06_AXIS_transactor_param_props);
  mp_S06_AXIS_transactor->TDATA(S06_AXIS_tdata);
  mp_S06_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tlast_converter");
  mp_S06_AXIS_tlast_converter->vector_in(S06_AXIS_tlast);
  mp_S06_AXIS_tlast_converter->scalar_out(m_S06_AXIS_tlast_converter_signal);
  mp_S06_AXIS_transactor->TLAST(m_S06_AXIS_tlast_converter_signal);
  mp_S06_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S06_AXIS_tvalid_converter");
  mp_S06_AXIS_tvalid_converter->vector_in(S06_AXIS_tvalid);
  mp_S06_AXIS_tvalid_converter->scalar_out(m_S06_AXIS_tvalid_converter_signal);
  mp_S06_AXIS_transactor->TVALID(m_S06_AXIS_tvalid_converter_signal);
  mp_S06_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S06_AXIS_tready_converter");
  mp_S06_AXIS_tready_converter->scalar_in(m_S06_AXIS_tready_converter_signal);
  mp_S06_AXIS_tready_converter->vector_out(S06_AXIS_tready);
  mp_S06_AXIS_transactor->TREADY(m_S06_AXIS_tready_converter_signal);
  mp_S06_AXIS_transactor->CLK(aclk0);
  mp_S06_AXIS_transactor->RST(aresetn0);
  // configure S07_AXIS_transactor
    xsc::common_cpp::properties S07_AXIS_transactor_param_props;
    S07_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S07_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S07_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S07_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S07_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S07_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S07_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S07_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S07_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S07_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S07_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S07_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S07_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S07_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S07_AXIS_transactor", S07_AXIS_transactor_param_props);
  mp_S07_AXIS_transactor->TDATA(S07_AXIS_tdata);
  mp_S07_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tlast_converter");
  mp_S07_AXIS_tlast_converter->vector_in(S07_AXIS_tlast);
  mp_S07_AXIS_tlast_converter->scalar_out(m_S07_AXIS_tlast_converter_signal);
  mp_S07_AXIS_transactor->TLAST(m_S07_AXIS_tlast_converter_signal);
  mp_S07_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S07_AXIS_tvalid_converter");
  mp_S07_AXIS_tvalid_converter->vector_in(S07_AXIS_tvalid);
  mp_S07_AXIS_tvalid_converter->scalar_out(m_S07_AXIS_tvalid_converter_signal);
  mp_S07_AXIS_transactor->TVALID(m_S07_AXIS_tvalid_converter_signal);
  mp_S07_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S07_AXIS_tready_converter");
  mp_S07_AXIS_tready_converter->scalar_in(m_S07_AXIS_tready_converter_signal);
  mp_S07_AXIS_tready_converter->vector_out(S07_AXIS_tready);
  mp_S07_AXIS_transactor->TREADY(m_S07_AXIS_tready_converter_signal);
  mp_S07_AXIS_transactor->CLK(aclk0);
  mp_S07_AXIS_transactor->RST(aresetn0);
  // configure S08_AXIS_transactor
    xsc::common_cpp::properties S08_AXIS_transactor_param_props;
    S08_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S08_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S08_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S08_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S08_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S08_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S08_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S08_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S08_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S08_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S08_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S08_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S08_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S08_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S08_AXIS_transactor", S08_AXIS_transactor_param_props);
  mp_S08_AXIS_transactor->TDATA(S08_AXIS_tdata);
  mp_S08_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tlast_converter");
  mp_S08_AXIS_tlast_converter->vector_in(S08_AXIS_tlast);
  mp_S08_AXIS_tlast_converter->scalar_out(m_S08_AXIS_tlast_converter_signal);
  mp_S08_AXIS_transactor->TLAST(m_S08_AXIS_tlast_converter_signal);
  mp_S08_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S08_AXIS_tvalid_converter");
  mp_S08_AXIS_tvalid_converter->vector_in(S08_AXIS_tvalid);
  mp_S08_AXIS_tvalid_converter->scalar_out(m_S08_AXIS_tvalid_converter_signal);
  mp_S08_AXIS_transactor->TVALID(m_S08_AXIS_tvalid_converter_signal);
  mp_S08_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S08_AXIS_tready_converter");
  mp_S08_AXIS_tready_converter->scalar_in(m_S08_AXIS_tready_converter_signal);
  mp_S08_AXIS_tready_converter->vector_out(S08_AXIS_tready);
  mp_S08_AXIS_transactor->TREADY(m_S08_AXIS_tready_converter_signal);
  mp_S08_AXIS_transactor->CLK(aclk0);
  mp_S08_AXIS_transactor->RST(aresetn0);
  // configure S09_AXIS_transactor
    xsc::common_cpp::properties S09_AXIS_transactor_param_props;
    S09_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S09_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S09_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S09_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S09_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S09_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S09_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S09_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S09_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S09_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S09_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S09_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S09_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S09_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S09_AXIS_transactor", S09_AXIS_transactor_param_props);
  mp_S09_AXIS_transactor->TDATA(S09_AXIS_tdata);
  mp_S09_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tlast_converter");
  mp_S09_AXIS_tlast_converter->vector_in(S09_AXIS_tlast);
  mp_S09_AXIS_tlast_converter->scalar_out(m_S09_AXIS_tlast_converter_signal);
  mp_S09_AXIS_transactor->TLAST(m_S09_AXIS_tlast_converter_signal);
  mp_S09_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S09_AXIS_tvalid_converter");
  mp_S09_AXIS_tvalid_converter->vector_in(S09_AXIS_tvalid);
  mp_S09_AXIS_tvalid_converter->scalar_out(m_S09_AXIS_tvalid_converter_signal);
  mp_S09_AXIS_transactor->TVALID(m_S09_AXIS_tvalid_converter_signal);
  mp_S09_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S09_AXIS_tready_converter");
  mp_S09_AXIS_tready_converter->scalar_in(m_S09_AXIS_tready_converter_signal);
  mp_S09_AXIS_tready_converter->vector_out(S09_AXIS_tready);
  mp_S09_AXIS_transactor->TREADY(m_S09_AXIS_tready_converter_signal);
  mp_S09_AXIS_transactor->CLK(aclk0);
  mp_S09_AXIS_transactor->RST(aresetn0);
  // configure S10_AXIS_transactor
    xsc::common_cpp::properties S10_AXIS_transactor_param_props;
    S10_AXIS_transactor_param_props.addLong("TDATA_NUM_BYTES", "16");
    S10_AXIS_transactor_param_props.addLong("TDEST_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TID_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TUSER_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TREADY", "1");
    S10_AXIS_transactor_param_props.addLong("HAS_TSTRB", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TKEEP", "0");
    S10_AXIS_transactor_param_props.addLong("HAS_TLAST", "1");
    S10_AXIS_transactor_param_props.addLong("FREQ_HZ", "300000000");
    S10_AXIS_transactor_param_props.addLong("HAS_RESET", "1");
    S10_AXIS_transactor_param_props.addFloat("PHASE", "0.0");
    S10_AXIS_transactor_param_props.addString("CLK_DOMAIN", "vss_aclk");
    S10_AXIS_transactor_param_props.addString("LAYERED_METADATA", "undef");
    S10_AXIS_transactor_param_props.addString("MY_CATEGORY", "AIE");
    S10_AXIS_transactor_param_props.addString("CATEGORY", "PL");
    S10_AXIS_transactor_param_props.addString("IS_REGISTERED", "true");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_1_WIDTH", "0");
    S10_AXIS_transactor_param_props.addLong("TSIDE_BAND_2_WIDTH", "0");

    mp_S10_AXIS_transactor = new xtlm::xaxis_pin2xtlm_t<16,1,1,1,1,1>("S10_AXIS_transactor", S10_AXIS_transactor_param_props);
  mp_S10_AXIS_transactor->TDATA(S10_AXIS_tdata);
  mp_S10_AXIS_tlast_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tlast_converter");
  mp_S10_AXIS_tlast_converter->vector_in(S10_AXIS_tlast);
  mp_S10_AXIS_tlast_converter->scalar_out(m_S10_AXIS_tlast_converter_signal);
  mp_S10_AXIS_transactor->TLAST(m_S10_AXIS_tlast_converter_signal);
  mp_S10_AXIS_tvalid_converter = new xsc::common::vectorN2scalar_converter<1>("S10_AXIS_tvalid_converter");
  mp_S10_AXIS_tvalid_converter->vector_in(S10_AXIS_tvalid);
  mp_S10_AXIS_tvalid_converter->scalar_out(m_S10_AXIS_tvalid_converter_signal);
  mp_S10_AXIS_transactor->TVALID(m_S10_AXIS_tvalid_converter_signal);
  mp_S10_AXIS_tready_converter = new xsc::common::scalar2vectorN_converter<1>("S10_AXIS_tready_converter");
  mp_S10_AXIS_tready_converter->scalar_in(m_S10_AXIS_tready_converter_signal);
  mp_S10_AXIS_tready_converter->vector_out(S10_AXIS_tready);
  mp_S10_AXIS_transactor->TREADY(m_S10_AXIS_tready_converter_signal);
  mp_S10_AXIS_transactor->CLK(aclk0);
  mp_S10_AXIS_transactor->RST(aresetn0);

  // initialize transactors stubs
  S00_AXI_transactor_target_wr_socket_stub = nullptr;
  S00_AXI_transactor_target_rd_socket_stub = nullptr;
  M00_AXIS_transactor_initiator_socket_stub = nullptr;
  M01_AXIS_transactor_initiator_socket_stub = nullptr;
  M02_AXIS_transactor_initiator_socket_stub = nullptr;
  M03_AXIS_transactor_initiator_socket_stub = nullptr;
  M04_AXIS_transactor_initiator_socket_stub = nullptr;
  M05_AXIS_transactor_initiator_socket_stub = nullptr;
  M06_AXIS_transactor_initiator_socket_stub = nullptr;
  M07_AXIS_transactor_initiator_socket_stub = nullptr;
  M08_AXIS_transactor_initiator_socket_stub = nullptr;
  M09_AXIS_transactor_initiator_socket_stub = nullptr;
  M10_AXIS_transactor_initiator_socket_stub = nullptr;
  S00_AXIS_transactor_target_socket_stub = nullptr;
  S01_AXIS_transactor_target_socket_stub = nullptr;
  S02_AXIS_transactor_target_socket_stub = nullptr;
  S03_AXIS_transactor_target_socket_stub = nullptr;
  S04_AXIS_transactor_target_socket_stub = nullptr;
  S05_AXIS_transactor_target_socket_stub = nullptr;
  S06_AXIS_transactor_target_socket_stub = nullptr;
  S07_AXIS_transactor_target_socket_stub = nullptr;
  S08_AXIS_transactor_target_socket_stub = nullptr;
  S09_AXIS_transactor_target_socket_stub = nullptr;
  S10_AXIS_transactor_target_socket_stub = nullptr;

}

void integration_platform_ai_engine_0_0::before_end_of_elaboration()
{
  // configure 'S00_AXI' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXI_TLM_MODE") != 1)
  {
    mp_impl->S00_AXI_tlm_aximm_read_socket->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_impl->S00_AXI_tlm_aximm_write_socket->bind(*(mp_S00_AXI_transactor->wr_socket));
  
  }
  else
  {
    S00_AXI_transactor_target_wr_socket_stub = new xtlm::xtlm_aximm_target_stub("wr_socket",0);
    S00_AXI_transactor_target_wr_socket_stub->bind(*(mp_S00_AXI_transactor->wr_socket));
    S00_AXI_transactor_target_rd_socket_stub = new xtlm::xtlm_aximm_target_stub("rd_socket",0);
    S00_AXI_transactor_target_rd_socket_stub->bind(*(mp_S00_AXI_transactor->rd_socket));
    mp_S00_AXI_transactor->disable_transactor();
  }

  // configure 'M00_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M00_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M00_AXIS_tlm_axis_socket->bind(*(mp_M00_AXIS_transactor->socket));
  
  }
  else
  {
    M00_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M00_AXIS_transactor_initiator_socket_stub->bind(*(mp_M00_AXIS_transactor->socket));
    mp_M00_AXIS_transactor->disable_transactor();
  }

  // configure 'M01_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M01_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M01_AXIS_tlm_axis_socket->bind(*(mp_M01_AXIS_transactor->socket));
  
  }
  else
  {
    M01_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M01_AXIS_transactor_initiator_socket_stub->bind(*(mp_M01_AXIS_transactor->socket));
    mp_M01_AXIS_transactor->disable_transactor();
  }

  // configure 'M02_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M02_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M02_AXIS_tlm_axis_socket->bind(*(mp_M02_AXIS_transactor->socket));
  
  }
  else
  {
    M02_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M02_AXIS_transactor_initiator_socket_stub->bind(*(mp_M02_AXIS_transactor->socket));
    mp_M02_AXIS_transactor->disable_transactor();
  }

  // configure 'M03_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M03_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M03_AXIS_tlm_axis_socket->bind(*(mp_M03_AXIS_transactor->socket));
  
  }
  else
  {
    M03_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M03_AXIS_transactor_initiator_socket_stub->bind(*(mp_M03_AXIS_transactor->socket));
    mp_M03_AXIS_transactor->disable_transactor();
  }

  // configure 'M04_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M04_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M04_AXIS_tlm_axis_socket->bind(*(mp_M04_AXIS_transactor->socket));
  
  }
  else
  {
    M04_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M04_AXIS_transactor_initiator_socket_stub->bind(*(mp_M04_AXIS_transactor->socket));
    mp_M04_AXIS_transactor->disable_transactor();
  }

  // configure 'M05_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M05_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M05_AXIS_tlm_axis_socket->bind(*(mp_M05_AXIS_transactor->socket));
  
  }
  else
  {
    M05_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M05_AXIS_transactor_initiator_socket_stub->bind(*(mp_M05_AXIS_transactor->socket));
    mp_M05_AXIS_transactor->disable_transactor();
  }

  // configure 'M06_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M06_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M06_AXIS_tlm_axis_socket->bind(*(mp_M06_AXIS_transactor->socket));
  
  }
  else
  {
    M06_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M06_AXIS_transactor_initiator_socket_stub->bind(*(mp_M06_AXIS_transactor->socket));
    mp_M06_AXIS_transactor->disable_transactor();
  }

  // configure 'M07_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M07_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M07_AXIS_tlm_axis_socket->bind(*(mp_M07_AXIS_transactor->socket));
  
  }
  else
  {
    M07_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M07_AXIS_transactor_initiator_socket_stub->bind(*(mp_M07_AXIS_transactor->socket));
    mp_M07_AXIS_transactor->disable_transactor();
  }

  // configure 'M08_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M08_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M08_AXIS_tlm_axis_socket->bind(*(mp_M08_AXIS_transactor->socket));
  
  }
  else
  {
    M08_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M08_AXIS_transactor_initiator_socket_stub->bind(*(mp_M08_AXIS_transactor->socket));
    mp_M08_AXIS_transactor->disable_transactor();
  }

  // configure 'M09_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M09_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M09_AXIS_tlm_axis_socket->bind(*(mp_M09_AXIS_transactor->socket));
  
  }
  else
  {
    M09_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M09_AXIS_transactor_initiator_socket_stub->bind(*(mp_M09_AXIS_transactor->socket));
    mp_M09_AXIS_transactor->disable_transactor();
  }

  // configure 'M10_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "M10_AXIS_TLM_MODE") != 1)
  {
    mp_impl->M10_AXIS_tlm_axis_socket->bind(*(mp_M10_AXIS_transactor->socket));
  
  }
  else
  {
    M10_AXIS_transactor_initiator_socket_stub = new xtlm::xtlm_axis_initiator_stub("socket",0);
    M10_AXIS_transactor_initiator_socket_stub->bind(*(mp_M10_AXIS_transactor->socket));
    mp_M10_AXIS_transactor->disable_transactor();
  }

  // configure 'S00_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S00_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S00_AXIS_tlm_axis_socket->bind(*(mp_S00_AXIS_transactor->socket));
  
  }
  else
  {
    S00_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S00_AXIS_transactor_target_socket_stub->bind(*(mp_S00_AXIS_transactor->socket));
    mp_S00_AXIS_transactor->disable_transactor();
  }

  // configure 'S01_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S01_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S01_AXIS_tlm_axis_socket->bind(*(mp_S01_AXIS_transactor->socket));
  
  }
  else
  {
    S01_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S01_AXIS_transactor_target_socket_stub->bind(*(mp_S01_AXIS_transactor->socket));
    mp_S01_AXIS_transactor->disable_transactor();
  }

  // configure 'S02_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S02_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S02_AXIS_tlm_axis_socket->bind(*(mp_S02_AXIS_transactor->socket));
  
  }
  else
  {
    S02_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S02_AXIS_transactor_target_socket_stub->bind(*(mp_S02_AXIS_transactor->socket));
    mp_S02_AXIS_transactor->disable_transactor();
  }

  // configure 'S03_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S03_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S03_AXIS_tlm_axis_socket->bind(*(mp_S03_AXIS_transactor->socket));
  
  }
  else
  {
    S03_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S03_AXIS_transactor_target_socket_stub->bind(*(mp_S03_AXIS_transactor->socket));
    mp_S03_AXIS_transactor->disable_transactor();
  }

  // configure 'S04_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S04_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S04_AXIS_tlm_axis_socket->bind(*(mp_S04_AXIS_transactor->socket));
  
  }
  else
  {
    S04_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S04_AXIS_transactor_target_socket_stub->bind(*(mp_S04_AXIS_transactor->socket));
    mp_S04_AXIS_transactor->disable_transactor();
  }

  // configure 'S05_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S05_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S05_AXIS_tlm_axis_socket->bind(*(mp_S05_AXIS_transactor->socket));
  
  }
  else
  {
    S05_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S05_AXIS_transactor_target_socket_stub->bind(*(mp_S05_AXIS_transactor->socket));
    mp_S05_AXIS_transactor->disable_transactor();
  }

  // configure 'S06_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S06_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S06_AXIS_tlm_axis_socket->bind(*(mp_S06_AXIS_transactor->socket));
  
  }
  else
  {
    S06_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S06_AXIS_transactor_target_socket_stub->bind(*(mp_S06_AXIS_transactor->socket));
    mp_S06_AXIS_transactor->disable_transactor();
  }

  // configure 'S07_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S07_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S07_AXIS_tlm_axis_socket->bind(*(mp_S07_AXIS_transactor->socket));
  
  }
  else
  {
    S07_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S07_AXIS_transactor_target_socket_stub->bind(*(mp_S07_AXIS_transactor->socket));
    mp_S07_AXIS_transactor->disable_transactor();
  }

  // configure 'S08_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S08_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S08_AXIS_tlm_axis_socket->bind(*(mp_S08_AXIS_transactor->socket));
  
  }
  else
  {
    S08_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S08_AXIS_transactor_target_socket_stub->bind(*(mp_S08_AXIS_transactor->socket));
    mp_S08_AXIS_transactor->disable_transactor();
  }

  // configure 'S09_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S09_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S09_AXIS_tlm_axis_socket->bind(*(mp_S09_AXIS_transactor->socket));
  
  }
  else
  {
    S09_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S09_AXIS_transactor_target_socket_stub->bind(*(mp_S09_AXIS_transactor->socket));
    mp_S09_AXIS_transactor->disable_transactor();
  }

  // configure 'S10_AXIS' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("integration_platform_ai_engine_0_0", "S10_AXIS_TLM_MODE") != 1)
  {
    mp_impl->S10_AXIS_tlm_axis_socket->bind(*(mp_S10_AXIS_transactor->socket));
  
  }
  else
  {
    S10_AXIS_transactor_target_socket_stub = new xtlm::xtlm_axis_target_stub("socket",0);
    S10_AXIS_transactor_target_socket_stub->bind(*(mp_S10_AXIS_transactor->socket));
    mp_S10_AXIS_transactor->disable_transactor();
  }

}

#endif // MTI_SYSTEMC




integration_platform_ai_engine_0_0::~integration_platform_ai_engine_0_0()
{
  delete mp_S00_AXI_transactor;
  delete mp_S00_AXI_awvalid_converter;
  delete mp_S00_AXI_awready_converter;
  delete mp_S00_AXI_wlast_converter;
  delete mp_S00_AXI_wvalid_converter;
  delete mp_S00_AXI_wready_converter;
  delete mp_S00_AXI_bvalid_converter;
  delete mp_S00_AXI_bready_converter;
  delete mp_S00_AXI_arvalid_converter;
  delete mp_S00_AXI_arready_converter;
  delete mp_S00_AXI_rlast_converter;
  delete mp_S00_AXI_rvalid_converter;
  delete mp_S00_AXI_rready_converter;

  delete mp_M00_AXIS_transactor;
  delete mp_M00_AXIS_tlast_converter;
  delete mp_M00_AXIS_tvalid_converter;
  delete mp_M00_AXIS_tready_converter;

  delete mp_M01_AXIS_transactor;
  delete mp_M01_AXIS_tlast_converter;
  delete mp_M01_AXIS_tvalid_converter;
  delete mp_M01_AXIS_tready_converter;

  delete mp_M02_AXIS_transactor;
  delete mp_M02_AXIS_tlast_converter;
  delete mp_M02_AXIS_tvalid_converter;
  delete mp_M02_AXIS_tready_converter;

  delete mp_M03_AXIS_transactor;
  delete mp_M03_AXIS_tlast_converter;
  delete mp_M03_AXIS_tvalid_converter;
  delete mp_M03_AXIS_tready_converter;

  delete mp_M04_AXIS_transactor;
  delete mp_M04_AXIS_tlast_converter;
  delete mp_M04_AXIS_tvalid_converter;
  delete mp_M04_AXIS_tready_converter;

  delete mp_M05_AXIS_transactor;
  delete mp_M05_AXIS_tlast_converter;
  delete mp_M05_AXIS_tvalid_converter;
  delete mp_M05_AXIS_tready_converter;

  delete mp_M06_AXIS_transactor;
  delete mp_M06_AXIS_tlast_converter;
  delete mp_M06_AXIS_tvalid_converter;
  delete mp_M06_AXIS_tready_converter;

  delete mp_M07_AXIS_transactor;
  delete mp_M07_AXIS_tlast_converter;
  delete mp_M07_AXIS_tvalid_converter;
  delete mp_M07_AXIS_tready_converter;

  delete mp_M08_AXIS_transactor;
  delete mp_M08_AXIS_tlast_converter;
  delete mp_M08_AXIS_tvalid_converter;
  delete mp_M08_AXIS_tready_converter;

  delete mp_M09_AXIS_transactor;
  delete mp_M09_AXIS_tlast_converter;
  delete mp_M09_AXIS_tvalid_converter;
  delete mp_M09_AXIS_tready_converter;

  delete mp_M10_AXIS_transactor;
  delete mp_M10_AXIS_tlast_converter;
  delete mp_M10_AXIS_tvalid_converter;
  delete mp_M10_AXIS_tready_converter;

  delete mp_S00_AXIS_transactor;
  delete mp_S00_AXIS_tlast_converter;
  delete mp_S00_AXIS_tvalid_converter;
  delete mp_S00_AXIS_tready_converter;

  delete mp_S01_AXIS_transactor;
  delete mp_S01_AXIS_tlast_converter;
  delete mp_S01_AXIS_tvalid_converter;
  delete mp_S01_AXIS_tready_converter;

  delete mp_S02_AXIS_transactor;
  delete mp_S02_AXIS_tlast_converter;
  delete mp_S02_AXIS_tvalid_converter;
  delete mp_S02_AXIS_tready_converter;

  delete mp_S03_AXIS_transactor;
  delete mp_S03_AXIS_tlast_converter;
  delete mp_S03_AXIS_tvalid_converter;
  delete mp_S03_AXIS_tready_converter;

  delete mp_S04_AXIS_transactor;
  delete mp_S04_AXIS_tlast_converter;
  delete mp_S04_AXIS_tvalid_converter;
  delete mp_S04_AXIS_tready_converter;

  delete mp_S05_AXIS_transactor;
  delete mp_S05_AXIS_tlast_converter;
  delete mp_S05_AXIS_tvalid_converter;
  delete mp_S05_AXIS_tready_converter;

  delete mp_S06_AXIS_transactor;
  delete mp_S06_AXIS_tlast_converter;
  delete mp_S06_AXIS_tvalid_converter;
  delete mp_S06_AXIS_tready_converter;

  delete mp_S07_AXIS_transactor;
  delete mp_S07_AXIS_tlast_converter;
  delete mp_S07_AXIS_tvalid_converter;
  delete mp_S07_AXIS_tready_converter;

  delete mp_S08_AXIS_transactor;
  delete mp_S08_AXIS_tlast_converter;
  delete mp_S08_AXIS_tvalid_converter;
  delete mp_S08_AXIS_tready_converter;

  delete mp_S09_AXIS_transactor;
  delete mp_S09_AXIS_tlast_converter;
  delete mp_S09_AXIS_tvalid_converter;
  delete mp_S09_AXIS_tready_converter;

  delete mp_S10_AXIS_transactor;
  delete mp_S10_AXIS_tlast_converter;
  delete mp_S10_AXIS_tvalid_converter;
  delete mp_S10_AXIS_tready_converter;

}

#ifdef MTI_SYSTEMC
SC_MODULE_EXPORT(integration_platform_ai_engine_0_0);
#endif

#ifdef XM_SYSTEMC
XMSC_MODULE_EXPORT(integration_platform_ai_engine_0_0);
#endif

#ifdef RIVIERA
SC_MODULE_EXPORT(integration_platform_ai_engine_0_0);
SC_REGISTER_BV(128);
#endif

