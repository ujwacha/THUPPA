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


//------------------------------------------------------------------------------------
// Filename:    integration_platform_ai_engine_0_0_stub.sv
// Description: This HDL file is intended to be used with following simulators only:
//
//   Vivado Simulator (XSim)
//   Cadence Xcelium Simulator
//
//------------------------------------------------------------------------------------
`timescale 1ps/1ps

`ifdef XILINX_SIMULATOR

`ifndef XILINX_SIMULATOR_BITASBOOL
`define XILINX_SIMULATOR_BITASBOOL
typedef bit bit_as_bool;
`endif

(* SC_MODULE_EXPORT *)
module integration_platform_ai_engine_0_0 (
  input bit [15 : 0] S00_AXI_awid,
  input bit [63 : 0] S00_AXI_awaddr,
  input bit [7 : 0] S00_AXI_awlen,
  input bit [2 : 0] S00_AXI_awsize,
  input bit [1 : 0] S00_AXI_awburst,
  input bit_as_bool S00_AXI_awlock,
  input bit [3 : 0] S00_AXI_awcache,
  input bit [2 : 0] S00_AXI_awprot,
  input bit [3 : 0] S00_AXI_awregion,
  input bit [3 : 0] S00_AXI_awqos,
  input bit [0 : 0] S00_AXI_awvalid,
  output bit [0 : 0] S00_AXI_awready,
  input bit [127 : 0] S00_AXI_wdata,
  input bit [15 : 0] S00_AXI_wstrb,
  input bit [0 : 0] S00_AXI_wlast,
  input bit [16 : 0] S00_AXI_wuser,
  input bit [0 : 0] S00_AXI_wvalid,
  output bit [0 : 0] S00_AXI_wready,
  output bit [15 : 0] S00_AXI_bid,
  output bit [1 : 0] S00_AXI_bresp,
  output bit [0 : 0] S00_AXI_bvalid,
  input bit [0 : 0] S00_AXI_bready,
  input bit [15 : 0] S00_AXI_arid,
  input bit [63 : 0] S00_AXI_araddr,
  input bit [7 : 0] S00_AXI_arlen,
  input bit [2 : 0] S00_AXI_arsize,
  input bit [1 : 0] S00_AXI_arburst,
  input bit_as_bool S00_AXI_arlock,
  input bit [3 : 0] S00_AXI_arcache,
  input bit [2 : 0] S00_AXI_arprot,
  input bit [3 : 0] S00_AXI_arregion,
  input bit [3 : 0] S00_AXI_arqos,
  input bit [0 : 0] S00_AXI_arvalid,
  output bit [0 : 0] S00_AXI_arready,
  output bit [15 : 0] S00_AXI_rid,
  output bit [127 : 0] S00_AXI_rdata,
  output bit [1 : 0] S00_AXI_rresp,
  output bit [0 : 0] S00_AXI_rlast,
  output bit [16 : 0] S00_AXI_ruser,
  output bit [0 : 0] S00_AXI_rvalid,
  input bit [0 : 0] S00_AXI_rready,
  output bit_as_bool s00_axi_aclk,
  output bit [127 : 0] M00_AXIS_tdata,
  output bit [15 : 0] M00_AXIS_tkeep,
  output bit [0 : 0] M00_AXIS_tlast,
  output bit [0 : 0] M00_AXIS_tvalid,
  input bit [0 : 0] M00_AXIS_tready,
  output bit [127 : 0] M01_AXIS_tdata,
  output bit [15 : 0] M01_AXIS_tkeep,
  output bit [0 : 0] M01_AXIS_tlast,
  output bit [0 : 0] M01_AXIS_tvalid,
  input bit [0 : 0] M01_AXIS_tready,
  output bit [127 : 0] M02_AXIS_tdata,
  output bit [15 : 0] M02_AXIS_tkeep,
  output bit [0 : 0] M02_AXIS_tlast,
  output bit [0 : 0] M02_AXIS_tvalid,
  input bit [0 : 0] M02_AXIS_tready,
  output bit [127 : 0] M03_AXIS_tdata,
  output bit [15 : 0] M03_AXIS_tkeep,
  output bit [0 : 0] M03_AXIS_tlast,
  output bit [0 : 0] M03_AXIS_tvalid,
  input bit [0 : 0] M03_AXIS_tready,
  output bit [127 : 0] M04_AXIS_tdata,
  output bit [15 : 0] M04_AXIS_tkeep,
  output bit [0 : 0] M04_AXIS_tlast,
  output bit [0 : 0] M04_AXIS_tvalid,
  input bit [0 : 0] M04_AXIS_tready,
  output bit [127 : 0] M05_AXIS_tdata,
  output bit [15 : 0] M05_AXIS_tkeep,
  output bit [0 : 0] M05_AXIS_tlast,
  output bit [0 : 0] M05_AXIS_tvalid,
  input bit [0 : 0] M05_AXIS_tready,
  output bit [127 : 0] M06_AXIS_tdata,
  output bit [15 : 0] M06_AXIS_tkeep,
  output bit [0 : 0] M06_AXIS_tlast,
  output bit [0 : 0] M06_AXIS_tvalid,
  input bit [0 : 0] M06_AXIS_tready,
  output bit [127 : 0] M07_AXIS_tdata,
  output bit [15 : 0] M07_AXIS_tkeep,
  output bit [0 : 0] M07_AXIS_tlast,
  output bit [0 : 0] M07_AXIS_tvalid,
  input bit [0 : 0] M07_AXIS_tready,
  output bit [127 : 0] M08_AXIS_tdata,
  output bit [15 : 0] M08_AXIS_tkeep,
  output bit [0 : 0] M08_AXIS_tlast,
  output bit [0 : 0] M08_AXIS_tvalid,
  input bit [0 : 0] M08_AXIS_tready,
  output bit [127 : 0] M09_AXIS_tdata,
  output bit [15 : 0] M09_AXIS_tkeep,
  output bit [0 : 0] M09_AXIS_tlast,
  output bit [0 : 0] M09_AXIS_tvalid,
  input bit [0 : 0] M09_AXIS_tready,
  output bit [127 : 0] M10_AXIS_tdata,
  output bit [15 : 0] M10_AXIS_tkeep,
  output bit [0 : 0] M10_AXIS_tlast,
  output bit [0 : 0] M10_AXIS_tvalid,
  input bit [0 : 0] M10_AXIS_tready,
  input bit [127 : 0] S00_AXIS_tdata,
  input bit [0 : 0] S00_AXIS_tlast,
  input bit [0 : 0] S00_AXIS_tvalid,
  output bit [0 : 0] S00_AXIS_tready,
  input bit [127 : 0] S01_AXIS_tdata,
  input bit [0 : 0] S01_AXIS_tlast,
  input bit [0 : 0] S01_AXIS_tvalid,
  output bit [0 : 0] S01_AXIS_tready,
  input bit [127 : 0] S02_AXIS_tdata,
  input bit [0 : 0] S02_AXIS_tlast,
  input bit [0 : 0] S02_AXIS_tvalid,
  output bit [0 : 0] S02_AXIS_tready,
  input bit [127 : 0] S03_AXIS_tdata,
  input bit [0 : 0] S03_AXIS_tlast,
  input bit [0 : 0] S03_AXIS_tvalid,
  output bit [0 : 0] S03_AXIS_tready,
  input bit [127 : 0] S04_AXIS_tdata,
  input bit [0 : 0] S04_AXIS_tlast,
  input bit [0 : 0] S04_AXIS_tvalid,
  output bit [0 : 0] S04_AXIS_tready,
  input bit [127 : 0] S05_AXIS_tdata,
  input bit [0 : 0] S05_AXIS_tlast,
  input bit [0 : 0] S05_AXIS_tvalid,
  output bit [0 : 0] S05_AXIS_tready,
  input bit [127 : 0] S06_AXIS_tdata,
  input bit [0 : 0] S06_AXIS_tlast,
  input bit [0 : 0] S06_AXIS_tvalid,
  output bit [0 : 0] S06_AXIS_tready,
  input bit [127 : 0] S07_AXIS_tdata,
  input bit [0 : 0] S07_AXIS_tlast,
  input bit [0 : 0] S07_AXIS_tvalid,
  output bit [0 : 0] S07_AXIS_tready,
  input bit [127 : 0] S08_AXIS_tdata,
  input bit [0 : 0] S08_AXIS_tlast,
  input bit [0 : 0] S08_AXIS_tvalid,
  output bit [0 : 0] S08_AXIS_tready,
  input bit [127 : 0] S09_AXIS_tdata,
  input bit [0 : 0] S09_AXIS_tlast,
  input bit [0 : 0] S09_AXIS_tvalid,
  output bit [0 : 0] S09_AXIS_tready,
  input bit [127 : 0] S10_AXIS_tdata,
  input bit [0 : 0] S10_AXIS_tlast,
  input bit [0 : 0] S10_AXIS_tvalid,
  output bit [0 : 0] S10_AXIS_tready,
  input bit_as_bool aclk0,
  input bit_as_bool aresetn0
);
endmodule
`endif

