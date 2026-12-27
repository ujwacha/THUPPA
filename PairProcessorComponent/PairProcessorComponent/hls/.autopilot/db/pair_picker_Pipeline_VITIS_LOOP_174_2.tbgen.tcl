set moduleName pair_picker_Pipeline_VITIS_LOOP_174_2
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
set C_modelName {pair_picker_Pipeline_VITIS_LOOP_174_2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ i_cast2 int 11 regular  }
	{ j_cast3 int 11 regular  }
	{ sub_ln174 int 12 regular  }
	{ up_mask int 2048 regular {ap_stable 0} }
	{ down_mask int 2048 regular {ap_stable 0} }
	{ pair_angle int 32 regular {fifo 1 volatile }  }
	{ pair_corr int 32 regular {fifo 1 volatile }  }
	{ pair_amp int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "i_cast2", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "j_cast3", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "sub_ln174", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "up_mask", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "down_mask", "interface" : "wire", "bitwidth" : 2048, "direction" : "READONLY"} , 
 	{ "Name" : "pair_angle", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "pair_corr", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "pair_amp", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 26
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ pair_angle_din sc_out sc_lv 32 signal 5 } 
	{ pair_angle_full_n sc_in sc_logic 1 signal 5 } 
	{ pair_angle_write sc_out sc_logic 1 signal 5 } 
	{ pair_angle_num_data_valid sc_in sc_lv 32 signal 5 } 
	{ pair_angle_fifo_cap sc_in sc_lv 32 signal 5 } 
	{ pair_corr_din sc_out sc_lv 32 signal 6 } 
	{ pair_corr_full_n sc_in sc_logic 1 signal 6 } 
	{ pair_corr_write sc_out sc_logic 1 signal 6 } 
	{ pair_corr_num_data_valid sc_in sc_lv 32 signal 6 } 
	{ pair_corr_fifo_cap sc_in sc_lv 32 signal 6 } 
	{ pair_amp_din sc_out sc_lv 32 signal 7 } 
	{ pair_amp_full_n sc_in sc_logic 1 signal 7 } 
	{ pair_amp_write sc_out sc_logic 1 signal 7 } 
	{ pair_amp_num_data_valid sc_in sc_lv 32 signal 7 } 
	{ pair_amp_fifo_cap sc_in sc_lv 32 signal 7 } 
	{ i_cast2 sc_in sc_lv 11 signal 0 } 
	{ j_cast3 sc_in sc_lv 11 signal 1 } 
	{ sub_ln174 sc_in sc_lv 12 signal 2 } 
	{ up_mask sc_in sc_lv 2048 signal 3 } 
	{ down_mask sc_in sc_lv 2048 signal 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "pair_angle_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_angle", "role": "din" }} , 
 	{ "name": "pair_angle_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_angle", "role": "full_n" }} , 
 	{ "name": "pair_angle_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_angle", "role": "write" }} , 
 	{ "name": "pair_angle_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_angle", "role": "num_data_valid" }} , 
 	{ "name": "pair_angle_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_angle", "role": "fifo_cap" }} , 
 	{ "name": "pair_corr_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_corr", "role": "din" }} , 
 	{ "name": "pair_corr_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_corr", "role": "full_n" }} , 
 	{ "name": "pair_corr_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_corr", "role": "write" }} , 
 	{ "name": "pair_corr_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_corr", "role": "num_data_valid" }} , 
 	{ "name": "pair_corr_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_corr", "role": "fifo_cap" }} , 
 	{ "name": "pair_amp_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_amp", "role": "din" }} , 
 	{ "name": "pair_amp_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_amp", "role": "full_n" }} , 
 	{ "name": "pair_amp_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_amp", "role": "write" }} , 
 	{ "name": "pair_amp_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_amp", "role": "num_data_valid" }} , 
 	{ "name": "pair_amp_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_amp", "role": "fifo_cap" }} , 
 	{ "name": "i_cast2", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "i_cast2", "role": "default" }} , 
 	{ "name": "j_cast3", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "j_cast3", "role": "default" }} , 
 	{ "name": "sub_ln174", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "sub_ln174", "role": "default" }} , 
 	{ "name": "up_mask", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "up_mask", "role": "default" }} , 
 	{ "name": "down_mask", "direction": "in", "datatype": "sc_lv", "bitwidth":2048, "type": "signal", "bundle":{"name": "down_mask", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	pair_picker_Pipeline_VITIS_LOOP_174_2 {
		i_cast2 {Type I LastRead 0 FirstWrite -1}
		j_cast3 {Type I LastRead 0 FirstWrite -1}
		sub_ln174 {Type I LastRead 0 FirstWrite -1}
		up_mask {Type I LastRead 0 FirstWrite -1}
		down_mask {Type I LastRead 0 FirstWrite -1}
		pair_angle {Type O LastRead -1 FirstWrite 2}
		pair_corr {Type O LastRead -1 FirstWrite 2}
		pair_amp {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	i_cast2 { ap_none {  { i_cast2 in_data 0 11 } } }
	j_cast3 { ap_none {  { j_cast3 in_data 0 11 } } }
	sub_ln174 { ap_none {  { sub_ln174 in_data 0 12 } } }
	up_mask { ap_stable {  { up_mask in_data 0 2048 } } }
	down_mask { ap_stable {  { down_mask in_data 0 2048 } } }
	pair_angle { ap_fifo {  { pair_angle_din fifo_data_out 1 32 }  { pair_angle_full_n fifo_status_empty 0 1 }  { pair_angle_write fifo_data_in 1 1 }  { pair_angle_num_data_valid fifo_update 0 32 }  { pair_angle_fifo_cap fifo_data 0 32 } } }
	pair_corr { ap_fifo {  { pair_corr_din fifo_data_out 1 32 }  { pair_corr_full_n fifo_status_empty 0 1 }  { pair_corr_write fifo_data_in 1 1 }  { pair_corr_num_data_valid fifo_update 0 32 }  { pair_corr_fifo_cap fifo_data 0 32 } } }
	pair_amp { ap_fifo {  { pair_amp_din fifo_data_out 1 32 }  { pair_amp_full_n fifo_status_empty 0 1 }  { pair_amp_write fifo_data_in 1 1 }  { pair_amp_num_data_valid fifo_update 0 32 }  { pair_amp_fifo_cap fifo_data 0 32 } } }
}
