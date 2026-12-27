set moduleName anglefft_chooser
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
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
set C_modelName {anglefft_chooser}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ up_mask int 2048 regular {ap_stable 0} }
	{ down_mask int 2048 regular {ap_stable 0} }
	{ out_u16 int 16 regular {axi_s 1 volatile  { out_u16 Data } }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "up_mask", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "down_mask", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "out_u16", "interface" : "axis", "bitwidth" : 16, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 12
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ up_mask sc_in sc_lv 2048 signal 0 } 
	{ down_mask sc_in sc_lv 2048 signal 1 } 
	{ out_u16_TDATA sc_out sc_lv 16 signal 2 } 
	{ out_u16_TVALID sc_out sc_logic 1 outvld 2 } 
	{ out_u16_TREADY sc_in sc_logic 1 outacc 2 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "up_mask", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "up_mask", "role": "default" }} , 
 	{ "name": "down_mask", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "down_mask", "role": "default" }} , 
 	{ "name": "out_u16_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "out_u16", "role": "TDATA" }} , 
 	{ "name": "out_u16_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "out_u16", "role": "TVALID" }} , 
 	{ "name": "out_u16_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "out_u16", "role": "TREADY" }}  ]}

set ArgLastReadFirstWriteLatency {
	anglefft_chooser {
		up_mask {Type I LastRead 0 FirstWrite -1}
		down_mask {Type I LastRead 0 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}}
	anglefft_chooser_Pipeline_VITIS_LOOP_125_1 {
		down_mask {Type I LastRead 0 FirstWrite -1}
		up_mask {Type I LastRead 0 FirstWrite -1}
		out_u16 {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4101", "Max" : "4101"}
	, {"Name" : "Interval", "Min" : "4101", "Max" : "4101"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	up_mask { ap_stable {  { up_mask in_data 0 2048 } } }
	down_mask { ap_stable {  { down_mask in_data 0 2048 } } }
	out_u16 { axis {  { out_u16_TDATA out_data 1 16 }  { out_u16_TVALID out_vld 1 1 }  { out_u16_TREADY out_acc 0 1 } } }
}
