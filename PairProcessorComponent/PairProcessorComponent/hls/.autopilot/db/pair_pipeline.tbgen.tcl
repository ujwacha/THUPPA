set moduleName pair_pipeline
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 23
set C_modelName {pair_pipeline}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict up_powers_corr_0 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_corr_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_corr_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_corr_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_corr_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_corr_0 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_corr_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_corr_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_corr_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_corr_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_amp { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_amp { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ up_mask_pair int 2048 regular {ap_stable 0} }
	{ down_mask_pair int 2048 regular {ap_stable 0} }
	{ cw_mask_pair int 2048 regular {ap_stable 0} }
	{ up_powers_corr_0 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_corr_1 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_corr_2 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_corr_3 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_corr_4 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_corr_0 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_corr_1 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_corr_2 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_corr_3 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_corr_4 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_amp int 32 regular {array 2048 { 1 3 } 1 1 stable  }  }
	{ down_powers_amp int 32 regular {array 2048 { 1 3 } 1 1 stable  }  }
	{ out_u16 int 16 regular {axi_s 1 volatile  { out_u16 Data } }  }
	{ request_out int 64 regular {axi_s 1 volatile  { request_out Data } }  }
	{ response_in int 32 regular {axi_s 0 volatile  { response_in Data } }  }
	{ gmem int 32 regular {axi_master 1}  }
	{ mm int 64 regular {ap_stable 0} }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "up_mask_pair", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "down_mask_pair", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "cw_mask_pair", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_corr_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_corr_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_corr_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_corr_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_corr_4", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_corr_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_corr_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_corr_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_corr_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_corr_4", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_amp", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_amp", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "out_u16", "interface" : "axis", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "request_out", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "response_in", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "gmem", "interface" : "axi_master", "bitwidth" : 32, "direction" : "WRITEONLY", "id_num" : 0, "bitSlice":[ {"cElement": [{"cName": "mm","offset": { "type": "dynamic","port_name": "mm","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "mm", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 190
set portList { 
	{ up_mask_pair sc_in sc_lv 2048 signal 0 } 
	{ down_mask_pair sc_in sc_lv 2048 signal 1 } 
	{ cw_mask_pair sc_in sc_lv 2048 signal 2 } 
	{ up_powers_corr_0_address0 sc_out sc_lv 9 signal 3 } 
	{ up_powers_corr_0_ce0 sc_out sc_logic 1 signal 3 } 
	{ up_powers_corr_0_d0 sc_out sc_lv 32 signal 3 } 
	{ up_powers_corr_0_q0 sc_in sc_lv 32 signal 3 } 
	{ up_powers_corr_0_we0 sc_out sc_logic 1 signal 3 } 
	{ up_powers_corr_0_address1 sc_out sc_lv 9 signal 3 } 
	{ up_powers_corr_0_ce1 sc_out sc_logic 1 signal 3 } 
	{ up_powers_corr_0_d1 sc_out sc_lv 32 signal 3 } 
	{ up_powers_corr_0_q1 sc_in sc_lv 32 signal 3 } 
	{ up_powers_corr_0_we1 sc_out sc_logic 1 signal 3 } 
	{ up_powers_corr_1_address0 sc_out sc_lv 9 signal 4 } 
	{ up_powers_corr_1_ce0 sc_out sc_logic 1 signal 4 } 
	{ up_powers_corr_1_d0 sc_out sc_lv 32 signal 4 } 
	{ up_powers_corr_1_q0 sc_in sc_lv 32 signal 4 } 
	{ up_powers_corr_1_we0 sc_out sc_logic 1 signal 4 } 
	{ up_powers_corr_1_address1 sc_out sc_lv 9 signal 4 } 
	{ up_powers_corr_1_ce1 sc_out sc_logic 1 signal 4 } 
	{ up_powers_corr_1_d1 sc_out sc_lv 32 signal 4 } 
	{ up_powers_corr_1_q1 sc_in sc_lv 32 signal 4 } 
	{ up_powers_corr_1_we1 sc_out sc_logic 1 signal 4 } 
	{ up_powers_corr_2_address0 sc_out sc_lv 9 signal 5 } 
	{ up_powers_corr_2_ce0 sc_out sc_logic 1 signal 5 } 
	{ up_powers_corr_2_d0 sc_out sc_lv 32 signal 5 } 
	{ up_powers_corr_2_q0 sc_in sc_lv 32 signal 5 } 
	{ up_powers_corr_2_we0 sc_out sc_logic 1 signal 5 } 
	{ up_powers_corr_2_address1 sc_out sc_lv 9 signal 5 } 
	{ up_powers_corr_2_ce1 sc_out sc_logic 1 signal 5 } 
	{ up_powers_corr_2_d1 sc_out sc_lv 32 signal 5 } 
	{ up_powers_corr_2_q1 sc_in sc_lv 32 signal 5 } 
	{ up_powers_corr_2_we1 sc_out sc_logic 1 signal 5 } 
	{ up_powers_corr_3_address0 sc_out sc_lv 9 signal 6 } 
	{ up_powers_corr_3_ce0 sc_out sc_logic 1 signal 6 } 
	{ up_powers_corr_3_d0 sc_out sc_lv 32 signal 6 } 
	{ up_powers_corr_3_q0 sc_in sc_lv 32 signal 6 } 
	{ up_powers_corr_3_we0 sc_out sc_logic 1 signal 6 } 
	{ up_powers_corr_3_address1 sc_out sc_lv 9 signal 6 } 
	{ up_powers_corr_3_ce1 sc_out sc_logic 1 signal 6 } 
	{ up_powers_corr_3_d1 sc_out sc_lv 32 signal 6 } 
	{ up_powers_corr_3_q1 sc_in sc_lv 32 signal 6 } 
	{ up_powers_corr_3_we1 sc_out sc_logic 1 signal 6 } 
	{ up_powers_corr_4_address0 sc_out sc_lv 9 signal 7 } 
	{ up_powers_corr_4_ce0 sc_out sc_logic 1 signal 7 } 
	{ up_powers_corr_4_d0 sc_out sc_lv 32 signal 7 } 
	{ up_powers_corr_4_q0 sc_in sc_lv 32 signal 7 } 
	{ up_powers_corr_4_we0 sc_out sc_logic 1 signal 7 } 
	{ up_powers_corr_4_address1 sc_out sc_lv 9 signal 7 } 
	{ up_powers_corr_4_ce1 sc_out sc_logic 1 signal 7 } 
	{ up_powers_corr_4_d1 sc_out sc_lv 32 signal 7 } 
	{ up_powers_corr_4_q1 sc_in sc_lv 32 signal 7 } 
	{ up_powers_corr_4_we1 sc_out sc_logic 1 signal 7 } 
	{ down_powers_corr_0_address0 sc_out sc_lv 9 signal 8 } 
	{ down_powers_corr_0_ce0 sc_out sc_logic 1 signal 8 } 
	{ down_powers_corr_0_d0 sc_out sc_lv 32 signal 8 } 
	{ down_powers_corr_0_q0 sc_in sc_lv 32 signal 8 } 
	{ down_powers_corr_0_we0 sc_out sc_logic 1 signal 8 } 
	{ down_powers_corr_0_address1 sc_out sc_lv 9 signal 8 } 
	{ down_powers_corr_0_ce1 sc_out sc_logic 1 signal 8 } 
	{ down_powers_corr_0_d1 sc_out sc_lv 32 signal 8 } 
	{ down_powers_corr_0_q1 sc_in sc_lv 32 signal 8 } 
	{ down_powers_corr_0_we1 sc_out sc_logic 1 signal 8 } 
	{ down_powers_corr_1_address0 sc_out sc_lv 9 signal 9 } 
	{ down_powers_corr_1_ce0 sc_out sc_logic 1 signal 9 } 
	{ down_powers_corr_1_d0 sc_out sc_lv 32 signal 9 } 
	{ down_powers_corr_1_q0 sc_in sc_lv 32 signal 9 } 
	{ down_powers_corr_1_we0 sc_out sc_logic 1 signal 9 } 
	{ down_powers_corr_1_address1 sc_out sc_lv 9 signal 9 } 
	{ down_powers_corr_1_ce1 sc_out sc_logic 1 signal 9 } 
	{ down_powers_corr_1_d1 sc_out sc_lv 32 signal 9 } 
	{ down_powers_corr_1_q1 sc_in sc_lv 32 signal 9 } 
	{ down_powers_corr_1_we1 sc_out sc_logic 1 signal 9 } 
	{ down_powers_corr_2_address0 sc_out sc_lv 9 signal 10 } 
	{ down_powers_corr_2_ce0 sc_out sc_logic 1 signal 10 } 
	{ down_powers_corr_2_d0 sc_out sc_lv 32 signal 10 } 
	{ down_powers_corr_2_q0 sc_in sc_lv 32 signal 10 } 
	{ down_powers_corr_2_we0 sc_out sc_logic 1 signal 10 } 
	{ down_powers_corr_2_address1 sc_out sc_lv 9 signal 10 } 
	{ down_powers_corr_2_ce1 sc_out sc_logic 1 signal 10 } 
	{ down_powers_corr_2_d1 sc_out sc_lv 32 signal 10 } 
	{ down_powers_corr_2_q1 sc_in sc_lv 32 signal 10 } 
	{ down_powers_corr_2_we1 sc_out sc_logic 1 signal 10 } 
	{ down_powers_corr_3_address0 sc_out sc_lv 9 signal 11 } 
	{ down_powers_corr_3_ce0 sc_out sc_logic 1 signal 11 } 
	{ down_powers_corr_3_d0 sc_out sc_lv 32 signal 11 } 
	{ down_powers_corr_3_q0 sc_in sc_lv 32 signal 11 } 
	{ down_powers_corr_3_we0 sc_out sc_logic 1 signal 11 } 
	{ down_powers_corr_3_address1 sc_out sc_lv 9 signal 11 } 
	{ down_powers_corr_3_ce1 sc_out sc_logic 1 signal 11 } 
	{ down_powers_corr_3_d1 sc_out sc_lv 32 signal 11 } 
	{ down_powers_corr_3_q1 sc_in sc_lv 32 signal 11 } 
	{ down_powers_corr_3_we1 sc_out sc_logic 1 signal 11 } 
	{ down_powers_corr_4_address0 sc_out sc_lv 9 signal 12 } 
	{ down_powers_corr_4_ce0 sc_out sc_logic 1 signal 12 } 
	{ down_powers_corr_4_d0 sc_out sc_lv 32 signal 12 } 
	{ down_powers_corr_4_q0 sc_in sc_lv 32 signal 12 } 
	{ down_powers_corr_4_we0 sc_out sc_logic 1 signal 12 } 
	{ down_powers_corr_4_address1 sc_out sc_lv 9 signal 12 } 
	{ down_powers_corr_4_ce1 sc_out sc_logic 1 signal 12 } 
	{ down_powers_corr_4_d1 sc_out sc_lv 32 signal 12 } 
	{ down_powers_corr_4_q1 sc_in sc_lv 32 signal 12 } 
	{ down_powers_corr_4_we1 sc_out sc_logic 1 signal 12 } 
	{ up_powers_amp_address0 sc_out sc_lv 11 signal 13 } 
	{ up_powers_amp_ce0 sc_out sc_logic 1 signal 13 } 
	{ up_powers_amp_d0 sc_out sc_lv 32 signal 13 } 
	{ up_powers_amp_q0 sc_in sc_lv 32 signal 13 } 
	{ up_powers_amp_we0 sc_out sc_logic 1 signal 13 } 
	{ up_powers_amp_address1 sc_out sc_lv 11 signal 13 } 
	{ up_powers_amp_ce1 sc_out sc_logic 1 signal 13 } 
	{ up_powers_amp_d1 sc_out sc_lv 32 signal 13 } 
	{ up_powers_amp_q1 sc_in sc_lv 32 signal 13 } 
	{ up_powers_amp_we1 sc_out sc_logic 1 signal 13 } 
	{ down_powers_amp_address0 sc_out sc_lv 11 signal 14 } 
	{ down_powers_amp_ce0 sc_out sc_logic 1 signal 14 } 
	{ down_powers_amp_d0 sc_out sc_lv 32 signal 14 } 
	{ down_powers_amp_q0 sc_in sc_lv 32 signal 14 } 
	{ down_powers_amp_we0 sc_out sc_logic 1 signal 14 } 
	{ down_powers_amp_address1 sc_out sc_lv 11 signal 14 } 
	{ down_powers_amp_ce1 sc_out sc_logic 1 signal 14 } 
	{ down_powers_amp_d1 sc_out sc_lv 32 signal 14 } 
	{ down_powers_amp_q1 sc_in sc_lv 32 signal 14 } 
	{ down_powers_amp_we1 sc_out sc_logic 1 signal 14 } 
	{ out_u16_TDATA sc_out sc_lv 16 signal 15 } 
	{ request_out_TDATA sc_out sc_lv 64 signal 16 } 
	{ response_in_TDATA sc_in sc_lv 32 signal 17 } 
	{ m_axi_gmem_0_AWVALID sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_AWREADY sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_AWADDR sc_out sc_lv 64 signal 18 } 
	{ m_axi_gmem_0_AWID sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_AWLEN sc_out sc_lv 32 signal 18 } 
	{ m_axi_gmem_0_AWSIZE sc_out sc_lv 3 signal 18 } 
	{ m_axi_gmem_0_AWBURST sc_out sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_AWLOCK sc_out sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_AWCACHE sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_AWPROT sc_out sc_lv 3 signal 18 } 
	{ m_axi_gmem_0_AWQOS sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_AWREGION sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_AWUSER sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_WVALID sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_WREADY sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_WDATA sc_out sc_lv 32 signal 18 } 
	{ m_axi_gmem_0_WSTRB sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_WLAST sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_WID sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_WUSER sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_ARVALID sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_ARREADY sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_ARADDR sc_out sc_lv 64 signal 18 } 
	{ m_axi_gmem_0_ARID sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_ARLEN sc_out sc_lv 32 signal 18 } 
	{ m_axi_gmem_0_ARSIZE sc_out sc_lv 3 signal 18 } 
	{ m_axi_gmem_0_ARBURST sc_out sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_ARLOCK sc_out sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_ARCACHE sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_ARPROT sc_out sc_lv 3 signal 18 } 
	{ m_axi_gmem_0_ARQOS sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_ARREGION sc_out sc_lv 4 signal 18 } 
	{ m_axi_gmem_0_ARUSER sc_out sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_RVALID sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_RREADY sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_RDATA sc_in sc_lv 32 signal 18 } 
	{ m_axi_gmem_0_RLAST sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_RID sc_in sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_RFIFONUM sc_in sc_lv 9 signal 18 } 
	{ m_axi_gmem_0_RUSER sc_in sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_RRESP sc_in sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_BVALID sc_in sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_BREADY sc_out sc_logic 1 signal 18 } 
	{ m_axi_gmem_0_BRESP sc_in sc_lv 2 signal 18 } 
	{ m_axi_gmem_0_BID sc_in sc_lv 1 signal 18 } 
	{ m_axi_gmem_0_BUSER sc_in sc_lv 1 signal 18 } 
	{ mm sc_in sc_lv 64 signal 19 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ up_mask_pair_ap_vld sc_in sc_logic 1 invld 0 } 
	{ down_mask_pair_ap_vld sc_in sc_logic 1 invld 1 } 
	{ cw_mask_pair_ap_vld sc_in sc_logic 1 invld 2 } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ out_u16_TVALID sc_out sc_logic 1 outvld 15 } 
	{ out_u16_TREADY sc_in sc_logic 1 outacc 15 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ request_out_TVALID sc_out sc_logic 1 outvld 16 } 
	{ request_out_TREADY sc_in sc_logic 1 outacc 16 } 
	{ response_in_TVALID sc_in sc_logic 1 invld 17 } 
	{ response_in_TREADY sc_out sc_logic 1 inacc 17 } 
	{ mm_ap_vld sc_in sc_logic 1 invld 19 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
}
set NewPortList {[ 
	{ "name": "up_mask_pair", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "up_mask_pair", "role": "default" }} , 
 	{ "name": "down_mask_pair", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "down_mask_pair", "role": "default" }} , 
 	{ "name": "cw_mask_pair", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "cw_mask_pair", "role": "default" }} , 
 	{ "name": "up_powers_corr_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "address0" }} , 
 	{ "name": "up_powers_corr_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_0_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "d0" }} , 
 	{ "name": "up_powers_corr_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "q0" }} , 
 	{ "name": "up_powers_corr_0_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "we0" }} , 
 	{ "name": "up_powers_corr_0_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "address1" }} , 
 	{ "name": "up_powers_corr_0_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "ce1" }} , 
 	{ "name": "up_powers_corr_0_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "d1" }} , 
 	{ "name": "up_powers_corr_0_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "q1" }} , 
 	{ "name": "up_powers_corr_0_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_0", "role": "we1" }} , 
 	{ "name": "up_powers_corr_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "address0" }} , 
 	{ "name": "up_powers_corr_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "d0" }} , 
 	{ "name": "up_powers_corr_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "q0" }} , 
 	{ "name": "up_powers_corr_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "we0" }} , 
 	{ "name": "up_powers_corr_1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "address1" }} , 
 	{ "name": "up_powers_corr_1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "ce1" }} , 
 	{ "name": "up_powers_corr_1_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "d1" }} , 
 	{ "name": "up_powers_corr_1_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "q1" }} , 
 	{ "name": "up_powers_corr_1_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "we1" }} , 
 	{ "name": "up_powers_corr_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "address0" }} , 
 	{ "name": "up_powers_corr_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "d0" }} , 
 	{ "name": "up_powers_corr_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "q0" }} , 
 	{ "name": "up_powers_corr_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "we0" }} , 
 	{ "name": "up_powers_corr_2_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "address1" }} , 
 	{ "name": "up_powers_corr_2_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "ce1" }} , 
 	{ "name": "up_powers_corr_2_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "d1" }} , 
 	{ "name": "up_powers_corr_2_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "q1" }} , 
 	{ "name": "up_powers_corr_2_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "we1" }} , 
 	{ "name": "up_powers_corr_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "address0" }} , 
 	{ "name": "up_powers_corr_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "d0" }} , 
 	{ "name": "up_powers_corr_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "q0" }} , 
 	{ "name": "up_powers_corr_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "we0" }} , 
 	{ "name": "up_powers_corr_3_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "address1" }} , 
 	{ "name": "up_powers_corr_3_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "ce1" }} , 
 	{ "name": "up_powers_corr_3_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "d1" }} , 
 	{ "name": "up_powers_corr_3_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "q1" }} , 
 	{ "name": "up_powers_corr_3_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "we1" }} , 
 	{ "name": "up_powers_corr_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "address0" }} , 
 	{ "name": "up_powers_corr_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "d0" }} , 
 	{ "name": "up_powers_corr_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "q0" }} , 
 	{ "name": "up_powers_corr_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "we0" }} , 
 	{ "name": "up_powers_corr_4_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "address1" }} , 
 	{ "name": "up_powers_corr_4_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "ce1" }} , 
 	{ "name": "up_powers_corr_4_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "d1" }} , 
 	{ "name": "up_powers_corr_4_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "q1" }} , 
 	{ "name": "up_powers_corr_4_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "we1" }} , 
 	{ "name": "down_powers_corr_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "address0" }} , 
 	{ "name": "down_powers_corr_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_0_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "d0" }} , 
 	{ "name": "down_powers_corr_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "q0" }} , 
 	{ "name": "down_powers_corr_0_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "we0" }} , 
 	{ "name": "down_powers_corr_0_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "address1" }} , 
 	{ "name": "down_powers_corr_0_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "ce1" }} , 
 	{ "name": "down_powers_corr_0_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "d1" }} , 
 	{ "name": "down_powers_corr_0_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "q1" }} , 
 	{ "name": "down_powers_corr_0_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_0", "role": "we1" }} , 
 	{ "name": "down_powers_corr_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "address0" }} , 
 	{ "name": "down_powers_corr_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "d0" }} , 
 	{ "name": "down_powers_corr_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "q0" }} , 
 	{ "name": "down_powers_corr_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "we0" }} , 
 	{ "name": "down_powers_corr_1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "address1" }} , 
 	{ "name": "down_powers_corr_1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "ce1" }} , 
 	{ "name": "down_powers_corr_1_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "d1" }} , 
 	{ "name": "down_powers_corr_1_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "q1" }} , 
 	{ "name": "down_powers_corr_1_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "we1" }} , 
 	{ "name": "down_powers_corr_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "address0" }} , 
 	{ "name": "down_powers_corr_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "d0" }} , 
 	{ "name": "down_powers_corr_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "q0" }} , 
 	{ "name": "down_powers_corr_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "we0" }} , 
 	{ "name": "down_powers_corr_2_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "address1" }} , 
 	{ "name": "down_powers_corr_2_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "ce1" }} , 
 	{ "name": "down_powers_corr_2_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "d1" }} , 
 	{ "name": "down_powers_corr_2_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "q1" }} , 
 	{ "name": "down_powers_corr_2_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "we1" }} , 
 	{ "name": "down_powers_corr_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "address0" }} , 
 	{ "name": "down_powers_corr_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "d0" }} , 
 	{ "name": "down_powers_corr_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "q0" }} , 
 	{ "name": "down_powers_corr_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "we0" }} , 
 	{ "name": "down_powers_corr_3_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "address1" }} , 
 	{ "name": "down_powers_corr_3_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "ce1" }} , 
 	{ "name": "down_powers_corr_3_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "d1" }} , 
 	{ "name": "down_powers_corr_3_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "q1" }} , 
 	{ "name": "down_powers_corr_3_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "we1" }} , 
 	{ "name": "down_powers_corr_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "address0" }} , 
 	{ "name": "down_powers_corr_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "d0" }} , 
 	{ "name": "down_powers_corr_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "q0" }} , 
 	{ "name": "down_powers_corr_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "we0" }} , 
 	{ "name": "down_powers_corr_4_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "address1" }} , 
 	{ "name": "down_powers_corr_4_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "ce1" }} , 
 	{ "name": "down_powers_corr_4_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "d1" }} , 
 	{ "name": "down_powers_corr_4_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "q1" }} , 
 	{ "name": "down_powers_corr_4_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "we1" }} , 
 	{ "name": "up_powers_amp_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "address0" }} , 
 	{ "name": "up_powers_amp_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "ce0" }} , 
 	{ "name": "up_powers_amp_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "d0" }} , 
 	{ "name": "up_powers_amp_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "q0" }} , 
 	{ "name": "up_powers_amp_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "we0" }} , 
 	{ "name": "up_powers_amp_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "address1" }} , 
 	{ "name": "up_powers_amp_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "ce1" }} , 
 	{ "name": "up_powers_amp_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "d1" }} , 
 	{ "name": "up_powers_amp_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "q1" }} , 
 	{ "name": "up_powers_amp_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "we1" }} , 
 	{ "name": "down_powers_amp_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "address0" }} , 
 	{ "name": "down_powers_amp_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "ce0" }} , 
 	{ "name": "down_powers_amp_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "d0" }} , 
 	{ "name": "down_powers_amp_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "q0" }} , 
 	{ "name": "down_powers_amp_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "we0" }} , 
 	{ "name": "down_powers_amp_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "address1" }} , 
 	{ "name": "down_powers_amp_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "ce1" }} , 
 	{ "name": "down_powers_amp_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "d1" }} , 
 	{ "name": "down_powers_amp_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "q1" }} , 
 	{ "name": "down_powers_amp_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "we1" }} , 
 	{ "name": "out_u16_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "out_u16", "role": "TDATA" }} , 
 	{ "name": "request_out_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "request_out", "role": "TDATA" }} , 
 	{ "name": "response_in_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "response_in", "role": "TDATA" }} , 
 	{ "name": "m_axi_gmem_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_gmem_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_gmem_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_gmem_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWID" }} , 
 	{ "name": "m_axi_gmem_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_gmem_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_gmem_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_gmem_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_gmem_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_gmem_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_gmem_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_gmem_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_gmem_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_gmem_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_gmem_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_gmem_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_gmem_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_gmem_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_gmem_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_WID" }} , 
 	{ "name": "m_axi_gmem_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_gmem_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_gmem_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_gmem_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_gmem_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARID" }} , 
 	{ "name": "m_axi_gmem_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_gmem_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_gmem_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_gmem_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_gmem_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_gmem_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_gmem_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_gmem_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_gmem_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_gmem_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_gmem_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_gmem_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_gmem_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_gmem_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_RID" }} , 
 	{ "name": "m_axi_gmem_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "gmem", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_gmem_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_gmem_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_gmem_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_gmem_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_gmem_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_gmem_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_BID" }} , 
 	{ "name": "m_axi_gmem_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "0_BUSER" }} , 
 	{ "name": "mm", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "mm", "role": "default" }} , 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "up_mask_pair_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "up_mask_pair", "role": "ap_vld" }} , 
 	{ "name": "down_mask_pair_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "down_mask_pair", "role": "ap_vld" }} , 
 	{ "name": "cw_mask_pair_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "cw_mask_pair", "role": "ap_vld" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "out_u16_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "out_u16", "role": "TVALID" }} , 
 	{ "name": "out_u16_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "out_u16", "role": "TREADY" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "request_out_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "request_out", "role": "TVALID" }} , 
 	{ "name": "request_out_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "request_out", "role": "TREADY" }} , 
 	{ "name": "response_in_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "response_in", "role": "TVALID" }} , 
 	{ "name": "response_in_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "response_in", "role": "TREADY" }} , 
 	{ "name": "mm_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "mm", "role": "ap_vld" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	pair_pipeline {
		up_mask_pair {Type I LastRead 0 FirstWrite -1}
		down_mask_pair {Type I LastRead 0 FirstWrite -1}
		cw_mask_pair {Type I LastRead 0 FirstWrite -1}
		up_powers_corr_0 {Type I LastRead 8 FirstWrite -1}
		up_powers_corr_1 {Type I LastRead 8 FirstWrite -1}
		up_powers_corr_2 {Type I LastRead 8 FirstWrite -1}
		up_powers_corr_3 {Type I LastRead 8 FirstWrite -1}
		up_powers_corr_4 {Type I LastRead 8 FirstWrite -1}
		down_powers_corr_0 {Type I LastRead 8 FirstWrite -1}
		down_powers_corr_1 {Type I LastRead 8 FirstWrite -1}
		down_powers_corr_2 {Type I LastRead 8 FirstWrite -1}
		down_powers_corr_3 {Type I LastRead 8 FirstWrite -1}
		down_powers_corr_4 {Type I LastRead 8 FirstWrite -1}
		up_powers_amp {Type I LastRead 0 FirstWrite -1}
		down_powers_amp {Type I LastRead 0 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}
		request_out {Type O LastRead -1 FirstWrite 1}
		response_in {Type I LastRead 10 FirstWrite -1}
		gmem {Type O LastRead 22 FirstWrite 19}
		mm {Type I LastRead 4 FirstWrite -1}
		p_ZL25kDopplerDiagonalFirstCell_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL25kDopplerDiagonalFirstCell_1 {Type I LastRead -1 FirstWrite -1}}
	pair_picker {
		up_mask {Type I LastRead 0 FirstWrite -1}
		down_mask {Type I LastRead 0 FirstWrite -1}
		cw_mask {Type I LastRead 0 FirstWrite -1}
		pair_angle {Type O LastRead -1 FirstWrite 1}
		pair_corr {Type O LastRead -1 FirstWrite 1}
		pair_amp {Type O LastRead -1 FirstWrite 1}
		p_ZL25kDopplerDiagonalFirstCell_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL25kDopplerDiagonalFirstCell_1 {Type I LastRead -1 FirstWrite -1}}
	pair_picker_Pipeline_VITIS_LOOP_174_2 {
		i_cast2 {Type I LastRead 0 FirstWrite -1}
		j_cast3 {Type I LastRead 0 FirstWrite -1}
		sub_ln174 {Type I LastRead 0 FirstWrite -1}
		up_mask {Type I LastRead 0 FirstWrite -1}
		down_mask {Type I LastRead 0 FirstWrite -1}
		pair_angle {Type O LastRead -1 FirstWrite 2}
		pair_corr {Type O LastRead -1 FirstWrite 2}
		pair_amp {Type O LastRead -1 FirstWrite 2}}
	anglefft_chooser {
		up_mask {Type I LastRead 0 FirstWrite -1}
		down_mask {Type I LastRead 0 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}}
	anglefft_chooser_Pipeline_VITIS_LOOP_125_1 {
		down_mask {Type I LastRead 0 FirstWrite -1}
		up_mask {Type I LastRead 0 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}}
	angle_cost_processor {
		request_out {Type O LastRead -1 FirstWrite 1}
		response_in {Type I LastRead 10 FirstWrite -1}
		pair_angle {Type I LastRead 1 FirstWrite -1}
		cost_angle {Type O LastRead -1 FirstWrite 1}}
	angle_cost_processor_Pipeline_VITIS_LOOP_159_3 {
		zext_ln155 {Type I LastRead 0 FirstWrite -1}
		max_cor {Type I LastRead 0 FirstWrite -1}
		down_hi {Type I LastRead 0 FirstWrite -1}
		mask_3 {Type I LastRead 0 FirstWrite -1}
		empty_50 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		request_out {Type O LastRead -1 FirstWrite 1}
		response_in {Type I LastRead 10 FirstWrite -1}
		tmp_37 {Type I LastRead 0 FirstWrite -1}
		max_cor_1_out {Type O LastRead -1 FirstWrite 41}}
	correlation_cost_processor {
		up_powers_0 {Type I LastRead 8 FirstWrite -1}
		up_powers_1 {Type I LastRead 8 FirstWrite -1}
		up_powers_2 {Type I LastRead 8 FirstWrite -1}
		up_powers_3 {Type I LastRead 8 FirstWrite -1}
		up_powers_4 {Type I LastRead 8 FirstWrite -1}
		down_powers_0 {Type I LastRead 8 FirstWrite -1}
		down_powers_1 {Type I LastRead 8 FirstWrite -1}
		down_powers_2 {Type I LastRead 8 FirstWrite -1}
		down_powers_3 {Type I LastRead 8 FirstWrite -1}
		down_powers_4 {Type I LastRead 8 FirstWrite -1}
		pair_corr {Type I LastRead 0 FirstWrite -1}
		cost_corr {Type O LastRead -1 FirstWrite 2}}
	correlation_cost_processor_Pipeline_VITIS_LOOP_202_1 {
		pair_corr {Type I LastRead 0 FirstWrite -1}
		cost_corr {Type O LastRead -1 FirstWrite 51}
		up_powers_0 {Type I LastRead 8 FirstWrite -1}
		up_powers_1 {Type I LastRead 8 FirstWrite -1}
		up_powers_2 {Type I LastRead 8 FirstWrite -1}
		up_powers_3 {Type I LastRead 8 FirstWrite -1}
		up_powers_4 {Type I LastRead 8 FirstWrite -1}
		down_powers_0 {Type I LastRead 8 FirstWrite -1}
		down_powers_1 {Type I LastRead 8 FirstWrite -1}
		down_powers_2 {Type I LastRead 8 FirstWrite -1}
		down_powers_3 {Type I LastRead 8 FirstWrite -1}
		down_powers_4 {Type I LastRead 8 FirstWrite -1}
		p_down_out {Type O LastRead -1 FirstWrite 50}}
	amplitude_cost_processor {
		up_powers {Type I LastRead 0 FirstWrite -1}
		down_powers {Type I LastRead 0 FirstWrite -1}
		pair_amp {Type I LastRead 0 FirstWrite -1}
		cost_amp {Type O LastRead -1 FirstWrite 2}}
	amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1 {
		pair_amp {Type I LastRead 0 FirstWrite -1}
		up_powers {Type I LastRead 0 FirstWrite -1}
		down_powers {Type I LastRead 0 FirstWrite -1}
		cost_amp {Type O LastRead -1 FirstWrite 17}
		p_down_out {Type O LastRead -1 FirstWrite 16}}
	storeback {
		cost_angle {Type I LastRead 1 FirstWrite -1}
		cost_corr {Type I LastRead 1 FirstWrite -1}
		cost_amp {Type I LastRead 1 FirstWrite -1}
		gmem {Type O LastRead 22 FirstWrite 19}
		mm {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	up_mask_pair { ap_none {  { up_mask_pair in_data 0 2048 }  { up_mask_pair_ap_vld in_vld 0 1 } } }
	down_mask_pair { ap_none {  { down_mask_pair in_data 0 2048 }  { down_mask_pair_ap_vld in_vld 0 1 } } }
	cw_mask_pair { ap_none {  { cw_mask_pair in_data 0 2048 }  { cw_mask_pair_ap_vld in_vld 0 1 } } }
	up_powers_corr_0 { ap_memory {  { up_powers_corr_0_address0 mem_address 1 9 }  { up_powers_corr_0_ce0 mem_ce 1 1 }  { up_powers_corr_0_d0 mem_din 1 32 }  { up_powers_corr_0_q0 mem_dout 0 32 }  { up_powers_corr_0_we0 mem_we 1 1 }  { up_powers_corr_0_address1 mem_address 1 9 }  { up_powers_corr_0_ce1 mem_ce 1 1 }  { up_powers_corr_0_d1 mem_din 1 32 }  { up_powers_corr_0_q1 mem_dout 0 32 }  { up_powers_corr_0_we1 mem_we 1 1 } } }
	up_powers_corr_1 { ap_memory {  { up_powers_corr_1_address0 mem_address 1 9 }  { up_powers_corr_1_ce0 mem_ce 1 1 }  { up_powers_corr_1_d0 mem_din 1 32 }  { up_powers_corr_1_q0 mem_dout 0 32 }  { up_powers_corr_1_we0 mem_we 1 1 }  { up_powers_corr_1_address1 mem_address 1 9 }  { up_powers_corr_1_ce1 mem_ce 1 1 }  { up_powers_corr_1_d1 mem_din 1 32 }  { up_powers_corr_1_q1 mem_dout 0 32 }  { up_powers_corr_1_we1 mem_we 1 1 } } }
	up_powers_corr_2 { ap_memory {  { up_powers_corr_2_address0 mem_address 1 9 }  { up_powers_corr_2_ce0 mem_ce 1 1 }  { up_powers_corr_2_d0 mem_din 1 32 }  { up_powers_corr_2_q0 mem_dout 0 32 }  { up_powers_corr_2_we0 mem_we 1 1 }  { up_powers_corr_2_address1 mem_address 1 9 }  { up_powers_corr_2_ce1 mem_ce 1 1 }  { up_powers_corr_2_d1 mem_din 1 32 }  { up_powers_corr_2_q1 mem_dout 0 32 }  { up_powers_corr_2_we1 mem_we 1 1 } } }
	up_powers_corr_3 { ap_memory {  { up_powers_corr_3_address0 mem_address 1 9 }  { up_powers_corr_3_ce0 mem_ce 1 1 }  { up_powers_corr_3_d0 mem_din 1 32 }  { up_powers_corr_3_q0 mem_dout 0 32 }  { up_powers_corr_3_we0 mem_we 1 1 }  { up_powers_corr_3_address1 mem_address 1 9 }  { up_powers_corr_3_ce1 mem_ce 1 1 }  { up_powers_corr_3_d1 mem_din 1 32 }  { up_powers_corr_3_q1 mem_dout 0 32 }  { up_powers_corr_3_we1 mem_we 1 1 } } }
	up_powers_corr_4 { ap_memory {  { up_powers_corr_4_address0 mem_address 1 9 }  { up_powers_corr_4_ce0 mem_ce 1 1 }  { up_powers_corr_4_d0 mem_din 1 32 }  { up_powers_corr_4_q0 mem_dout 0 32 }  { up_powers_corr_4_we0 mem_we 1 1 }  { up_powers_corr_4_address1 mem_address 1 9 }  { up_powers_corr_4_ce1 mem_ce 1 1 }  { up_powers_corr_4_d1 mem_din 1 32 }  { up_powers_corr_4_q1 mem_dout 0 32 }  { up_powers_corr_4_we1 mem_we 1 1 } } }
	down_powers_corr_0 { ap_memory {  { down_powers_corr_0_address0 mem_address 1 9 }  { down_powers_corr_0_ce0 mem_ce 1 1 }  { down_powers_corr_0_d0 mem_din 1 32 }  { down_powers_corr_0_q0 mem_dout 0 32 }  { down_powers_corr_0_we0 mem_we 1 1 }  { down_powers_corr_0_address1 mem_address 1 9 }  { down_powers_corr_0_ce1 mem_ce 1 1 }  { down_powers_corr_0_d1 mem_din 1 32 }  { down_powers_corr_0_q1 mem_dout 0 32 }  { down_powers_corr_0_we1 mem_we 1 1 } } }
	down_powers_corr_1 { ap_memory {  { down_powers_corr_1_address0 mem_address 1 9 }  { down_powers_corr_1_ce0 mem_ce 1 1 }  { down_powers_corr_1_d0 mem_din 1 32 }  { down_powers_corr_1_q0 mem_dout 0 32 }  { down_powers_corr_1_we0 mem_we 1 1 }  { down_powers_corr_1_address1 mem_address 1 9 }  { down_powers_corr_1_ce1 mem_ce 1 1 }  { down_powers_corr_1_d1 mem_din 1 32 }  { down_powers_corr_1_q1 mem_dout 0 32 }  { down_powers_corr_1_we1 mem_we 1 1 } } }
	down_powers_corr_2 { ap_memory {  { down_powers_corr_2_address0 mem_address 1 9 }  { down_powers_corr_2_ce0 mem_ce 1 1 }  { down_powers_corr_2_d0 mem_din 1 32 }  { down_powers_corr_2_q0 mem_dout 0 32 }  { down_powers_corr_2_we0 mem_we 1 1 }  { down_powers_corr_2_address1 mem_address 1 9 }  { down_powers_corr_2_ce1 mem_ce 1 1 }  { down_powers_corr_2_d1 mem_din 1 32 }  { down_powers_corr_2_q1 mem_dout 0 32 }  { down_powers_corr_2_we1 mem_we 1 1 } } }
	down_powers_corr_3 { ap_memory {  { down_powers_corr_3_address0 mem_address 1 9 }  { down_powers_corr_3_ce0 mem_ce 1 1 }  { down_powers_corr_3_d0 mem_din 1 32 }  { down_powers_corr_3_q0 mem_dout 0 32 }  { down_powers_corr_3_we0 mem_we 1 1 }  { down_powers_corr_3_address1 mem_address 1 9 }  { down_powers_corr_3_ce1 mem_ce 1 1 }  { down_powers_corr_3_d1 mem_din 1 32 }  { down_powers_corr_3_q1 mem_dout 0 32 }  { down_powers_corr_3_we1 mem_we 1 1 } } }
	down_powers_corr_4 { ap_memory {  { down_powers_corr_4_address0 mem_address 1 9 }  { down_powers_corr_4_ce0 mem_ce 1 1 }  { down_powers_corr_4_d0 mem_din 1 32 }  { down_powers_corr_4_q0 mem_dout 0 32 }  { down_powers_corr_4_we0 mem_we 1 1 }  { down_powers_corr_4_address1 mem_address 1 9 }  { down_powers_corr_4_ce1 mem_ce 1 1 }  { down_powers_corr_4_d1 mem_din 1 32 }  { down_powers_corr_4_q1 mem_dout 0 32 }  { down_powers_corr_4_we1 mem_we 1 1 } } }
	up_powers_amp { ap_memory {  { up_powers_amp_address0 mem_address 1 11 }  { up_powers_amp_ce0 mem_ce 1 1 }  { up_powers_amp_d0 mem_din 1 32 }  { up_powers_amp_q0 mem_dout 0 32 }  { up_powers_amp_we0 mem_we 1 1 }  { up_powers_amp_address1 mem_address 1 11 }  { up_powers_amp_ce1 mem_ce 1 1 }  { up_powers_amp_d1 mem_din 1 32 }  { up_powers_amp_q1 mem_dout 0 32 }  { up_powers_amp_we1 mem_we 1 1 } } }
	down_powers_amp { ap_memory {  { down_powers_amp_address0 mem_address 1 11 }  { down_powers_amp_ce0 mem_ce 1 1 }  { down_powers_amp_d0 mem_din 1 32 }  { down_powers_amp_q0 mem_dout 0 32 }  { down_powers_amp_we0 mem_we 1 1 }  { down_powers_amp_address1 mem_address 1 11 }  { down_powers_amp_ce1 mem_ce 1 1 }  { down_powers_amp_d1 mem_din 1 32 }  { down_powers_amp_q1 mem_dout 0 32 }  { down_powers_amp_we1 mem_we 1 1 } } }
	out_u16 { axis {  { out_u16_TDATA out_data 1 16 }  { out_u16_TVALID out_vld 1 1 }  { out_u16_TREADY out_acc 0 1 } } }
	request_out { axis {  { request_out_TDATA out_data 1 64 }  { request_out_TVALID out_vld 1 1 }  { request_out_TREADY out_acc 0 1 } } }
	response_in { axis {  { response_in_TDATA in_data 0 32 }  { response_in_TVALID in_vld 0 1 }  { response_in_TREADY in_acc 1 1 } } }
	 { m_axi {  { m_axi_gmem_0_AWVALID VALID 1 1 }  { m_axi_gmem_0_AWREADY READY 0 1 }  { m_axi_gmem_0_AWADDR ADDR 1 64 }  { m_axi_gmem_0_AWID ID 1 1 }  { m_axi_gmem_0_AWLEN SIZE 1 32 }  { m_axi_gmem_0_AWSIZE BURST 1 3 }  { m_axi_gmem_0_AWBURST LOCK 1 2 }  { m_axi_gmem_0_AWLOCK CACHE 1 2 }  { m_axi_gmem_0_AWCACHE PROT 1 4 }  { m_axi_gmem_0_AWPROT QOS 1 3 }  { m_axi_gmem_0_AWQOS REGION 1 4 }  { m_axi_gmem_0_AWREGION USER 1 4 }  { m_axi_gmem_0_AWUSER DATA 1 1 }  { m_axi_gmem_0_WVALID VALID 1 1 }  { m_axi_gmem_0_WREADY READY 0 1 }  { m_axi_gmem_0_WDATA FIFONUM 1 32 }  { m_axi_gmem_0_WSTRB STRB 1 4 }  { m_axi_gmem_0_WLAST LAST 1 1 }  { m_axi_gmem_0_WID ID 1 1 }  { m_axi_gmem_0_WUSER DATA 1 1 }  { m_axi_gmem_0_ARVALID VALID 1 1 }  { m_axi_gmem_0_ARREADY READY 0 1 }  { m_axi_gmem_0_ARADDR ADDR 1 64 }  { m_axi_gmem_0_ARID ID 1 1 }  { m_axi_gmem_0_ARLEN SIZE 1 32 }  { m_axi_gmem_0_ARSIZE BURST 1 3 }  { m_axi_gmem_0_ARBURST LOCK 1 2 }  { m_axi_gmem_0_ARLOCK CACHE 1 2 }  { m_axi_gmem_0_ARCACHE PROT 1 4 }  { m_axi_gmem_0_ARPROT QOS 1 3 }  { m_axi_gmem_0_ARQOS REGION 1 4 }  { m_axi_gmem_0_ARREGION USER 1 4 }  { m_axi_gmem_0_ARUSER DATA 1 1 }  { m_axi_gmem_0_RVALID VALID 0 1 }  { m_axi_gmem_0_RREADY READY 1 1 }  { m_axi_gmem_0_RDATA FIFONUM 0 32 }  { m_axi_gmem_0_RLAST LAST 0 1 }  { m_axi_gmem_0_RID ID 0 1 }  { m_axi_gmem_0_RFIFONUM LEN 0 9 }  { m_axi_gmem_0_RUSER DATA 0 1 }  { m_axi_gmem_0_RRESP RESP 0 2 }  { m_axi_gmem_0_BVALID VALID 0 1 }  { m_axi_gmem_0_BREADY READY 1 1 }  { m_axi_gmem_0_BRESP RESP 0 2 }  { m_axi_gmem_0_BID ID 0 1 }  { m_axi_gmem_0_BUSER DATA 0 1 } } }
	mm { ap_none {  { mm in_data 0 64 }  { mm_ap_vld in_vld 0 1 } } }
}
