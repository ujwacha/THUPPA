set moduleName pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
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
set C_modelName {pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict down_acc { MEM_WIDTH 64 MEM_SIZE 16384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ in_u32_02 int 32 regular {axi_s 0 volatile  { in_u32_02 Data } }  }
	{ down_acc int 64 regular {array 2048 { 0 1 } 1 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "in_u32_02", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_acc", "interface" : "memory", "bitwidth" : 64, "direction" : "READWRITE"} ]}
# RTL Port declarations: 
set portNum 16
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ in_u32_02_TVALID sc_in sc_logic 1 invld 0 } 
	{ in_u32_02_TDATA sc_in sc_lv 32 signal 0 } 
	{ in_u32_02_TREADY sc_out sc_logic 1 inacc 0 } 
	{ down_acc_address0 sc_out sc_lv 11 signal 1 } 
	{ down_acc_ce0 sc_out sc_logic 1 signal 1 } 
	{ down_acc_we0 sc_out sc_logic 1 signal 1 } 
	{ down_acc_d0 sc_out sc_lv 64 signal 1 } 
	{ down_acc_address1 sc_out sc_lv 11 signal 1 } 
	{ down_acc_ce1 sc_out sc_logic 1 signal 1 } 
	{ down_acc_q1 sc_in sc_lv 64 signal 1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "in_u32_02_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in_u32_02", "role": "TVALID" }} , 
 	{ "name": "in_u32_02_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "in_u32_02", "role": "TDATA" }} , 
 	{ "name": "in_u32_02_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in_u32_02", "role": "TREADY" }} , 
 	{ "name": "down_acc_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_acc", "role": "address0" }} , 
 	{ "name": "down_acc_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_acc", "role": "ce0" }} , 
 	{ "name": "down_acc_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_acc", "role": "we0" }} , 
 	{ "name": "down_acc_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "down_acc", "role": "d0" }} , 
 	{ "name": "down_acc_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_acc", "role": "address1" }} , 
 	{ "name": "down_acc_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_acc", "role": "ce1" }} , 
 	{ "name": "down_acc_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "down_acc", "role": "q1" }}  ]}

set ArgLastReadFirstWriteLatency {
	pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22 {
		in_u32_02 {Type I LastRead 1 FirstWrite -1}
		down_acc {Type IO LastRead 3 FirstWrite 5}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "262150", "Max" : "262150"}
	, {"Name" : "Interval", "Min" : "262145", "Max" : "262145"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	in_u32_02 { axis {  { in_u32_02_TVALID in_vld 0 1 }  { in_u32_02_TDATA in_data 0 32 }  { in_u32_02_TREADY in_acc 1 1 } } }
	down_acc { ap_memory {  { down_acc_address0 mem_address 1 11 }  { down_acc_ce0 mem_ce 1 1 }  { down_acc_we0 mem_we 1 1 }  { down_acc_d0 mem_din 1 64 }  { down_acc_address1 MemPortADDR2 1 11 }  { down_acc_ce1 MemPortCE2 1 1 }  { down_acc_q1 MemPortDOUT2 0 64 } } }
}
