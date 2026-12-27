set moduleName angle_cost_processor_Pipeline_VITIS_LOOP_159_3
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
set C_modelName {angle_cost_processor_Pipeline_VITIS_LOOP_159_3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ zext_ln155 int 7 regular  }
	{ max_cor float 32 regular  }
	{ down_hi int 7 regular  }
	{ mask_3 int 128 regular  }
	{ empty_50 int 7 regular  }
	{ empty int 16 regular  }
	{ request_out int 64 regular {axi_s 1 volatile  { request_out Data } }  }
	{ response_in int 32 regular {axi_s 0 volatile  { response_in Data } }  }
	{ tmp_37 int 16 regular  }
	{ max_cor_1_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "zext_ln155", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "max_cor", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_hi", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "mask_3", "interface" : "wire", "bitwidth" : 128, "direction" : "READONLY"} , 
 	{ "Name" : "empty_50", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "request_out", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "response_in", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "tmp_37", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "max_cor_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 21
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ response_in_TVALID sc_in sc_logic 1 invld 7 } 
	{ request_out_TREADY sc_in sc_logic 1 outacc 6 } 
	{ zext_ln155 sc_in sc_lv 7 signal 0 } 
	{ max_cor sc_in sc_lv 32 signal 1 } 
	{ down_hi sc_in sc_lv 7 signal 2 } 
	{ mask_3 sc_in sc_lv 128 signal 3 } 
	{ empty_50 sc_in sc_lv 7 signal 4 } 
	{ empty sc_in sc_lv 16 signal 5 } 
	{ request_out_TDATA sc_out sc_lv 64 signal 6 } 
	{ request_out_TVALID sc_out sc_logic 1 outvld 6 } 
	{ response_in_TDATA sc_in sc_lv 32 signal 7 } 
	{ response_in_TREADY sc_out sc_logic 1 inacc 7 } 
	{ tmp_37 sc_in sc_lv 16 signal 8 } 
	{ max_cor_1_out sc_out sc_lv 32 signal 9 } 
	{ max_cor_1_out_ap_vld sc_out sc_logic 1 outvld 9 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "response_in_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "response_in", "role": "TVALID" }} , 
 	{ "name": "request_out_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "request_out", "role": "TREADY" }} , 
 	{ "name": "zext_ln155", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "zext_ln155", "role": "default" }} , 
 	{ "name": "max_cor", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "max_cor", "role": "default" }} , 
 	{ "name": "down_hi", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "down_hi", "role": "default" }} , 
 	{ "name": "mask_3", "direction": "in", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "mask_3", "role": "default" }} , 
 	{ "name": "empty_50", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "empty_50", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "request_out_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "request_out", "role": "TDATA" }} , 
 	{ "name": "request_out_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "request_out", "role": "TVALID" }} , 
 	{ "name": "response_in_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "response_in", "role": "TDATA" }} , 
 	{ "name": "response_in_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "response_in", "role": "TREADY" }} , 
 	{ "name": "tmp_37", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "tmp_37", "role": "default" }} , 
 	{ "name": "max_cor_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "max_cor_1_out", "role": "default" }} , 
 	{ "name": "max_cor_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "max_cor_1_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		max_cor_1_out {Type O LastRead -1 FirstWrite 41}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	zext_ln155 { ap_none {  { zext_ln155 in_data 0 7 } } }
	max_cor { ap_none {  { max_cor in_data 0 32 } } }
	down_hi { ap_none {  { down_hi in_data 0 7 } } }
	mask_3 { ap_none {  { mask_3 in_data 0 128 } } }
	empty_50 { ap_none {  { empty_50 in_data 0 7 } } }
	empty { ap_none {  { empty in_data 0 16 } } }
	request_out { axis {  { request_out_TREADY out_acc 0 1 }  { request_out_TDATA out_data 1 64 }  { request_out_TVALID out_vld 1 1 } } }
	response_in { axis {  { response_in_TVALID in_vld 0 1 }  { response_in_TDATA in_data 0 32 }  { response_in_TREADY in_acc 1 1 } } }
	tmp_37 { ap_none {  { tmp_37 in_data 0 16 } } }
	max_cor_1_out { ap_vld {  { max_cor_1_out out_data 1 32 }  { max_cor_1_out_ap_vld out_vld 1 1 } } }
}
