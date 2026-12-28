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


// IP VLNV: xilinx.com:hls:range_fft_kernel:1.0
// IP Revision: 2114935591

`timescale 1ns/1ps

(* IP_DEFINITION_SOURCE = "HLS" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module integration_platform_range_fft_kernel_1_0 (
  s_axi_control_ARADDR,
  s_axi_control_ARREADY,
  s_axi_control_ARVALID,
  s_axi_control_AWADDR,
  s_axi_control_AWREADY,
  s_axi_control_AWVALID,
  s_axi_control_BREADY,
  s_axi_control_BRESP,
  s_axi_control_BVALID,
  s_axi_control_RDATA,
  s_axi_control_RREADY,
  s_axi_control_RRESP,
  s_axi_control_RVALID,
  s_axi_control_WDATA,
  s_axi_control_WREADY,
  s_axi_control_WSTRB,
  s_axi_control_WVALID,
  ap_clk,
  ap_rst_n,
  interrupt,
  in_beat_00_TDATA,
  in_beat_00_TREADY,
  in_beat_00_TVALID,
  in_beat_01_TDATA,
  in_beat_01_TREADY,
  in_beat_01_TVALID,
  in_beat_02_TDATA,
  in_beat_02_TREADY,
  in_beat_02_TVALID,
  out_fft_00_TDATA,
  out_fft_00_TREADY,
  out_fft_00_TVALID,
  out_fft_01_TDATA,
  out_fft_01_TREADY,
  out_fft_01_TVALID,
  out_fft_02_TDATA,
  out_fft_02_TREADY,
  out_fft_02_TVALID,
  in_fft_00_TDATA,
  in_fft_00_TREADY,
  in_fft_00_TVALID,
  in_fft_01_TDATA,
  in_fft_01_TREADY,
  in_fft_01_TVALID,
  in_fft_02_TDATA,
  in_fft_02_TREADY,
  in_fft_02_TVALID,
  out_00_TDATA,
  out_00_TREADY,
  out_00_TVALID,
  out_01_TDATA,
  out_01_TREADY,
  out_01_TVALID,
  out_02_TDATA,
  out_02_TREADY,
  out_02_TVALID,
  out_03_TDATA,
  out_03_TREADY,
  out_03_TVALID,
  out_04_TDATA,
  out_04_TREADY,
  out_04_TVALID,
  out_05_TDATA,
  out_05_TREADY,
  out_05_TVALID
);

(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARADDR" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_control, ADDR_WIDTH 4, DATA_WIDTH 32, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, FREQ_HZ 300000000, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN vss_aclk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RU\
SER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
input wire [3 : 0] s_axi_control_ARADDR;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARREADY" *)
output wire s_axi_control_ARREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARVALID" *)
input wire s_axi_control_ARVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWADDR" *)
input wire [3 : 0] s_axi_control_AWADDR;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWREADY" *)
output wire s_axi_control_AWREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWVALID" *)
input wire s_axi_control_AWVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BREADY" *)
input wire s_axi_control_BREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BRESP" *)
output wire [1 : 0] s_axi_control_BRESP;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BVALID" *)
output wire s_axi_control_BVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RDATA" *)
output wire [31 : 0] s_axi_control_RDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RREADY" *)
input wire s_axi_control_RREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RRESP" *)
output wire [1 : 0] s_axi_control_RRESP;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RVALID" *)
output wire s_axi_control_RVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WDATA" *)
input wire [31 : 0] s_axi_control_WDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WREADY" *)
output wire s_axi_control_WREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WSTRB" *)
input wire [3 : 0] s_axi_control_WSTRB;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WVALID" *)
input wire s_axi_control_WVALID;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF s_axi_control:in_beat_00:in_beat_01:in_beat_02:out_fft_00:out_fft_01:out_fft_02:in_fft_00:in_fft_01:in_fft_02:out_00:out_01:out_02:out_03:out_04:out_05, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 300000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN vss_aclk, INSERT_VIP 0" *)
input wire ap_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
input wire ap_rst_n;
(* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 interrupt INTERRUPT" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interrupt, SENSITIVITY LEVEL_HIGH, PortWidth 1" *)
output wire interrupt;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_00 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_beat_00, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [31 : 0] in_beat_00_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_00 TREADY" *)
output wire in_beat_00_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_00 TVALID" *)
input wire in_beat_00_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_01 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_beat_01, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [31 : 0] in_beat_01_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_01 TREADY" *)
output wire in_beat_01_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_01 TVALID" *)
input wire in_beat_01_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_02 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_beat_02, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [31 : 0] in_beat_02_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_02 TREADY" *)
output wire in_beat_02_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_beat_02 TVALID" *)
input wire in_beat_02_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_00 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_fft_00, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [127 : 0] out_fft_00_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_00 TREADY" *)
input wire out_fft_00_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_00 TVALID" *)
output wire out_fft_00_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_01 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_fft_01, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [127 : 0] out_fft_01_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_01 TREADY" *)
input wire out_fft_01_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_01 TVALID" *)
output wire out_fft_01_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_02 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_fft_02, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [127 : 0] out_fft_02_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_02 TREADY" *)
input wire out_fft_02_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_fft_02 TVALID" *)
output wire out_fft_02_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_00 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_fft_00, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [127 : 0] in_fft_00_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_00 TREADY" *)
output wire in_fft_00_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_00 TVALID" *)
input wire in_fft_00_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_01 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_fft_01, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [127 : 0] in_fft_01_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_01 TREADY" *)
output wire in_fft_01_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_01 TVALID" *)
input wire in_fft_01_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_02 TDATA" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_fft_02, TUSER_WIDTH 0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
input wire [127 : 0] in_fft_02_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_02 TREADY" *)
output wire in_fft_02_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_fft_02 TVALID" *)
input wire in_fft_02_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_00 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_00, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_00_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_00 TREADY" *)
input wire out_00_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_00 TVALID" *)
output wire out_00_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_01 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_01, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_01_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_01 TREADY" *)
input wire out_01_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_01 TVALID" *)
output wire out_01_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_02 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_02, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_02_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_02 TREADY" *)
input wire out_02_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_02 TVALID" *)
output wire out_02_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_03 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_03, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_03_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_03 TREADY" *)
input wire out_03_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_03 TVALID" *)
output wire out_03_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_04 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_04, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_04_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_04 TREADY" *)
input wire out_04_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_04 TVALID" *)
output wire out_04_TVALID;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_05 TDATA" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_05, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 300000000, PHASE 0.0, CLK_DOMAIN vss_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
output wire [31 : 0] out_05_TDATA;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_05 TREADY" *)
input wire out_05_TREADY;
(* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_05 TVALID" *)
output wire out_05_TVALID;

(* SDX_KERNEL = "true" *)
(* SDX_KERNEL_TYPE = "hls" *)
(* SDX_KERNEL_SIM_INST = "" *)
  range_fft_kernel #(
    .C_S_AXI_CONTROL_ADDR_WIDTH(4),
    .C_S_AXI_CONTROL_DATA_WIDTH(32)
  ) inst (
    .s_axi_control_ARADDR(s_axi_control_ARADDR),
    .s_axi_control_ARREADY(s_axi_control_ARREADY),
    .s_axi_control_ARVALID(s_axi_control_ARVALID),
    .s_axi_control_AWADDR(s_axi_control_AWADDR),
    .s_axi_control_AWREADY(s_axi_control_AWREADY),
    .s_axi_control_AWVALID(s_axi_control_AWVALID),
    .s_axi_control_BREADY(s_axi_control_BREADY),
    .s_axi_control_BRESP(s_axi_control_BRESP),
    .s_axi_control_BVALID(s_axi_control_BVALID),
    .s_axi_control_RDATA(s_axi_control_RDATA),
    .s_axi_control_RREADY(s_axi_control_RREADY),
    .s_axi_control_RRESP(s_axi_control_RRESP),
    .s_axi_control_RVALID(s_axi_control_RVALID),
    .s_axi_control_WDATA(s_axi_control_WDATA),
    .s_axi_control_WREADY(s_axi_control_WREADY),
    .s_axi_control_WSTRB(s_axi_control_WSTRB),
    .s_axi_control_WVALID(s_axi_control_WVALID),
    .ap_clk(ap_clk),
    .ap_rst_n(ap_rst_n),
    .interrupt(interrupt),
    .in_beat_00_TDATA(in_beat_00_TDATA),
    .in_beat_00_TREADY(in_beat_00_TREADY),
    .in_beat_00_TVALID(in_beat_00_TVALID),
    .in_beat_01_TDATA(in_beat_01_TDATA),
    .in_beat_01_TREADY(in_beat_01_TREADY),
    .in_beat_01_TVALID(in_beat_01_TVALID),
    .in_beat_02_TDATA(in_beat_02_TDATA),
    .in_beat_02_TREADY(in_beat_02_TREADY),
    .in_beat_02_TVALID(in_beat_02_TVALID),
    .out_fft_00_TDATA(out_fft_00_TDATA),
    .out_fft_00_TREADY(out_fft_00_TREADY),
    .out_fft_00_TVALID(out_fft_00_TVALID),
    .out_fft_01_TDATA(out_fft_01_TDATA),
    .out_fft_01_TREADY(out_fft_01_TREADY),
    .out_fft_01_TVALID(out_fft_01_TVALID),
    .out_fft_02_TDATA(out_fft_02_TDATA),
    .out_fft_02_TREADY(out_fft_02_TREADY),
    .out_fft_02_TVALID(out_fft_02_TVALID),
    .in_fft_00_TDATA(in_fft_00_TDATA),
    .in_fft_00_TREADY(in_fft_00_TREADY),
    .in_fft_00_TVALID(in_fft_00_TVALID),
    .in_fft_01_TDATA(in_fft_01_TDATA),
    .in_fft_01_TREADY(in_fft_01_TREADY),
    .in_fft_01_TVALID(in_fft_01_TVALID),
    .in_fft_02_TDATA(in_fft_02_TDATA),
    .in_fft_02_TREADY(in_fft_02_TREADY),
    .in_fft_02_TVALID(in_fft_02_TVALID),
    .out_00_TDATA(out_00_TDATA),
    .out_00_TREADY(out_00_TREADY),
    .out_00_TVALID(out_00_TVALID),
    .out_01_TDATA(out_01_TDATA),
    .out_01_TREADY(out_01_TREADY),
    .out_01_TVALID(out_01_TVALID),
    .out_02_TDATA(out_02_TDATA),
    .out_02_TREADY(out_02_TREADY),
    .out_02_TVALID(out_02_TVALID),
    .out_03_TDATA(out_03_TDATA),
    .out_03_TREADY(out_03_TREADY),
    .out_03_TVALID(out_03_TVALID),
    .out_04_TDATA(out_04_TDATA),
    .out_04_TREADY(out_04_TREADY),
    .out_04_TVALID(out_04_TVALID),
    .out_05_TDATA(out_05_TDATA),
    .out_05_TREADY(out_05_TREADY),
    .out_05_TVALID(out_05_TVALID)
  );
endmodule
