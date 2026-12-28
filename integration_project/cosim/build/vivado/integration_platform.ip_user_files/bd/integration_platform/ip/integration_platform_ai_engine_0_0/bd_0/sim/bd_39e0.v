//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_39e0.bd
//Design : bd_39e0
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "bd_39e0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_39e0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "integration_platform_ai_engine_0_0.hwdef" *) 
module bd_39e0
   (M00_AXIS_tdata,
    M00_AXIS_tkeep,
    M00_AXIS_tlast,
    M00_AXIS_tready,
    M00_AXIS_tvalid,
    M01_AXIS_tdata,
    M01_AXIS_tkeep,
    M01_AXIS_tlast,
    M01_AXIS_tready,
    M01_AXIS_tvalid,
    M02_AXIS_tdata,
    M02_AXIS_tkeep,
    M02_AXIS_tlast,
    M02_AXIS_tready,
    M02_AXIS_tvalid,
    M03_AXIS_tdata,
    M03_AXIS_tkeep,
    M03_AXIS_tlast,
    M03_AXIS_tready,
    M03_AXIS_tvalid,
    M04_AXIS_tdata,
    M04_AXIS_tkeep,
    M04_AXIS_tlast,
    M04_AXIS_tready,
    M04_AXIS_tvalid,
    M05_AXIS_tdata,
    M05_AXIS_tkeep,
    M05_AXIS_tlast,
    M05_AXIS_tready,
    M05_AXIS_tvalid,
    M06_AXIS_tdata,
    M06_AXIS_tkeep,
    M06_AXIS_tlast,
    M06_AXIS_tready,
    M06_AXIS_tvalid,
    M07_AXIS_tdata,
    M07_AXIS_tkeep,
    M07_AXIS_tlast,
    M07_AXIS_tready,
    M07_AXIS_tvalid,
    M08_AXIS_tdata,
    M08_AXIS_tkeep,
    M08_AXIS_tlast,
    M08_AXIS_tready,
    M08_AXIS_tvalid,
    M09_AXIS_tdata,
    M09_AXIS_tkeep,
    M09_AXIS_tlast,
    M09_AXIS_tready,
    M09_AXIS_tvalid,
    M10_AXIS_tdata,
    M10_AXIS_tkeep,
    M10_AXIS_tlast,
    M10_AXIS_tready,
    M10_AXIS_tvalid,
    S00_AXIS_tdata,
    S00_AXIS_tlast,
    S00_AXIS_tready,
    S00_AXIS_tvalid,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arregion,
    S00_AXI_arsize,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awregion,
    S00_AXI_awsize,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_ruser,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wuser,
    S00_AXI_wvalid,
    S01_AXIS_tdata,
    S01_AXIS_tlast,
    S01_AXIS_tready,
    S01_AXIS_tvalid,
    S02_AXIS_tdata,
    S02_AXIS_tlast,
    S02_AXIS_tready,
    S02_AXIS_tvalid,
    S03_AXIS_tdata,
    S03_AXIS_tlast,
    S03_AXIS_tready,
    S03_AXIS_tvalid,
    S04_AXIS_tdata,
    S04_AXIS_tlast,
    S04_AXIS_tready,
    S04_AXIS_tvalid,
    S05_AXIS_tdata,
    S05_AXIS_tlast,
    S05_AXIS_tready,
    S05_AXIS_tvalid,
    S06_AXIS_tdata,
    S06_AXIS_tlast,
    S06_AXIS_tready,
    S06_AXIS_tvalid,
    S07_AXIS_tdata,
    S07_AXIS_tlast,
    S07_AXIS_tready,
    S07_AXIS_tvalid,
    S08_AXIS_tdata,
    S08_AXIS_tlast,
    S08_AXIS_tready,
    S08_AXIS_tvalid,
    S09_AXIS_tdata,
    S09_AXIS_tlast,
    S09_AXIS_tready,
    S09_AXIS_tvalid,
    S10_AXIS_tdata,
    S10_AXIS_tlast,
    S10_AXIS_tready,
    S10_AXIS_tvalid,
    aclk0,
    aresetn0,
    s00_axi_aclk);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M00_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TKEEP" *) output [15:0]M00_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TLAST" *) output [0:0]M00_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TREADY" *) input [0:0]M00_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TVALID" *) output [0:0]M00_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M01_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TKEEP" *) output [15:0]M01_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TLAST" *) output [0:0]M01_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TREADY" *) input [0:0]M01_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TVALID" *) output [0:0]M01_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M02_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M02_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M02_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M02_AXIS TKEEP" *) output [15:0]M02_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M02_AXIS TLAST" *) output [0:0]M02_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M02_AXIS TREADY" *) input [0:0]M02_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M02_AXIS TVALID" *) output [0:0]M02_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M03_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M03_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M03_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M03_AXIS TKEEP" *) output [15:0]M03_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M03_AXIS TLAST" *) output [0:0]M03_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M03_AXIS TREADY" *) input [0:0]M03_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M03_AXIS TVALID" *) output [0:0]M03_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M04_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M04_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M04_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M04_AXIS TKEEP" *) output [15:0]M04_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M04_AXIS TLAST" *) output [0:0]M04_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M04_AXIS TREADY" *) input [0:0]M04_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M04_AXIS TVALID" *) output [0:0]M04_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M05_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M05_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M05_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M05_AXIS TKEEP" *) output [15:0]M05_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M05_AXIS TLAST" *) output [0:0]M05_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M05_AXIS TREADY" *) input [0:0]M05_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M05_AXIS TVALID" *) output [0:0]M05_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M06_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M06_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M06_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M06_AXIS TKEEP" *) output [15:0]M06_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M06_AXIS TLAST" *) output [0:0]M06_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M06_AXIS TREADY" *) input [0:0]M06_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M06_AXIS TVALID" *) output [0:0]M06_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M07_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M07_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M07_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M07_AXIS TKEEP" *) output [15:0]M07_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M07_AXIS TLAST" *) output [0:0]M07_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M07_AXIS TREADY" *) input [0:0]M07_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M07_AXIS TVALID" *) output [0:0]M07_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M08_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M08_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M08_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M08_AXIS TKEEP" *) output [15:0]M08_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M08_AXIS TLAST" *) output [0:0]M08_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M08_AXIS TREADY" *) input [0:0]M08_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M08_AXIS TVALID" *) output [0:0]M08_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M09_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M09_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M09_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M09_AXIS TKEEP" *) output [15:0]M09_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M09_AXIS TLAST" *) output [0:0]M09_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M09_AXIS TREADY" *) input [0:0]M09_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M09_AXIS TVALID" *) output [0:0]M09_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M10_AXIS TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M10_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [127:0]M10_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M10_AXIS TKEEP" *) output [15:0]M10_AXIS_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M10_AXIS TLAST" *) output [0:0]M10_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M10_AXIS TREADY" *) input [0:0]M10_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M10_AXIS TVALID" *) output [0:0]M10_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S00_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TLAST" *) input [0:0]S00_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TREADY" *) output [0:0]S00_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TVALID" *) input [0:0]S00_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, ADDR_WIDTH 42, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CATEGORY NOC, CLK_DOMAIN bd_39e0_noc_ai_mm_0_0_s_axi_aclk, DATA_WIDTH 128, FREQ_HZ 1250000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 2, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY AIE, NUM_READ_OUTSTANDING 32, NUM_READ_THREADS 4, NUM_WRITE_OUTSTANDING 32, NUM_WRITE_THREADS 4, PHASE 0.0, PHYSICAL_CHANNEL NOC_NSU_TO_AIE, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17" *) input [63:0]S00_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST" *) input [1:0]S00_AXI_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE" *) input [3:0]S00_AXI_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARID" *) input [15:0]S00_AXI_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN" *) input [7:0]S00_AXI_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK" *) input S00_AXI_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]S00_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS" *) input [3:0]S00_AXI_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output [0:0]S00_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION" *) input [3:0]S00_AXI_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE" *) input [2:0]S00_AXI_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input [0:0]S00_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [63:0]S00_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST" *) input [1:0]S00_AXI_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE" *) input [3:0]S00_AXI_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWID" *) input [15:0]S00_AXI_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN" *) input [7:0]S00_AXI_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK" *) input S00_AXI_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]S00_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS" *) input [3:0]S00_AXI_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output [0:0]S00_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION" *) input [3:0]S00_AXI_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE" *) input [2:0]S00_AXI_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input [0:0]S00_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BID" *) output [15:0]S00_AXI_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input [0:0]S00_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]S00_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output [0:0]S00_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [127:0]S00_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RID" *) output [15:0]S00_AXI_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RLAST" *) output [0:0]S00_AXI_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input [0:0]S00_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]S00_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RUSER" *) output [16:0]S00_AXI_ruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output [0:0]S00_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [127:0]S00_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WLAST" *) input [0:0]S00_AXI_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output [0:0]S00_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [15:0]S00_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WUSER" *) input [16:0]S00_AXI_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input [0:0]S00_AXI_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S01_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S01_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TLAST" *) input [0:0]S01_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TREADY" *) output [0:0]S01_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TVALID" *) input [0:0]S01_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S02_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S02_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S02_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S02_AXIS TLAST" *) input [0:0]S02_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S02_AXIS TREADY" *) output [0:0]S02_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S02_AXIS TVALID" *) input [0:0]S02_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S03_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S03_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S03_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S03_AXIS TLAST" *) input [0:0]S03_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S03_AXIS TREADY" *) output [0:0]S03_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S03_AXIS TVALID" *) input [0:0]S03_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S04_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S04_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S04_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S04_AXIS TLAST" *) input [0:0]S04_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S04_AXIS TREADY" *) output [0:0]S04_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S04_AXIS TVALID" *) input [0:0]S04_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S05_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S05_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S05_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S05_AXIS TLAST" *) input [0:0]S05_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S05_AXIS TREADY" *) output [0:0]S05_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S05_AXIS TVALID" *) input [0:0]S05_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S06_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S06_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S06_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S06_AXIS TLAST" *) input [0:0]S06_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S06_AXIS TREADY" *) output [0:0]S06_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S06_AXIS TVALID" *) input [0:0]S06_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S07_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S07_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S07_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S07_AXIS TLAST" *) input [0:0]S07_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S07_AXIS TREADY" *) output [0:0]S07_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S07_AXIS TVALID" *) input [0:0]S07_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S08_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S08_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S08_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S08_AXIS TLAST" *) input [0:0]S08_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S08_AXIS TREADY" *) output [0:0]S08_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S08_AXIS TVALID" *) input [0:0]S08_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S09_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S09_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S09_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S09_AXIS TLAST" *) input [0:0]S09_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S09_AXIS TREADY" *) output [0:0]S09_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S09_AXIS TVALID" *) input [0:0]S09_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S10_AXIS TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S10_AXIS, CATEGORY PL, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, IS_REGISTERED true, LAYERED_METADATA undef, MY_CATEGORY AIE, PHASE 0.0, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [127:0]S10_AXIS_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S10_AXIS TLAST" *) input [0:0]S10_AXIS_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S10_AXIS TREADY" *) output [0:0]S10_AXIS_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S10_AXIS TVALID" *) input [0:0]S10_AXIS_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_BUSIF M00_AXIS:M01_AXIS:M02_AXIS:M03_AXIS:M04_AXIS:M05_AXIS:M06_AXIS:M07_AXIS:M08_AXIS:M09_AXIS:M10_AXIS:S00_AXIS:S01_AXIS:S02_AXIS:S03_AXIS:S04_AXIS:S05_AXIS:S06_AXIS:S07_AXIS:S08_AXIS:S09_AXIS:S10_AXIS, ASSOCIATED_RESET aresetn0, CLK_DOMAIN vss_aclk, FREQ_HZ 300000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S00_AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S00_AXI_ACLK, ASSOCIATED_BUSIF S00_AXI, CLK_DOMAIN bd_39e0_noc_ai_mm_0_0_s_axi_aclk, FREQ_HZ 1250000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL AIE_TO_NOC_NSU" *) output s00_axi_aclk;

  wire [127:0]M00_AXIS_tdata;
  wire [15:0]M00_AXIS_tkeep;
  wire \^M00_AXIS_tlast ;
  wire [0:0]M00_AXIS_tready;
  wire \^M00_AXIS_tvalid ;
  wire [127:0]M01_AXIS_tdata;
  wire [15:0]M01_AXIS_tkeep;
  wire \^M01_AXIS_tlast ;
  wire [0:0]M01_AXIS_tready;
  wire \^M01_AXIS_tvalid ;
  wire [127:0]M02_AXIS_tdata;
  wire [15:0]M02_AXIS_tkeep;
  wire \^M02_AXIS_tlast ;
  wire [0:0]M02_AXIS_tready;
  wire \^M02_AXIS_tvalid ;
  wire [127:0]M03_AXIS_tdata;
  wire [15:0]M03_AXIS_tkeep;
  wire \^M03_AXIS_tlast ;
  wire [0:0]M03_AXIS_tready;
  wire \^M03_AXIS_tvalid ;
  wire [127:0]M04_AXIS_tdata;
  wire [15:0]M04_AXIS_tkeep;
  wire \^M04_AXIS_tlast ;
  wire [0:0]M04_AXIS_tready;
  wire \^M04_AXIS_tvalid ;
  wire [127:0]M05_AXIS_tdata;
  wire [15:0]M05_AXIS_tkeep;
  wire \^M05_AXIS_tlast ;
  wire [0:0]M05_AXIS_tready;
  wire \^M05_AXIS_tvalid ;
  wire [127:0]M06_AXIS_tdata;
  wire [15:0]M06_AXIS_tkeep;
  wire \^M06_AXIS_tlast ;
  wire [0:0]M06_AXIS_tready;
  wire \^M06_AXIS_tvalid ;
  wire [127:0]M07_AXIS_tdata;
  wire [15:0]M07_AXIS_tkeep;
  wire \^M07_AXIS_tlast ;
  wire [0:0]M07_AXIS_tready;
  wire \^M07_AXIS_tvalid ;
  wire [127:0]M08_AXIS_tdata;
  wire [15:0]M08_AXIS_tkeep;
  wire \^M08_AXIS_tlast ;
  wire [0:0]M08_AXIS_tready;
  wire \^M08_AXIS_tvalid ;
  wire [127:0]M09_AXIS_tdata;
  wire [15:0]M09_AXIS_tkeep;
  wire \^M09_AXIS_tlast ;
  wire [0:0]M09_AXIS_tready;
  wire \^M09_AXIS_tvalid ;
  wire [127:0]M10_AXIS_tdata;
  wire [15:0]M10_AXIS_tkeep;
  wire \^M10_AXIS_tlast ;
  wire [0:0]M10_AXIS_tready;
  wire \^M10_AXIS_tvalid ;
  wire [127:0]S00_AXIS_tdata;
  wire [0:0]S00_AXIS_tlast;
  wire \^S00_AXIS_tready ;
  wire [0:0]S00_AXIS_tvalid;
  (* HARD_CONN = "true" *) wire [63:0]S00_AXI_araddr;
  (* HARD_CONN = "true" *) wire [1:0]S00_AXI_arburst;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_arcache;
  (* HARD_CONN = "true" *) wire [15:0]S00_AXI_arid;
  (* HARD_CONN = "true" *) wire [7:0]S00_AXI_arlen;
  (* HARD_CONN = "true" *) wire S00_AXI_arlock;
  (* HARD_CONN = "true" *) wire [2:0]S00_AXI_arprot;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_arqos;
  (* HARD_CONN = "true" *) wire \^S00_AXI_arready ;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_arregion;
  (* HARD_CONN = "true" *) wire [2:0]S00_AXI_arsize;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]S00_AXI_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]S00_AXI_awburst;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_awcache;
  (* HARD_CONN = "true" *) wire [15:0]S00_AXI_awid;
  (* HARD_CONN = "true" *) wire [7:0]S00_AXI_awlen;
  (* HARD_CONN = "true" *) wire S00_AXI_awlock;
  (* HARD_CONN = "true" *) wire [2:0]S00_AXI_awprot;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_awqos;
  (* HARD_CONN = "true" *) wire \^S00_AXI_awready ;
  (* HARD_CONN = "true" *) wire [3:0]S00_AXI_awregion;
  (* HARD_CONN = "true" *) wire [2:0]S00_AXI_awsize;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]S00_AXI_bid;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_bready;
  (* HARD_CONN = "true" *) wire [1:0]S00_AXI_bresp;
  (* HARD_CONN = "true" *) wire \^S00_AXI_bvalid ;
  (* HARD_CONN = "true" *) wire [127:0]S00_AXI_rdata;
  (* HARD_CONN = "true" *) wire [15:0]S00_AXI_rid;
  (* HARD_CONN = "true" *) wire \^S00_AXI_rlast ;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_rready;
  (* HARD_CONN = "true" *) wire [1:0]S00_AXI_rresp;
  (* HARD_CONN = "true" *) wire [16:0]S00_AXI_ruser;
  (* HARD_CONN = "true" *) wire \^S00_AXI_rvalid ;
  (* HARD_CONN = "true" *) wire [127:0]S00_AXI_wdata;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_wlast;
  (* HARD_CONN = "true" *) wire \^S00_AXI_wready ;
  (* HARD_CONN = "true" *) wire [15:0]S00_AXI_wstrb;
  (* HARD_CONN = "true" *) wire [16:0]S00_AXI_wuser;
  (* HARD_CONN = "true" *) wire [0:0]S00_AXI_wvalid;
  wire [127:0]S01_AXIS_tdata;
  wire [0:0]S01_AXIS_tlast;
  wire \^S01_AXIS_tready ;
  wire [0:0]S01_AXIS_tvalid;
  wire [127:0]S02_AXIS_tdata;
  wire [0:0]S02_AXIS_tlast;
  wire \^S02_AXIS_tready ;
  wire [0:0]S02_AXIS_tvalid;
  wire [127:0]S03_AXIS_tdata;
  wire [0:0]S03_AXIS_tlast;
  wire \^S03_AXIS_tready ;
  wire [0:0]S03_AXIS_tvalid;
  wire [127:0]S04_AXIS_tdata;
  wire [0:0]S04_AXIS_tlast;
  wire \^S04_AXIS_tready ;
  wire [0:0]S04_AXIS_tvalid;
  wire [127:0]S05_AXIS_tdata;
  wire [0:0]S05_AXIS_tlast;
  wire \^S05_AXIS_tready ;
  wire [0:0]S05_AXIS_tvalid;
  wire [127:0]S06_AXIS_tdata;
  wire [0:0]S06_AXIS_tlast;
  wire \^S06_AXIS_tready ;
  wire [0:0]S06_AXIS_tvalid;
  wire [127:0]S07_AXIS_tdata;
  wire [0:0]S07_AXIS_tlast;
  wire \^S07_AXIS_tready ;
  wire [0:0]S07_AXIS_tvalid;
  wire [127:0]S08_AXIS_tdata;
  wire [0:0]S08_AXIS_tlast;
  wire \^S08_AXIS_tready ;
  wire [0:0]S08_AXIS_tvalid;
  wire [127:0]S09_AXIS_tdata;
  wire [0:0]S09_AXIS_tlast;
  wire \^S09_AXIS_tready ;
  wire [0:0]S09_AXIS_tvalid;
  wire [127:0]S10_AXIS_tdata;
  wire [0:0]S10_AXIS_tlast;
  wire \^S10_AXIS_tready ;
  wire [0:0]S10_AXIS_tvalid;
  wire aclk0;
  wire aresetn0;
  (* HARD_CONN = "true" *) wire s00_axi_aclk;

  assign M00_AXIS_tlast[0] = \^M00_AXIS_tlast ;
  assign M00_AXIS_tvalid[0] = \^M00_AXIS_tvalid ;
  assign M01_AXIS_tlast[0] = \^M01_AXIS_tlast ;
  assign M01_AXIS_tvalid[0] = \^M01_AXIS_tvalid ;
  assign M02_AXIS_tlast[0] = \^M02_AXIS_tlast ;
  assign M02_AXIS_tvalid[0] = \^M02_AXIS_tvalid ;
  assign M03_AXIS_tlast[0] = \^M03_AXIS_tlast ;
  assign M03_AXIS_tvalid[0] = \^M03_AXIS_tvalid ;
  assign M04_AXIS_tlast[0] = \^M04_AXIS_tlast ;
  assign M04_AXIS_tvalid[0] = \^M04_AXIS_tvalid ;
  assign M05_AXIS_tlast[0] = \^M05_AXIS_tlast ;
  assign M05_AXIS_tvalid[0] = \^M05_AXIS_tvalid ;
  assign M06_AXIS_tlast[0] = \^M06_AXIS_tlast ;
  assign M06_AXIS_tvalid[0] = \^M06_AXIS_tvalid ;
  assign M07_AXIS_tlast[0] = \^M07_AXIS_tlast ;
  assign M07_AXIS_tvalid[0] = \^M07_AXIS_tvalid ;
  assign M08_AXIS_tlast[0] = \^M08_AXIS_tlast ;
  assign M08_AXIS_tvalid[0] = \^M08_AXIS_tvalid ;
  assign M09_AXIS_tlast[0] = \^M09_AXIS_tlast ;
  assign M09_AXIS_tvalid[0] = \^M09_AXIS_tvalid ;
  assign M10_AXIS_tlast[0] = \^M10_AXIS_tlast ;
  assign M10_AXIS_tvalid[0] = \^M10_AXIS_tvalid ;
  assign S00_AXIS_tready[0] = \^S00_AXIS_tready ;
  assign S00_AXI_arready[0] = \^S00_AXI_arready ;
  assign S00_AXI_awready[0] = \^S00_AXI_awready ;
  assign S00_AXI_bvalid[0] = \^S00_AXI_bvalid ;
  assign S00_AXI_rlast[0] = \^S00_AXI_rlast ;
  assign S00_AXI_rvalid[0] = \^S00_AXI_rvalid ;
  assign S00_AXI_wready[0] = \^S00_AXI_wready ;
  assign S01_AXIS_tready[0] = \^S01_AXIS_tready ;
  assign S02_AXIS_tready[0] = \^S02_AXIS_tready ;
  assign S03_AXIS_tready[0] = \^S03_AXIS_tready ;
  assign S04_AXIS_tready[0] = \^S04_AXIS_tready ;
  assign S05_AXIS_tready[0] = \^S05_AXIS_tready ;
  assign S06_AXIS_tready[0] = \^S06_AXIS_tready ;
  assign S07_AXIS_tready[0] = \^S07_AXIS_tready ;
  assign S08_AXIS_tready[0] = \^S08_AXIS_tready ;
  assign S09_AXIS_tready[0] = \^S09_AXIS_tready ;
  assign S10_AXIS_tready[0] = \^S10_AXIS_tready ;
  bd_39e0_ai_pl_ch_0_0 ai_pl_ch_0
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M00_AXIS_tdata),
        .m_axis_tkeep(M00_AXIS_tkeep),
        .m_axis_tlast(\^M00_AXIS_tlast ),
        .m_axis_tready(M00_AXIS_tready),
        .m_axis_tvalid(\^M00_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_1_0 ai_pl_ch_1
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M01_AXIS_tdata),
        .m_axis_tkeep(M01_AXIS_tkeep),
        .m_axis_tlast(\^M01_AXIS_tlast ),
        .m_axis_tready(M01_AXIS_tready),
        .m_axis_tvalid(\^M01_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_10_0 ai_pl_ch_10
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M10_AXIS_tdata),
        .m_axis_tkeep(M10_AXIS_tkeep),
        .m_axis_tlast(\^M10_AXIS_tlast ),
        .m_axis_tready(M10_AXIS_tready),
        .m_axis_tvalid(\^M10_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_2_0 ai_pl_ch_2
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M02_AXIS_tdata),
        .m_axis_tkeep(M02_AXIS_tkeep),
        .m_axis_tlast(\^M02_AXIS_tlast ),
        .m_axis_tready(M02_AXIS_tready),
        .m_axis_tvalid(\^M02_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_3_0 ai_pl_ch_3
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M03_AXIS_tdata),
        .m_axis_tkeep(M03_AXIS_tkeep),
        .m_axis_tlast(\^M03_AXIS_tlast ),
        .m_axis_tready(M03_AXIS_tready),
        .m_axis_tvalid(\^M03_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_4_0 ai_pl_ch_4
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M04_AXIS_tdata),
        .m_axis_tkeep(M04_AXIS_tkeep),
        .m_axis_tlast(\^M04_AXIS_tlast ),
        .m_axis_tready(M04_AXIS_tready),
        .m_axis_tvalid(\^M04_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_5_0 ai_pl_ch_5
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M05_AXIS_tdata),
        .m_axis_tkeep(M05_AXIS_tkeep),
        .m_axis_tlast(\^M05_AXIS_tlast ),
        .m_axis_tready(M05_AXIS_tready),
        .m_axis_tvalid(\^M05_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_6_0 ai_pl_ch_6
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M06_AXIS_tdata),
        .m_axis_tkeep(M06_AXIS_tkeep),
        .m_axis_tlast(\^M06_AXIS_tlast ),
        .m_axis_tready(M06_AXIS_tready),
        .m_axis_tvalid(\^M06_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_7_0 ai_pl_ch_7
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M07_AXIS_tdata),
        .m_axis_tkeep(M07_AXIS_tkeep),
        .m_axis_tlast(\^M07_AXIS_tlast ),
        .m_axis_tready(M07_AXIS_tready),
        .m_axis_tvalid(\^M07_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_8_0 ai_pl_ch_8
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M08_AXIS_tdata),
        .m_axis_tkeep(M08_AXIS_tkeep),
        .m_axis_tlast(\^M08_AXIS_tlast ),
        .m_axis_tready(M08_AXIS_tready),
        .m_axis_tvalid(\^M08_AXIS_tvalid ));
  bd_39e0_ai_pl_ch_9_0 ai_pl_ch_9
       (.from_aie({1'b0,1'b0}),
        .m_axis_aclk(aclk0),
        .m_axis_aresetn(aresetn0),
        .m_axis_tdata(M09_AXIS_tdata),
        .m_axis_tkeep(M09_AXIS_tkeep),
        .m_axis_tlast(\^M09_AXIS_tlast ),
        .m_axis_tready(M09_AXIS_tready),
        .m_axis_tvalid(\^M09_AXIS_tvalid ));
  bd_39e0_noc_ai_mm_0_0 noc_ai_mm_0
       (.s_axi_aclk(s00_axi_aclk),
        .s_axi_araddr(S00_AXI_araddr),
        .s_axi_arburst(S00_AXI_arburst),
        .s_axi_arcache(S00_AXI_arcache),
        .s_axi_arid(S00_AXI_arid),
        .s_axi_arlen(S00_AXI_arlen),
        .s_axi_arlock(S00_AXI_arlock),
        .s_axi_arprot(S00_AXI_arprot),
        .s_axi_arqos(S00_AXI_arqos),
        .s_axi_arready(\^S00_AXI_arready ),
        .s_axi_arregion(S00_AXI_arregion),
        .s_axi_arsize(S00_AXI_arsize),
        .s_axi_arvalid(S00_AXI_arvalid),
        .s_axi_awaddr(S00_AXI_awaddr),
        .s_axi_awburst(S00_AXI_awburst),
        .s_axi_awcache(S00_AXI_awcache),
        .s_axi_awid(S00_AXI_awid),
        .s_axi_awlen(S00_AXI_awlen),
        .s_axi_awlock(S00_AXI_awlock),
        .s_axi_awprot(S00_AXI_awprot),
        .s_axi_awqos(S00_AXI_awqos),
        .s_axi_awready(\^S00_AXI_awready ),
        .s_axi_awregion(S00_AXI_awregion),
        .s_axi_awsize(S00_AXI_awsize),
        .s_axi_awvalid(S00_AXI_awvalid),
        .s_axi_bid(S00_AXI_bid),
        .s_axi_bready(S00_AXI_bready),
        .s_axi_bresp(S00_AXI_bresp),
        .s_axi_bvalid(\^S00_AXI_bvalid ),
        .s_axi_rdata(S00_AXI_rdata),
        .s_axi_rid(S00_AXI_rid),
        .s_axi_rlast(\^S00_AXI_rlast ),
        .s_axi_rready(S00_AXI_rready),
        .s_axi_rresp(S00_AXI_rresp),
        .s_axi_ruser(S00_AXI_ruser),
        .s_axi_rvalid(\^S00_AXI_rvalid ),
        .s_axi_wdata(S00_AXI_wdata),
        .s_axi_wlast(S00_AXI_wlast),
        .s_axi_wready(\^S00_AXI_wready ),
        .s_axi_wstrb(S00_AXI_wstrb),
        .s_axi_wuser(S00_AXI_wuser),
        .s_axi_wvalid(S00_AXI_wvalid));
  bd_39e0_pl_ai_ch_0_0 pl_ai_ch_0
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S00_AXIS_tdata),
        .s_axis_tlast(S00_AXIS_tlast),
        .s_axis_tready(\^S00_AXIS_tready ),
        .s_axis_tvalid(S00_AXIS_tvalid));
  bd_39e0_pl_ai_ch_1_0 pl_ai_ch_1
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S01_AXIS_tdata),
        .s_axis_tlast(S01_AXIS_tlast),
        .s_axis_tready(\^S01_AXIS_tready ),
        .s_axis_tvalid(S01_AXIS_tvalid));
  bd_39e0_pl_ai_ch_10_0 pl_ai_ch_10
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S10_AXIS_tdata),
        .s_axis_tlast(S10_AXIS_tlast),
        .s_axis_tready(\^S10_AXIS_tready ),
        .s_axis_tvalid(S10_AXIS_tvalid));
  bd_39e0_pl_ai_ch_2_0 pl_ai_ch_2
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S02_AXIS_tdata),
        .s_axis_tlast(S02_AXIS_tlast),
        .s_axis_tready(\^S02_AXIS_tready ),
        .s_axis_tvalid(S02_AXIS_tvalid));
  bd_39e0_pl_ai_ch_3_0 pl_ai_ch_3
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S03_AXIS_tdata),
        .s_axis_tlast(S03_AXIS_tlast),
        .s_axis_tready(\^S03_AXIS_tready ),
        .s_axis_tvalid(S03_AXIS_tvalid));
  bd_39e0_pl_ai_ch_4_0 pl_ai_ch_4
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S04_AXIS_tdata),
        .s_axis_tlast(S04_AXIS_tlast),
        .s_axis_tready(\^S04_AXIS_tready ),
        .s_axis_tvalid(S04_AXIS_tvalid));
  bd_39e0_pl_ai_ch_5_0 pl_ai_ch_5
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S05_AXIS_tdata),
        .s_axis_tlast(S05_AXIS_tlast),
        .s_axis_tready(\^S05_AXIS_tready ),
        .s_axis_tvalid(S05_AXIS_tvalid));
  bd_39e0_pl_ai_ch_6_0 pl_ai_ch_6
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S06_AXIS_tdata),
        .s_axis_tlast(S06_AXIS_tlast),
        .s_axis_tready(\^S06_AXIS_tready ),
        .s_axis_tvalid(S06_AXIS_tvalid));
  bd_39e0_pl_ai_ch_7_0 pl_ai_ch_7
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S07_AXIS_tdata),
        .s_axis_tlast(S07_AXIS_tlast),
        .s_axis_tready(\^S07_AXIS_tready ),
        .s_axis_tvalid(S07_AXIS_tvalid));
  bd_39e0_pl_ai_ch_8_0 pl_ai_ch_8
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S08_AXIS_tdata),
        .s_axis_tlast(S08_AXIS_tlast),
        .s_axis_tready(\^S08_AXIS_tready ),
        .s_axis_tvalid(S08_AXIS_tvalid));
  bd_39e0_pl_ai_ch_9_0 pl_ai_ch_9
       (.s_axis_aclk(aclk0),
        .s_axis_aresetn(aresetn0),
        .s_axis_tdata(S09_AXIS_tdata),
        .s_axis_tlast(S09_AXIS_tlast),
        .s_axis_tready(\^S09_AXIS_tready ),
        .s_axis_tvalid(S09_AXIS_tvalid));
endmodule
