set moduleName angle_cost_processor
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
set C_modelName {angle_cost_processor}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ request_out int 64 regular {axi_s 1 volatile  { request_out Data } }  }
	{ response_in int 32 regular {axi_s 0 volatile  { response_in Data } }  }
	{ pair_angle int 32 regular {fifo 0 volatile }  }
	{ cost_angle int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "request_out", "interface" : "axis", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "response_in", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "pair_angle", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cost_angle", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 26
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ start_full_n sc_in sc_logic 1 signal -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ start_out sc_out sc_logic 1 signal -1 } 
	{ start_write sc_out sc_logic 1 signal -1 } 
	{ request_out_TDATA sc_out sc_lv 64 signal 0 } 
	{ request_out_TVALID sc_out sc_logic 1 outvld 0 } 
	{ request_out_TREADY sc_in sc_logic 1 outacc 0 } 
	{ response_in_TDATA sc_in sc_lv 32 signal 1 } 
	{ response_in_TVALID sc_in sc_logic 1 invld 1 } 
	{ response_in_TREADY sc_out sc_logic 1 inacc 1 } 
	{ pair_angle_dout sc_in sc_lv 32 signal 2 } 
	{ pair_angle_empty_n sc_in sc_logic 1 signal 2 } 
	{ pair_angle_read sc_out sc_logic 1 signal 2 } 
	{ pair_angle_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ pair_angle_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ cost_angle_din sc_out sc_lv 64 signal 3 } 
	{ cost_angle_full_n sc_in sc_logic 1 signal 3 } 
	{ cost_angle_write sc_out sc_logic 1 signal 3 } 
	{ cost_angle_num_data_valid sc_in sc_lv 5 signal 3 } 
	{ cost_angle_fifo_cap sc_in sc_lv 5 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "start_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_full_n", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "start_out", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_out", "role": "default" }} , 
 	{ "name": "start_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_write", "role": "default" }} , 
 	{ "name": "request_out_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "request_out", "role": "TDATA" }} , 
 	{ "name": "request_out_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "request_out", "role": "TVALID" }} , 
 	{ "name": "request_out_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "request_out", "role": "TREADY" }} , 
 	{ "name": "response_in_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "response_in", "role": "TDATA" }} , 
 	{ "name": "response_in_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "response_in", "role": "TVALID" }} , 
 	{ "name": "response_in_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "response_in", "role": "TREADY" }} , 
 	{ "name": "pair_angle_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_angle", "role": "dout" }} , 
 	{ "name": "pair_angle_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_angle", "role": "empty_n" }} , 
 	{ "name": "pair_angle_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_angle", "role": "read" }} , 
 	{ "name": "pair_angle_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_angle", "role": "num_data_valid" }} , 
 	{ "name": "pair_angle_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_angle", "role": "fifo_cap" }} , 
 	{ "name": "cost_angle_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "cost_angle", "role": "din" }} , 
 	{ "name": "cost_angle_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_angle", "role": "full_n" }} , 
 	{ "name": "cost_angle_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_angle", "role": "write" }} , 
 	{ "name": "cost_angle_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "cost_angle", "role": "num_data_valid" }} , 
 	{ "name": "cost_angle_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "cost_angle", "role": "fifo_cap" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		max_cor_1_out {Type O LastRead -1 FirstWrite 41}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	request_out { axis {  { request_out_TDATA out_data 1 64 }  { request_out_TVALID out_vld 1 1 }  { request_out_TREADY out_acc 0 1 } } }
	response_in { axis {  { response_in_TDATA in_data 0 32 }  { response_in_TVALID in_vld 0 1 }  { response_in_TREADY in_acc 1 1 } } }
	pair_angle { ap_fifo {  { pair_angle_dout fifo_data_out 0 32 }  { pair_angle_empty_n fifo_status_empty 0 1 }  { pair_angle_read fifo_data_in 1 1 }  { pair_angle_num_data_valid fifo_update 0 5 }  { pair_angle_fifo_cap fifo_data 0 5 } } }
	cost_angle { ap_fifo {  { cost_angle_din fifo_data_out 1 64 }  { cost_angle_full_n fifo_status_empty 0 1 }  { cost_angle_write fifo_data_in 1 1 }  { cost_angle_num_data_valid fifo_update 0 5 }  { cost_angle_fifo_cap fifo_data 0 5 } } }
}