`ifdef XCELIUM
(* XMSC_MODULE_EXPORT *)
module integration_platform_ai_engine_0_0 (S00_AXI_awid,S00_AXI_awaddr,S00_AXI_awlen,S00_AXI_awsize,S00_AXI_awburst,S00_AXI_awlock,S00_AXI_awcache,S00_AXI_awprot,S00_AXI_awregion,S00_AXI_awqos,S00_AXI_awvalid,S00_AXI_awready,S00_AXI_wdata,S00_AXI_wstrb,S00_AXI_wlast,S00_AXI_wuser,S00_AXI_wvalid,S00_AXI_wready,S00_AXI_bid,S00_AXI_bresp,S00_AXI_bvalid,S00_AXI_bready,S00_AXI_arid,S00_AXI_araddr,S00_AXI_arlen,S00_AXI_arsize,S00_AXI_arburst,S00_AXI_arlock,S00_AXI_arcache,S00_AXI_arprot,S00_AXI_arregion,S00_AXI_arqos,S00_AXI_arvalid,S00_AXI_arready,S00_AXI_rid,S00_AXI_rdata,S00_AXI_rresp,S00_AXI_rlast,S00_AXI_ruser,S00_AXI_rvalid,S00_AXI_rready,s00_axi_aclk,M00_AXIS_tdata,M00_AXIS_tkeep,M00_AXIS_tlast,M00_AXIS_tvalid,M00_AXIS_tready,M01_AXIS_tdata,M01_AXIS_tkeep,M01_AXIS_tlast,M01_AXIS_tvalid,M01_AXIS_tready,M02_AXIS_tdata,M02_AXIS_tkeep,M02_AXIS_tlast,M02_AXIS_tvalid,M02_AXIS_tready,M03_AXIS_tdata,M03_AXIS_tkeep,M03_AXIS_tlast,M03_AXIS_tvalid,M03_AXIS_tready,M04_AXIS_tdata,M04_AXIS_tkeep,M04_AXIS_tlast,M04_AXIS_tvalid,M04_AXIS_tready,M05_AXIS_tdata,M05_AXIS_tkeep,M05_AXIS_tlast,M05_AXIS_tvalid,M05_AXIS_tready,M06_AXIS_tdata,M06_AXIS_tkeep,M06_AXIS_tlast,M06_AXIS_tvalid,M06_AXIS_tready,M07_AXIS_tdata,M07_AXIS_tkeep,M07_AXIS_tlast,M07_AXIS_tvalid,M07_AXIS_tready,M08_AXIS_tdata,M08_AXIS_tkeep,M08_AXIS_tlast,M08_AXIS_tvalid,M08_AXIS_tready,M09_AXIS_tdata,M09_AXIS_tkeep,M09_AXIS_tlast,M09_AXIS_tvalid,M09_AXIS_tready,M10_AXIS_tdata,M10_AXIS_tkeep,M10_AXIS_tlast,M10_AXIS_tvalid,M10_AXIS_tready,S00_AXIS_tdata,S00_AXIS_tlast,S00_AXIS_tvalid,S00_AXIS_tready,S01_AXIS_tdata,S01_AXIS_tlast,S01_AXIS_tvalid,S01_AXIS_tready,S02_AXIS_tdata,S02_AXIS_tlast,S02_AXIS_tvalid,S02_AXIS_tready,S03_AXIS_tdata,S03_AXIS_tlast,S03_AXIS_tvalid,S03_AXIS_tready,S04_AXIS_tdata,S04_AXIS_tlast,S04_AXIS_tvalid,S04_AXIS_tready,S05_AXIS_tdata,S05_AXIS_tlast,S05_AXIS_tvalid,S05_AXIS_tready,S06_AXIS_tdata,S06_AXIS_tlast,S06_AXIS_tvalid,S06_AXIS_tready,S07_AXIS_tdata,S07_AXIS_tlast,S07_AXIS_tvalid,S07_AXIS_tready,S08_AXIS_tdata,S08_AXIS_tlast,S08_AXIS_tvalid,S08_AXIS_tready,S09_AXIS_tdata,S09_AXIS_tlast,S09_AXIS_tvalid,S09_AXIS_tready,S10_AXIS_tdata,S10_AXIS_tlast,S10_AXIS_tvalid,S10_AXIS_tready,aclk0,aresetn0)
(* integer foreign = "SystemC";
*);
  input bit [15 : 0] S00_AXI_awid;
  input bit [63 : 0] S00_AXI_awaddr;
  input bit [7 : 0] S00_AXI_awlen;
  input bit [2 : 0] S00_AXI_awsize;
  input bit [1 : 0] S00_AXI_awburst;
  input bit S00_AXI_awlock;
  input bit [3 : 0] S00_AXI_awcache;
  input bit [2 : 0] S00_AXI_awprot;
  input bit [3 : 0] S00_AXI_awregion;
  input bit [3 : 0] S00_AXI_awqos;
  input bit [0 : 0] S00_AXI_awvalid;
  output wire [0 : 0] S00_AXI_awready;
  input bit [127 : 0] S00_AXI_wdata;
  input bit [15 : 0] S00_AXI_wstrb;
  input bit [0 : 0] S00_AXI_wlast;
  input bit [16 : 0] S00_AXI_wuser;
  input bit [0 : 0] S00_AXI_wvalid;
  output wire [0 : 0] S00_AXI_wready;
  output wire [15 : 0] S00_AXI_bid;
  output wire [1 : 0] S00_AXI_bresp;
  output wire [0 : 0] S00_AXI_bvalid;
  input bit [0 : 0] S00_AXI_bready;
  input bit [15 : 0] S00_AXI_arid;
  input bit [63 : 0] S00_AXI_araddr;
  input bit [7 : 0] S00_AXI_arlen;
  input bit [2 : 0] S00_AXI_arsize;
  input bit [1 : 0] S00_AXI_arburst;
  input bit S00_AXI_arlock;
  input bit [3 : 0] S00_AXI_arcache;
  input bit [2 : 0] S00_AXI_arprot;
  input bit [3 : 0] S00_AXI_arregion;
  input bit [3 : 0] S00_AXI_arqos;
  input bit [0 : 0] S00_AXI_arvalid;
  output wire [0 : 0] S00_AXI_arready;
  output wire [15 : 0] S00_AXI_rid;
  output wire [127 : 0] S00_AXI_rdata;
  output wire [1 : 0] S00_AXI_rresp;
  output wire [0 : 0] S00_AXI_rlast;
  output wire [16 : 0] S00_AXI_ruser;
  output wire [0 : 0] S00_AXI_rvalid;
  input bit [0 : 0] S00_AXI_rready;
  output wire s00_axi_aclk;
  output wire [127 : 0] M00_AXIS_tdata;
  output wire [15 : 0] M00_AXIS_tkeep;
  output wire [0 : 0] M00_AXIS_tlast;
  output wire [0 : 0] M00_AXIS_tvalid;
  input bit [0 : 0] M00_AXIS_tready;
  output wire [127 : 0] M01_AXIS_tdata;
  output wire [15 : 0] M01_AXIS_tkeep;
  output wire [0 : 0] M01_AXIS_tlast;
  output wire [0 : 0] M01_AXIS_tvalid;
  input bit [0 : 0] M01_AXIS_tready;
  output wire [127 : 0] M02_AXIS_tdata;
  output wire [15 : 0] M02_AXIS_tkeep;
  output wire [0 : 0] M02_AXIS_tlast;
  output wire [0 : 0] M02_AXIS_tvalid;
  input bit [0 : 0] M02_AXIS_tready;
  output wire [127 : 0] M03_AXIS_tdata;
  output wire [15 : 0] M03_AXIS_tkeep;
  output wire [0 : 0] M03_AXIS_tlast;
  output wire [0 : 0] M03_AXIS_tvalid;
  input bit [0 : 0] M03_AXIS_tready;
  output wire [127 : 0] M04_AXIS_tdata;
  output wire [15 : 0] M04_AXIS_tkeep;
  output wire [0 : 0] M04_AXIS_tlast;
  output wire [0 : 0] M04_AXIS_tvalid;
  input bit [0 : 0] M04_AXIS_tready;
  output wire [127 : 0] M05_AXIS_tdata;
  output wire [15 : 0] M05_AXIS_tkeep;
  output wire [0 : 0] M05_AXIS_tlast;
  output wire [0 : 0] M05_AXIS_tvalid;
  input bit [0 : 0] M05_AXIS_tready;
  output wire [127 : 0] M06_AXIS_tdata;
  output wire [15 : 0] M06_AXIS_tkeep;
  output wire [0 : 0] M06_AXIS_tlast;
  output wire [0 : 0] M06_AXIS_tvalid;
  input bit [0 : 0] M06_AXIS_tready;
  output wire [127 : 0] M07_AXIS_tdata;
  output wire [15 : 0] M07_AXIS_tkeep;
  output wire [0 : 0] M07_AXIS_tlast;
  output wire [0 : 0] M07_AXIS_tvalid;
  input bit [0 : 0] M07_AXIS_tready;
  output wire [127 : 0] M08_AXIS_tdata;
  output wire [15 : 0] M08_AXIS_tkeep;
  output wire [0 : 0] M08_AXIS_tlast;
  output wire [0 : 0] M08_AXIS_tvalid;
  input bit [0 : 0] M08_AXIS_tready;
  output wire [127 : 0] M09_AXIS_tdata;
  output wire [15 : 0] M09_AXIS_tkeep;
  output wire [0 : 0] M09_AXIS_tlast;
  output wire [0 : 0] M09_AXIS_tvalid;
  input bit [0 : 0] M09_AXIS_tready;
  output wire [127 : 0] M10_AXIS_tdata;
  output wire [15 : 0] M10_AXIS_tkeep;
  output wire [0 : 0] M10_AXIS_tlast;
  output wire [0 : 0] M10_AXIS_tvalid;
  input bit [0 : 0] M10_AXIS_tready;
  input bit [127 : 0] S00_AXIS_tdata;
  input bit [0 : 0] S00_AXIS_tlast;
  input bit [0 : 0] S00_AXIS_tvalid;
  output wire [0 : 0] S00_AXIS_tready;
  input bit [127 : 0] S01_AXIS_tdata;
  input bit [0 : 0] S01_AXIS_tlast;
  input bit [0 : 0] S01_AXIS_tvalid;
  output wire [0 : 0] S01_AXIS_tready;
  input bit [127 : 0] S02_AXIS_tdata;
  input bit [0 : 0] S02_AXIS_tlast;
  input bit [0 : 0] S02_AXIS_tvalid;
  output wire [0 : 0] S02_AXIS_tready;
  input bit [127 : 0] S03_AXIS_tdata;
  input bit [0 : 0] S03_AXIS_tlast;
  input bit [0 : 0] S03_AXIS_tvalid;
  output wire [0 : 0] S03_AXIS_tready;
  input bit [127 : 0] S04_AXIS_tdata;
  input bit [0 : 0] S04_AXIS_tlast;
  input bit [0 : 0] S04_AXIS_tvalid;
  output wire [0 : 0] S04_AXIS_tready;
  input bit [127 : 0] S05_AXIS_tdata;
  input bit [0 : 0] S05_AXIS_tlast;
  input bit [0 : 0] S05_AXIS_tvalid;
  output wire [0 : 0] S05_AXIS_tready;
  input bit [127 : 0] S06_AXIS_tdata;
  input bit [0 : 0] S06_AXIS_tlast;
  input bit [0 : 0] S06_AXIS_tvalid;
  output wire [0 : 0] S06_AXIS_tready;
  input bit [127 : 0] S07_AXIS_tdata;
  input bit [0 : 0] S07_AXIS_tlast;
  input bit [0 : 0] S07_AXIS_tvalid;
  output wire [0 : 0] S07_AXIS_tready;
  input bit [127 : 0] S08_AXIS_tdata;
  input bit [0 : 0] S08_AXIS_tlast;
  input bit [0 : 0] S08_AXIS_tvalid;
  output wire [0 : 0] S08_AXIS_tready;
  input bit [127 : 0] S09_AXIS_tdata;
  input bit [0 : 0] S09_AXIS_tlast;
  input bit [0 : 0] S09_AXIS_tvalid;
  output wire [0 : 0] S09_AXIS_tready;
  input bit [127 : 0] S10_AXIS_tdata;
  input bit [0 : 0] S10_AXIS_tlast;
  input bit [0 : 0] S10_AXIS_tvalid;
  output wire [0 : 0] S10_AXIS_tready;
  input bit aclk0;
  input bit aresetn0;
endmodule
`endif
