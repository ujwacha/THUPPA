set moduleName pair_processor_kernel
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_chain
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
set C_modelName {pair_processor_kernel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gmem int 32 regular {axi_master 1}  }
	{ in_u32_00 int 32 regular {axi_s 0 volatile  { in_u32_00 Data } }  }
	{ in_u32_01 int 32 regular {axi_s 0 volatile  { in_u32_01 Data } }  }
	{ in_u32_02 int 32 regular {axi_s 0 volatile  { in_u32_02 Data } }  }
	{ out_u16 int 16 regular {axi_s 1 volatile  { out_u16 Data } }  }
	{ request_out int 64 regular {axi_s 1 volatile  { request_out Data } }  }
	{ response_in int 32 regular {axi_s 0 volatile  { response_in Data } }  }
	{ mm int 64 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem", "interface" : "axi_master", "bitwidth" : 32, "direction" : "WRITEONLY", "id_num" : 1, "bitSlice":[ {"cElement": [{"cName": "mm","offset": { "type": "dynamic","port_name": "mm","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "in_u32_00", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "in_u32_01", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "in_u32_02", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "out_u16", "interface" : "axis", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "request_out", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "response_in", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mm", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":27}} ]}
# RTL Port declarations: 
set portNum 83
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ m_axi_gmem_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_gmem_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_BUSER sc_in sc_lv 1 signal 0 } 
	{ in_u32_00_TDATA sc_in sc_lv 32 signal 1 } 
	{ in_u32_00_TVALID sc_in sc_logic 1 invld 1 } 
	{ in_u32_00_TREADY sc_out sc_logic 1 inacc 1 } 
	{ in_u32_01_TDATA sc_in sc_lv 32 signal 2 } 
	{ in_u32_01_TVALID sc_in sc_logic 1 invld 2 } 
	{ in_u32_01_TREADY sc_out sc_logic 1 inacc 2 } 
	{ in_u32_02_TDATA sc_in sc_lv 32 signal 3 } 
	{ in_u32_02_TVALID sc_in sc_logic 1 invld 3 } 
	{ in_u32_02_TREADY sc_out sc_logic 1 inacc 3 } 
	{ out_u16_TDATA sc_out sc_lv 16 signal 4 } 
	{ out_u16_TVALID sc_out sc_logic 1 outvld 4 } 
	{ out_u16_TREADY sc_in sc_logic 1 outacc 4 } 
	{ request_out_TDATA sc_out sc_lv 64 signal 5 } 
	{ request_out_TVALID sc_out sc_logic 1 outvld 5 } 
	{ request_out_TREADY sc_in sc_logic 1 outacc 5 } 
	{ response_in_TDATA sc_in sc_lv 32 signal 6 } 
	{ response_in_TVALID sc_in sc_logic 1 invld 6 } 
	{ response_in_TREADY sc_out sc_logic 1 inacc 6 } 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"pair_processor_kernel","role":"start","value":"0","valid_bit":"0"},{"name":"pair_processor_kernel","role":"continue","value":"0","valid_bit":"4"},{"name":"pair_processor_kernel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"mm","role":"data","value":"16"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"pair_processor_kernel","role":"start","value":"0","valid_bit":"0"},{"name":"pair_processor_kernel","role":"done","value":"0","valid_bit":"1"},{"name":"pair_processor_kernel","role":"idle","value":"0","valid_bit":"2"},{"name":"pair_processor_kernel","role":"ready","value":"0","valid_bit":"3"},{"name":"pair_processor_kernel","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_gmem_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WID" }} , 
 	{ "name": "m_axi_gmem_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RID" }} , 
 	{ "name": "m_axi_gmem_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BID" }} , 
 	{ "name": "m_axi_gmem_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BUSER" }} , 
 	{ "name": "in_u32_00_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "in_u32_00", "role": "TDATA" }} , 
 	{ "name": "in_u32_00_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in_u32_00", "role": "TVALID" }} , 
 	{ "name": "in_u32_00_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in_u32_00", "role": "TREADY" }} , 
 	{ "name": "in_u32_01_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "in_u32_01", "role": "TDATA" }} , 
 	{ "name": "in_u32_01_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in_u32_01", "role": "TVALID" }} , 
 	{ "name": "in_u32_01_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in_u32_01", "role": "TREADY" }} , 
 	{ "name": "in_u32_02_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "in_u32_02", "role": "TDATA" }} , 
 	{ "name": "in_u32_02_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in_u32_02", "role": "TVALID" }} , 
 	{ "name": "in_u32_02_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in_u32_02", "role": "TREADY" }} , 
 	{ "name": "out_u16_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "out_u16", "role": "TDATA" }} , 
 	{ "name": "out_u16_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "out_u16", "role": "TVALID" }} , 
 	{ "name": "out_u16_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "out_u16", "role": "TREADY" }} , 
 	{ "name": "request_out_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "request_out", "role": "TDATA" }} , 
 	{ "name": "request_out_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "request_out", "role": "TVALID" }} , 
 	{ "name": "request_out_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "request_out", "role": "TREADY" }} , 
 	{ "name": "response_in_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "response_in", "role": "TDATA" }} , 
 	{ "name": "response_in_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "response_in", "role": "TVALID" }} , 
 	{ "name": "response_in_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "response_in", "role": "TREADY" }}  ]}

set ArgLastReadFirstWriteLatency {
	pair_processor_kernel {
		gmem {Type O LastRead 22 FirstWrite 19}
		in_u32_00 {Type I LastRead 1 FirstWrite -1}
		in_u32_01 {Type I LastRead 1 FirstWrite -1}
		in_u32_02 {Type I LastRead 1 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}
		request_out {Type O LastRead -1 FirstWrite 1}
		response_in {Type I LastRead 10 FirstWrite -1}
		mm {Type I LastRead 5 FirstWrite -1}
		p_ZL25kDopplerDiagonalFirstCell_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL25kDopplerDiagonalFirstCell_1 {Type I LastRead -1 FirstWrite -1}}
	pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2 {
		in_u32_00 {Type I LastRead 1 FirstWrite -1}
		up_acc {Type IO LastRead 3 FirstWrite 5}}
	pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21 {
		in_u32_01 {Type I LastRead 1 FirstWrite -1}
		cw_acc {Type IO LastRead 3 FirstWrite 5}}
	pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22 {
		in_u32_02 {Type I LastRead 1 FirstWrite -1}
		down_acc {Type IO LastRead 3 FirstWrite 5}}
	pair_processor_kernel_Pipeline_VITIS_LOOP_103_1 {
		up_powers_amp {Type O LastRead -1 FirstWrite 1}
		down_powers_amp {Type O LastRead -1 FirstWrite 1}
		down_powers_corr_4 {Type O LastRead -1 FirstWrite 2}
		down_powers_corr_3 {Type O LastRead -1 FirstWrite 2}
		down_powers_corr_2 {Type O LastRead -1 FirstWrite 2}
		down_powers_corr_1 {Type O LastRead -1 FirstWrite 2}
		down_powers_corr {Type O LastRead -1 FirstWrite 2}
		up_powers_corr_4 {Type O LastRead -1 FirstWrite 2}
		up_powers_corr_3 {Type O LastRead -1 FirstWrite 2}
		up_powers_corr_2 {Type O LastRead -1 FirstWrite 2}
		up_powers_corr_1 {Type O LastRead -1 FirstWrite 2}
		up_powers_corr {Type O LastRead -1 FirstWrite 2}
		up_acc {Type I LastRead 0 FirstWrite -1}
		down_acc {Type I LastRead 0 FirstWrite -1}
		up_powers {Type O LastRead -1 FirstWrite 1}
		cw_acc {Type I LastRead 0 FirstWrite -1}
		cw_powers {Type O LastRead -1 FirstWrite 1}
		down_powers {Type O LastRead -1 FirstWrite 1}}
	mask_generator {
		powers {Type I LastRead 63 FirstWrite -1}}
	mask_generator_Pipeline_VITIS_LOOP_45_1 {
		powers {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 0}}
	mask_generator_Pipeline_VITIS_LOOP_63_3 {
		powers {Type I LastRead 0 FirstWrite -1}
		hi {Type I LastRead 0 FirstWrite -1}
		zext_ln50_1 {Type I LastRead 0 FirstWrite -1}
		counts {Type IO LastRead 21 FirstWrite 23}}
	mask_generator_Pipeline_VITIS_LOOP_77_4 {
		counts {Type I LastRead 1 FirstWrite -1}
		best_bin_out {Type O LastRead -1 FirstWrite 2}
		best_count_out {Type O LastRead -1 FirstWrite 2}}
	mask_generator {
		powers {Type I LastRead 63 FirstWrite -1}}
	mask_generator_Pipeline_VITIS_LOOP_45_1 {
		powers {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 0}}
	mask_generator_Pipeline_VITIS_LOOP_63_3 {
		powers {Type I LastRead 0 FirstWrite -1}
		hi {Type I LastRead 0 FirstWrite -1}
		zext_ln50_1 {Type I LastRead 0 FirstWrite -1}
		counts {Type IO LastRead 21 FirstWrite 23}}
	mask_generator_Pipeline_VITIS_LOOP_77_4 {
		counts {Type I LastRead 1 FirstWrite -1}
		best_bin_out {Type O LastRead -1 FirstWrite 2}
		best_count_out {Type O LastRead -1 FirstWrite 2}}
	mask_generator {
		powers {Type I LastRead 63 FirstWrite -1}}
	mask_generator_Pipeline_VITIS_LOOP_45_1 {
		powers {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 0}}
	mask_generator_Pipeline_VITIS_LOOP_63_3 {
		powers {Type I LastRead 0 FirstWrite -1}
		hi {Type I LastRead 0 FirstWrite -1}
		zext_ln50_1 {Type I LastRead 0 FirstWrite -1}
		counts {Type IO LastRead 21 FirstWrite 23}}
	mask_generator_Pipeline_VITIS_LOOP_77_4 {
		counts {Type I LastRead 1 FirstWrite -1}
		best_bin_out {Type O LastRead -1 FirstWrite 2}
		best_count_out {Type O LastRead -1 FirstWrite 2}}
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
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	gmem { m_axi {  { m_axi_gmem_AWVALID VALID 1 1 }  { m_axi_gmem_AWREADY READY 0 1 }  { m_axi_gmem_AWADDR ADDR 1 64 }  { m_axi_gmem_AWID ID 1 1 }  { m_axi_gmem_AWLEN SIZE 1 8 }  { m_axi_gmem_AWSIZE BURST 1 3 }  { m_axi_gmem_AWBURST LOCK 1 2 }  { m_axi_gmem_AWLOCK CACHE 1 2 }  { m_axi_gmem_AWCACHE PROT 1 4 }  { m_axi_gmem_AWPROT QOS 1 3 }  { m_axi_gmem_AWQOS REGION 1 4 }  { m_axi_gmem_AWREGION USER 1 4 }  { m_axi_gmem_AWUSER DATA 1 1 }  { m_axi_gmem_WVALID VALID 1 1 }  { m_axi_gmem_WREADY READY 0 1 }  { m_axi_gmem_WDATA FIFONUM 1 32 }  { m_axi_gmem_WSTRB STRB 1 4 }  { m_axi_gmem_WLAST LAST 1 1 }  { m_axi_gmem_WID ID 1 1 }  { m_axi_gmem_WUSER DATA 1 1 }  { m_axi_gmem_ARVALID VALID 1 1 }  { m_axi_gmem_ARREADY READY 0 1 }  { m_axi_gmem_ARADDR ADDR 1 64 }  { m_axi_gmem_ARID ID 1 1 }  { m_axi_gmem_ARLEN SIZE 1 8 }  { m_axi_gmem_ARSIZE BURST 1 3 }  { m_axi_gmem_ARBURST LOCK 1 2 }  { m_axi_gmem_ARLOCK CACHE 1 2 }  { m_axi_gmem_ARCACHE PROT 1 4 }  { m_axi_gmem_ARPROT QOS 1 3 }  { m_axi_gmem_ARQOS REGION 1 4 }  { m_axi_gmem_ARREGION USER 1 4 }  { m_axi_gmem_ARUSER DATA 1 1 }  { m_axi_gmem_RVALID VALID 0 1 }  { m_axi_gmem_RREADY READY 1 1 }  { m_axi_gmem_RDATA FIFONUM 0 32 }  { m_axi_gmem_RLAST LAST 0 1 }  { m_axi_gmem_RID ID 0 1 }  { m_axi_gmem_RUSER DATA 0 1 }  { m_axi_gmem_RRESP RESP 0 2 }  { m_axi_gmem_BVALID VALID 0 1 }  { m_axi_gmem_BREADY READY 1 1 }  { m_axi_gmem_BRESP RESP 0 2 }  { m_axi_gmem_BID ID 0 1 }  { m_axi_gmem_BUSER DATA 0 1 } } }
	in_u32_00 { axis {  { in_u32_00_TDATA in_data 0 32 }  { in_u32_00_TVALID in_vld 0 1 }  { in_u32_00_TREADY in_acc 1 1 } } }
	in_u32_01 { axis {  { in_u32_01_TDATA in_data 0 32 }  { in_u32_01_TVALID in_vld 0 1 }  { in_u32_01_TREADY in_acc 1 1 } } }
	in_u32_02 { axis {  { in_u32_02_TDATA in_data 0 32 }  { in_u32_02_TVALID in_vld 0 1 }  { in_u32_02_TREADY in_acc 1 1 } } }
	out_u16 { axis {  { out_u16_TDATA out_data 1 16 }  { out_u16_TVALID out_vld 1 1 }  { out_u16_TREADY out_acc 0 1 } } }
	request_out { axis {  { request_out_TDATA out_data 1 64 }  { request_out_TVALID out_vld 1 1 }  { request_out_TREADY out_acc 0 1 } } }
	response_in { axis {  { response_in_TDATA in_data 0 32 }  { response_in_TVALID in_vld 0 1 }  { response_in_TREADY in_acc 1 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict gmem { CHANNEL_NUM 0 BUNDLE gmem NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE WRITE_ONLY}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ gmem 64 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ gmem 64 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
