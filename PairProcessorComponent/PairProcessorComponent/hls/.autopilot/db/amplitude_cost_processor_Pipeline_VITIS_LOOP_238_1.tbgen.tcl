set moduleName amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1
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
set C_modelName {amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict up_powers { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ pair_amp int 32 regular {fifo 0 volatile }  }
	{ up_powers int 32 regular {array 2048 { 1 3 } 1 1 stable  }  }
	{ down_powers int 32 regular {array 2048 { 1 3 } 1 1 stable  }  }
	{ cost_amp int 64 regular {fifo 1 volatile }  }
	{ p_down_out int 16 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "pair_amp", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cost_amp", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_down_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 24
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ pair_amp_dout sc_in sc_lv 32 signal 0 } 
	{ pair_amp_empty_n sc_in sc_logic 1 signal 0 } 
	{ pair_amp_read sc_out sc_logic 1 signal 0 } 
	{ pair_amp_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ pair_amp_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ cost_amp_din sc_out sc_lv 64 signal 3 } 
	{ cost_amp_full_n sc_in sc_logic 1 signal 3 } 
	{ cost_amp_write sc_out sc_logic 1 signal 3 } 
	{ cost_amp_num_data_valid sc_in sc_lv 32 signal 3 } 
	{ cost_amp_fifo_cap sc_in sc_lv 32 signal 3 } 
	{ up_powers_address0 sc_out sc_lv 11 signal 1 } 
	{ up_powers_ce0 sc_out sc_logic 1 signal 1 } 
	{ up_powers_q0 sc_in sc_lv 32 signal 1 } 
	{ down_powers_address0 sc_out sc_lv 11 signal 2 } 
	{ down_powers_ce0 sc_out sc_logic 1 signal 2 } 
	{ down_powers_q0 sc_in sc_lv 32 signal 2 } 
	{ p_down_out sc_out sc_lv 16 signal 4 } 
	{ p_down_out_ap_vld sc_out sc_logic 1 outvld 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "pair_amp_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_amp", "role": "dout" }} , 
 	{ "name": "pair_amp_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_amp", "role": "empty_n" }} , 
 	{ "name": "pair_amp_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_amp", "role": "read" }} , 
 	{ "name": "pair_amp_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_amp", "role": "num_data_valid" }} , 
 	{ "name": "pair_amp_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_amp", "role": "fifo_cap" }} , 
 	{ "name": "cost_amp_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "cost_amp", "role": "din" }} , 
 	{ "name": "cost_amp_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_amp", "role": "full_n" }} , 
 	{ "name": "cost_amp_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_amp", "role": "write" }} , 
 	{ "name": "cost_amp_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "cost_amp", "role": "num_data_valid" }} , 
 	{ "name": "cost_amp_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "cost_amp", "role": "fifo_cap" }} , 
 	{ "name": "up_powers_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_powers", "role": "address0" }} , 
 	{ "name": "up_powers_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers", "role": "ce0" }} , 
 	{ "name": "up_powers_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers", "role": "q0" }} , 
 	{ "name": "down_powers_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_powers", "role": "address0" }} , 
 	{ "name": "down_powers_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers", "role": "ce0" }} , 
 	{ "name": "down_powers_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers", "role": "q0" }} , 
 	{ "name": "p_down_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_down_out", "role": "default" }} , 
 	{ "name": "p_down_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_down_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
	amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1 {
		pair_amp {Type I LastRead 0 FirstWrite -1}
		up_powers {Type I LastRead 0 FirstWrite -1}
		down_powers {Type I LastRead 0 FirstWrite -1}
		cost_amp {Type O LastRead -1 FirstWrite 17}
		p_down_out {Type O LastRead -1 FirstWrite 16}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	pair_amp { ap_fifo {  { pair_amp_dout fifo_data_out 0 32 }  { pair_amp_empty_n fifo_status_empty 0 1 }  { pair_amp_read fifo_data_in 1 1 }  { pair_amp_num_data_valid fifo_update 0 5 }  { pair_amp_fifo_cap fifo_data 0 5 } } }
	up_powers { ap_stable {  { up_powers_address0 mem_address 1 11 }  { up_powers_ce0 mem_ce 1 1 }  { up_powers_q0 mem_dout 0 32 } } }
	down_powers { ap_stable {  { down_powers_address0 mem_address 1 11 }  { down_powers_ce0 mem_ce 1 1 }  { down_powers_q0 mem_dout 0 32 } } }
	cost_amp { ap_fifo {  { cost_amp_din fifo_data_out 1 64 }  { cost_amp_full_n fifo_status_empty 0 1 }  { cost_amp_write fifo_data_in 1 1 }  { cost_amp_num_data_valid fifo_update 0 32 }  { cost_amp_fifo_cap fifo_data 0 32 } } }
	p_down_out { ap_vld {  { p_down_out out_data 1 16 }  { p_down_out_ap_vld out_vld 1 1 } } }
}
