set moduleName correlation_cost_processor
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
set C_modelName {correlation_cost_processor}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict up_powers_0 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_0 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_powers_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ up_powers_0 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_1 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_2 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_3 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ up_powers_4 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_0 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_1 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_2 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_3 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ down_powers_4 int 32 regular {array 410 { 1 3 } 1 1 stable  }  }
	{ pair_corr int 32 regular {fifo 0 volatile }  }
	{ cost_corr int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "up_powers_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers_4", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "down_powers_4", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "pair_corr", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cost_corr", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 47
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ up_powers_0_address0 sc_out sc_lv 9 signal 0 } 
	{ up_powers_0_ce0 sc_out sc_logic 1 signal 0 } 
	{ up_powers_0_q0 sc_in sc_lv 32 signal 0 } 
	{ up_powers_1_address0 sc_out sc_lv 9 signal 1 } 
	{ up_powers_1_ce0 sc_out sc_logic 1 signal 1 } 
	{ up_powers_1_q0 sc_in sc_lv 32 signal 1 } 
	{ up_powers_2_address0 sc_out sc_lv 9 signal 2 } 
	{ up_powers_2_ce0 sc_out sc_logic 1 signal 2 } 
	{ up_powers_2_q0 sc_in sc_lv 32 signal 2 } 
	{ up_powers_3_address0 sc_out sc_lv 9 signal 3 } 
	{ up_powers_3_ce0 sc_out sc_logic 1 signal 3 } 
	{ up_powers_3_q0 sc_in sc_lv 32 signal 3 } 
	{ up_powers_4_address0 sc_out sc_lv 9 signal 4 } 
	{ up_powers_4_ce0 sc_out sc_logic 1 signal 4 } 
	{ up_powers_4_q0 sc_in sc_lv 32 signal 4 } 
	{ down_powers_0_address0 sc_out sc_lv 9 signal 5 } 
	{ down_powers_0_ce0 sc_out sc_logic 1 signal 5 } 
	{ down_powers_0_q0 sc_in sc_lv 32 signal 5 } 
	{ down_powers_1_address0 sc_out sc_lv 9 signal 6 } 
	{ down_powers_1_ce0 sc_out sc_logic 1 signal 6 } 
	{ down_powers_1_q0 sc_in sc_lv 32 signal 6 } 
	{ down_powers_2_address0 sc_out sc_lv 9 signal 7 } 
	{ down_powers_2_ce0 sc_out sc_logic 1 signal 7 } 
	{ down_powers_2_q0 sc_in sc_lv 32 signal 7 } 
	{ down_powers_3_address0 sc_out sc_lv 9 signal 8 } 
	{ down_powers_3_ce0 sc_out sc_logic 1 signal 8 } 
	{ down_powers_3_q0 sc_in sc_lv 32 signal 8 } 
	{ down_powers_4_address0 sc_out sc_lv 9 signal 9 } 
	{ down_powers_4_ce0 sc_out sc_logic 1 signal 9 } 
	{ down_powers_4_q0 sc_in sc_lv 32 signal 9 } 
	{ pair_corr_dout sc_in sc_lv 32 signal 10 } 
	{ pair_corr_empty_n sc_in sc_logic 1 signal 10 } 
	{ pair_corr_read sc_out sc_logic 1 signal 10 } 
	{ pair_corr_num_data_valid sc_in sc_lv 5 signal 10 } 
	{ pair_corr_fifo_cap sc_in sc_lv 5 signal 10 } 
	{ cost_corr_din sc_out sc_lv 64 signal 11 } 
	{ cost_corr_full_n sc_in sc_logic 1 signal 11 } 
	{ cost_corr_write sc_out sc_logic 1 signal 11 } 
	{ cost_corr_num_data_valid sc_in sc_lv 32 signal 11 } 
	{ cost_corr_fifo_cap sc_in sc_lv 32 signal 11 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "up_powers_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_0", "role": "address0" }} , 
 	{ "name": "up_powers_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_0", "role": "ce0" }} , 
 	{ "name": "up_powers_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_0", "role": "q0" }} , 
 	{ "name": "up_powers_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_1", "role": "address0" }} , 
 	{ "name": "up_powers_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_1", "role": "ce0" }} , 
 	{ "name": "up_powers_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_1", "role": "q0" }} , 
 	{ "name": "up_powers_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_2", "role": "address0" }} , 
 	{ "name": "up_powers_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_2", "role": "ce0" }} , 
 	{ "name": "up_powers_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_2", "role": "q0" }} , 
 	{ "name": "up_powers_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_3", "role": "address0" }} , 
 	{ "name": "up_powers_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_3", "role": "ce0" }} , 
 	{ "name": "up_powers_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_3", "role": "q0" }} , 
 	{ "name": "up_powers_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_4", "role": "address0" }} , 
 	{ "name": "up_powers_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_4", "role": "ce0" }} , 
 	{ "name": "up_powers_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_4", "role": "q0" }} , 
 	{ "name": "down_powers_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_0", "role": "address0" }} , 
 	{ "name": "down_powers_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_0", "role": "ce0" }} , 
 	{ "name": "down_powers_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_0", "role": "q0" }} , 
 	{ "name": "down_powers_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_1", "role": "address0" }} , 
 	{ "name": "down_powers_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_1", "role": "ce0" }} , 
 	{ "name": "down_powers_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_1", "role": "q0" }} , 
 	{ "name": "down_powers_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_2", "role": "address0" }} , 
 	{ "name": "down_powers_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_2", "role": "ce0" }} , 
 	{ "name": "down_powers_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_2", "role": "q0" }} , 
 	{ "name": "down_powers_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_3", "role": "address0" }} , 
 	{ "name": "down_powers_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_3", "role": "ce0" }} , 
 	{ "name": "down_powers_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_3", "role": "q0" }} , 
 	{ "name": "down_powers_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_4", "role": "address0" }} , 
 	{ "name": "down_powers_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_4", "role": "ce0" }} , 
 	{ "name": "down_powers_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_4", "role": "q0" }} , 
 	{ "name": "pair_corr_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pair_corr", "role": "dout" }} , 
 	{ "name": "pair_corr_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_corr", "role": "empty_n" }} , 
 	{ "name": "pair_corr_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pair_corr", "role": "read" }} , 
 	{ "name": "pair_corr_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_corr", "role": "num_data_valid" }} , 
 	{ "name": "pair_corr_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "pair_corr", "role": "fifo_cap" }} , 
 	{ "name": "cost_corr_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "cost_corr", "role": "din" }} , 
 	{ "name": "cost_corr_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_corr", "role": "full_n" }} , 
 	{ "name": "cost_corr_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cost_corr", "role": "write" }} , 
 	{ "name": "cost_corr_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "cost_corr", "role": "num_data_valid" }} , 
 	{ "name": "cost_corr_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "cost_corr", "role": "fifo_cap" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		p_down_out {Type O LastRead -1 FirstWrite 50}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	up_powers_0 { ap_stable {  { up_powers_0_address0 mem_address 1 9 }  { up_powers_0_ce0 mem_ce 1 1 }  { up_powers_0_q0 mem_dout 0 32 } } }
	up_powers_1 { ap_stable {  { up_powers_1_address0 mem_address 1 9 }  { up_powers_1_ce0 mem_ce 1 1 }  { up_powers_1_q0 mem_dout 0 32 } } }
	up_powers_2 { ap_stable {  { up_powers_2_address0 mem_address 1 9 }  { up_powers_2_ce0 mem_ce 1 1 }  { up_powers_2_q0 mem_dout 0 32 } } }
	up_powers_3 { ap_stable {  { up_powers_3_address0 mem_address 1 9 }  { up_powers_3_ce0 mem_ce 1 1 }  { up_powers_3_q0 mem_dout 0 32 } } }
	up_powers_4 { ap_stable {  { up_powers_4_address0 mem_address 1 9 }  { up_powers_4_ce0 mem_ce 1 1 }  { up_powers_4_q0 mem_dout 0 32 } } }
	down_powers_0 { ap_stable {  { down_powers_0_address0 mem_address 1 9 }  { down_powers_0_ce0 mem_ce 1 1 }  { down_powers_0_q0 mem_dout 0 32 } } }
	down_powers_1 { ap_stable {  { down_powers_1_address0 mem_address 1 9 }  { down_powers_1_ce0 mem_ce 1 1 }  { down_powers_1_q0 mem_dout 0 32 } } }
	down_powers_2 { ap_stable {  { down_powers_2_address0 mem_address 1 9 }  { down_powers_2_ce0 mem_ce 1 1 }  { down_powers_2_q0 mem_dout 0 32 } } }
	down_powers_3 { ap_stable {  { down_powers_3_address0 mem_address 1 9 }  { down_powers_3_ce0 mem_ce 1 1 }  { down_powers_3_q0 mem_dout 0 32 } } }
	down_powers_4 { ap_stable {  { down_powers_4_address0 mem_address 1 9 }  { down_powers_4_ce0 mem_ce 1 1 }  { down_powers_4_q0 mem_dout 0 32 } } }
	pair_corr { ap_fifo {  { pair_corr_dout fifo_data_out 0 32 }  { pair_corr_empty_n fifo_status_empty 0 1 }  { pair_corr_read fifo_data_in 1 1 }  { pair_corr_num_data_valid fifo_update 0 5 }  { pair_corr_fifo_cap fifo_data 0 5 } } }
	cost_corr { ap_fifo {  { cost_corr_din fifo_data_out 1 64 }  { cost_corr_full_n fifo_status_empty 0 1 }  { cost_corr_write fifo_data_in 1 1 }  { cost_corr_num_data_valid fifo_update 0 32 }  { cost_corr_fifo_cap fifo_data 0 32 } } }
}
