set moduleName pair_processor_kernel_Pipeline_VITIS_LOOP_103_1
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
set C_modelName {pair_processor_kernel_Pipeline_VITIS_LOOP_103_1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict up_powers_amp { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_amp { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_corr_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_corr_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_corr_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_corr_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers_corr { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_powers_corr_4 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_powers_corr_3 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_powers_corr_2 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_powers_corr_1 { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_powers_corr { MEM_WIDTH 32 MEM_SIZE 1640 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict up_acc { MEM_WIDTH 64 MEM_SIZE 16384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict down_acc { MEM_WIDTH 64 MEM_SIZE 16384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict up_powers { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict cw_acc { MEM_WIDTH 64 MEM_SIZE 16384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict cw_powers { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict down_powers { MEM_WIDTH 32 MEM_SIZE 8192 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ up_powers_amp int 32 regular {array 2048 { 0 3 } 0 1 }  }
	{ down_powers_amp int 32 regular {array 2048 { 0 3 } 0 1 }  }
	{ down_powers_corr_4 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ down_powers_corr_3 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ down_powers_corr_2 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ down_powers_corr_1 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ down_powers_corr int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_powers_corr_4 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_powers_corr_3 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_powers_corr_2 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_powers_corr_1 int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_powers_corr int 32 regular {array 410 { 0 3 } 0 1 }  }
	{ up_acc int 64 regular {array 2048 { 1 3 } 1 1 }  }
	{ down_acc int 64 regular {array 2048 { 1 3 } 1 1 }  }
	{ up_powers int 32 regular {array 2048 { 0 3 } 0 1 }  }
	{ cw_acc int 64 regular {array 2048 { 1 3 } 1 1 }  }
	{ cw_powers int 32 regular {array 2048 { 0 3 } 0 1 }  }
	{ down_powers int 32 regular {array 2048 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "up_powers_amp", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_amp", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_corr_4", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_corr_3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_corr_2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_corr_1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers_corr", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_powers_corr_4", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_powers_corr_3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_powers_corr_2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_powers_corr_1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_powers_corr", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "up_acc", "interface" : "memory", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "down_acc", "interface" : "memory", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "up_powers", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "cw_acc", "interface" : "memory", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "cw_powers", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "down_powers", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 75
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ up_powers_amp_address0 sc_out sc_lv 11 signal 0 } 
	{ up_powers_amp_ce0 sc_out sc_logic 1 signal 0 } 
	{ up_powers_amp_we0 sc_out sc_logic 1 signal 0 } 
	{ up_powers_amp_d0 sc_out sc_lv 32 signal 0 } 
	{ down_powers_amp_address0 sc_out sc_lv 11 signal 1 } 
	{ down_powers_amp_ce0 sc_out sc_logic 1 signal 1 } 
	{ down_powers_amp_we0 sc_out sc_logic 1 signal 1 } 
	{ down_powers_amp_d0 sc_out sc_lv 32 signal 1 } 
	{ down_powers_corr_4_address0 sc_out sc_lv 9 signal 2 } 
	{ down_powers_corr_4_ce0 sc_out sc_logic 1 signal 2 } 
	{ down_powers_corr_4_we0 sc_out sc_logic 1 signal 2 } 
	{ down_powers_corr_4_d0 sc_out sc_lv 32 signal 2 } 
	{ down_powers_corr_3_address0 sc_out sc_lv 9 signal 3 } 
	{ down_powers_corr_3_ce0 sc_out sc_logic 1 signal 3 } 
	{ down_powers_corr_3_we0 sc_out sc_logic 1 signal 3 } 
	{ down_powers_corr_3_d0 sc_out sc_lv 32 signal 3 } 
	{ down_powers_corr_2_address0 sc_out sc_lv 9 signal 4 } 
	{ down_powers_corr_2_ce0 sc_out sc_logic 1 signal 4 } 
	{ down_powers_corr_2_we0 sc_out sc_logic 1 signal 4 } 
	{ down_powers_corr_2_d0 sc_out sc_lv 32 signal 4 } 
	{ down_powers_corr_1_address0 sc_out sc_lv 9 signal 5 } 
	{ down_powers_corr_1_ce0 sc_out sc_logic 1 signal 5 } 
	{ down_powers_corr_1_we0 sc_out sc_logic 1 signal 5 } 
	{ down_powers_corr_1_d0 sc_out sc_lv 32 signal 5 } 
	{ down_powers_corr_address0 sc_out sc_lv 9 signal 6 } 
	{ down_powers_corr_ce0 sc_out sc_logic 1 signal 6 } 
	{ down_powers_corr_we0 sc_out sc_logic 1 signal 6 } 
	{ down_powers_corr_d0 sc_out sc_lv 32 signal 6 } 
	{ up_powers_corr_4_address0 sc_out sc_lv 9 signal 7 } 
	{ up_powers_corr_4_ce0 sc_out sc_logic 1 signal 7 } 
	{ up_powers_corr_4_we0 sc_out sc_logic 1 signal 7 } 
	{ up_powers_corr_4_d0 sc_out sc_lv 32 signal 7 } 
	{ up_powers_corr_3_address0 sc_out sc_lv 9 signal 8 } 
	{ up_powers_corr_3_ce0 sc_out sc_logic 1 signal 8 } 
	{ up_powers_corr_3_we0 sc_out sc_logic 1 signal 8 } 
	{ up_powers_corr_3_d0 sc_out sc_lv 32 signal 8 } 
	{ up_powers_corr_2_address0 sc_out sc_lv 9 signal 9 } 
	{ up_powers_corr_2_ce0 sc_out sc_logic 1 signal 9 } 
	{ up_powers_corr_2_we0 sc_out sc_logic 1 signal 9 } 
	{ up_powers_corr_2_d0 sc_out sc_lv 32 signal 9 } 
	{ up_powers_corr_1_address0 sc_out sc_lv 9 signal 10 } 
	{ up_powers_corr_1_ce0 sc_out sc_logic 1 signal 10 } 
	{ up_powers_corr_1_we0 sc_out sc_logic 1 signal 10 } 
	{ up_powers_corr_1_d0 sc_out sc_lv 32 signal 10 } 
	{ up_powers_corr_address0 sc_out sc_lv 9 signal 11 } 
	{ up_powers_corr_ce0 sc_out sc_logic 1 signal 11 } 
	{ up_powers_corr_we0 sc_out sc_logic 1 signal 11 } 
	{ up_powers_corr_d0 sc_out sc_lv 32 signal 11 } 
	{ up_acc_address0 sc_out sc_lv 11 signal 12 } 
	{ up_acc_ce0 sc_out sc_logic 1 signal 12 } 
	{ up_acc_q0 sc_in sc_lv 64 signal 12 } 
	{ down_acc_address0 sc_out sc_lv 11 signal 13 } 
	{ down_acc_ce0 sc_out sc_logic 1 signal 13 } 
	{ down_acc_q0 sc_in sc_lv 64 signal 13 } 
	{ up_powers_address0 sc_out sc_lv 11 signal 14 } 
	{ up_powers_ce0 sc_out sc_logic 1 signal 14 } 
	{ up_powers_we0 sc_out sc_logic 1 signal 14 } 
	{ up_powers_d0 sc_out sc_lv 32 signal 14 } 
	{ cw_acc_address0 sc_out sc_lv 11 signal 15 } 
	{ cw_acc_ce0 sc_out sc_logic 1 signal 15 } 
	{ cw_acc_q0 sc_in sc_lv 64 signal 15 } 
	{ cw_powers_address0 sc_out sc_lv 11 signal 16 } 
	{ cw_powers_ce0 sc_out sc_logic 1 signal 16 } 
	{ cw_powers_we0 sc_out sc_logic 1 signal 16 } 
	{ cw_powers_d0 sc_out sc_lv 32 signal 16 } 
	{ down_powers_address0 sc_out sc_lv 11 signal 17 } 
	{ down_powers_ce0 sc_out sc_logic 1 signal 17 } 
	{ down_powers_we0 sc_out sc_logic 1 signal 17 } 
	{ down_powers_d0 sc_out sc_lv 32 signal 17 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "up_powers_amp_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "address0" }} , 
 	{ "name": "up_powers_amp_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "ce0" }} , 
 	{ "name": "up_powers_amp_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "we0" }} , 
 	{ "name": "up_powers_amp_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_amp", "role": "d0" }} , 
 	{ "name": "down_powers_amp_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "address0" }} , 
 	{ "name": "down_powers_amp_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "ce0" }} , 
 	{ "name": "down_powers_amp_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "we0" }} , 
 	{ "name": "down_powers_amp_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_amp", "role": "d0" }} , 
 	{ "name": "down_powers_corr_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "address0" }} , 
 	{ "name": "down_powers_corr_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "we0" }} , 
 	{ "name": "down_powers_corr_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_4", "role": "d0" }} , 
 	{ "name": "down_powers_corr_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "address0" }} , 
 	{ "name": "down_powers_corr_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "we0" }} , 
 	{ "name": "down_powers_corr_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_3", "role": "d0" }} , 
 	{ "name": "down_powers_corr_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "address0" }} , 
 	{ "name": "down_powers_corr_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "we0" }} , 
 	{ "name": "down_powers_corr_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_2", "role": "d0" }} , 
 	{ "name": "down_powers_corr_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "address0" }} , 
 	{ "name": "down_powers_corr_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "we0" }} , 
 	{ "name": "down_powers_corr_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr_1", "role": "d0" }} , 
 	{ "name": "down_powers_corr_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "down_powers_corr", "role": "address0" }} , 
 	{ "name": "down_powers_corr_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr", "role": "ce0" }} , 
 	{ "name": "down_powers_corr_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers_corr", "role": "we0" }} , 
 	{ "name": "down_powers_corr_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers_corr", "role": "d0" }} , 
 	{ "name": "up_powers_corr_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "address0" }} , 
 	{ "name": "up_powers_corr_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "we0" }} , 
 	{ "name": "up_powers_corr_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_4", "role": "d0" }} , 
 	{ "name": "up_powers_corr_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "address0" }} , 
 	{ "name": "up_powers_corr_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "we0" }} , 
 	{ "name": "up_powers_corr_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_3", "role": "d0" }} , 
 	{ "name": "up_powers_corr_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "address0" }} , 
 	{ "name": "up_powers_corr_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "we0" }} , 
 	{ "name": "up_powers_corr_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_2", "role": "d0" }} , 
 	{ "name": "up_powers_corr_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "address0" }} , 
 	{ "name": "up_powers_corr_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "we0" }} , 
 	{ "name": "up_powers_corr_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr_1", "role": "d0" }} , 
 	{ "name": "up_powers_corr_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "up_powers_corr", "role": "address0" }} , 
 	{ "name": "up_powers_corr_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr", "role": "ce0" }} , 
 	{ "name": "up_powers_corr_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers_corr", "role": "we0" }} , 
 	{ "name": "up_powers_corr_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers_corr", "role": "d0" }} , 
 	{ "name": "up_acc_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_acc", "role": "address0" }} , 
 	{ "name": "up_acc_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_acc", "role": "ce0" }} , 
 	{ "name": "up_acc_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "up_acc", "role": "q0" }} , 
 	{ "name": "down_acc_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_acc", "role": "address0" }} , 
 	{ "name": "down_acc_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_acc", "role": "ce0" }} , 
 	{ "name": "down_acc_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "down_acc", "role": "q0" }} , 
 	{ "name": "up_powers_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "up_powers", "role": "address0" }} , 
 	{ "name": "up_powers_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers", "role": "ce0" }} , 
 	{ "name": "up_powers_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "up_powers", "role": "we0" }} , 
 	{ "name": "up_powers_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "up_powers", "role": "d0" }} , 
 	{ "name": "cw_acc_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "cw_acc", "role": "address0" }} , 
 	{ "name": "cw_acc_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cw_acc", "role": "ce0" }} , 
 	{ "name": "cw_acc_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "cw_acc", "role": "q0" }} , 
 	{ "name": "cw_powers_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "cw_powers", "role": "address0" }} , 
 	{ "name": "cw_powers_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cw_powers", "role": "ce0" }} , 
 	{ "name": "cw_powers_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "cw_powers", "role": "we0" }} , 
 	{ "name": "cw_powers_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "cw_powers", "role": "d0" }} , 
 	{ "name": "down_powers_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "down_powers", "role": "address0" }} , 
 	{ "name": "down_powers_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers", "role": "ce0" }} , 
 	{ "name": "down_powers_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "down_powers", "role": "we0" }} , 
 	{ "name": "down_powers_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "down_powers", "role": "d0" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		down_powers {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2051", "Max" : "2051"}
	, {"Name" : "Interval", "Min" : "2049", "Max" : "2049"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	up_powers_amp { ap_memory {  { up_powers_amp_address0 mem_address 1 11 }  { up_powers_amp_ce0 mem_ce 1 1 }  { up_powers_amp_we0 mem_we 1 1 }  { up_powers_amp_d0 mem_din 1 32 } } }
	down_powers_amp { ap_memory {  { down_powers_amp_address0 mem_address 1 11 }  { down_powers_amp_ce0 mem_ce 1 1 }  { down_powers_amp_we0 mem_we 1 1 }  { down_powers_amp_d0 mem_din 1 32 } } }
	down_powers_corr_4 { ap_memory {  { down_powers_corr_4_address0 mem_address 1 9 }  { down_powers_corr_4_ce0 mem_ce 1 1 }  { down_powers_corr_4_we0 mem_we 1 1 }  { down_powers_corr_4_d0 mem_din 1 32 } } }
	down_powers_corr_3 { ap_memory {  { down_powers_corr_3_address0 mem_address 1 9 }  { down_powers_corr_3_ce0 mem_ce 1 1 }  { down_powers_corr_3_we0 mem_we 1 1 }  { down_powers_corr_3_d0 mem_din 1 32 } } }
	down_powers_corr_2 { ap_memory {  { down_powers_corr_2_address0 mem_address 1 9 }  { down_powers_corr_2_ce0 mem_ce 1 1 }  { down_powers_corr_2_we0 mem_we 1 1 }  { down_powers_corr_2_d0 mem_din 1 32 } } }
	down_powers_corr_1 { ap_memory {  { down_powers_corr_1_address0 mem_address 1 9 }  { down_powers_corr_1_ce0 mem_ce 1 1 }  { down_powers_corr_1_we0 mem_we 1 1 }  { down_powers_corr_1_d0 mem_din 1 32 } } }
	down_powers_corr { ap_memory {  { down_powers_corr_address0 mem_address 1 9 }  { down_powers_corr_ce0 mem_ce 1 1 }  { down_powers_corr_we0 mem_we 1 1 }  { down_powers_corr_d0 mem_din 1 32 } } }
	up_powers_corr_4 { ap_memory {  { up_powers_corr_4_address0 mem_address 1 9 }  { up_powers_corr_4_ce0 mem_ce 1 1 }  { up_powers_corr_4_we0 mem_we 1 1 }  { up_powers_corr_4_d0 mem_din 1 32 } } }
	up_powers_corr_3 { ap_memory {  { up_powers_corr_3_address0 mem_address 1 9 }  { up_powers_corr_3_ce0 mem_ce 1 1 }  { up_powers_corr_3_we0 mem_we 1 1 }  { up_powers_corr_3_d0 mem_din 1 32 } } }
	up_powers_corr_2 { ap_memory {  { up_powers_corr_2_address0 mem_address 1 9 }  { up_powers_corr_2_ce0 mem_ce 1 1 }  { up_powers_corr_2_we0 mem_we 1 1 }  { up_powers_corr_2_d0 mem_din 1 32 } } }
	up_powers_corr_1 { ap_memory {  { up_powers_corr_1_address0 mem_address 1 9 }  { up_powers_corr_1_ce0 mem_ce 1 1 }  { up_powers_corr_1_we0 mem_we 1 1 }  { up_powers_corr_1_d0 mem_din 1 32 } } }
	up_powers_corr { ap_memory {  { up_powers_corr_address0 mem_address 1 9 }  { up_powers_corr_ce0 mem_ce 1 1 }  { up_powers_corr_we0 mem_we 1 1 }  { up_powers_corr_d0 mem_din 1 32 } } }
	up_acc { ap_memory {  { up_acc_address0 mem_address 1 11 }  { up_acc_ce0 mem_ce 1 1 }  { up_acc_q0 mem_dout 0 64 } } }
	down_acc { ap_memory {  { down_acc_address0 mem_address 1 11 }  { down_acc_ce0 mem_ce 1 1 }  { down_acc_q0 mem_dout 0 64 } } }
	up_powers { ap_memory {  { up_powers_address0 mem_address 1 11 }  { up_powers_ce0 mem_ce 1 1 }  { up_powers_we0 mem_we 1 1 }  { up_powers_d0 mem_din 1 32 } } }
	cw_acc { ap_memory {  { cw_acc_address0 mem_address 1 11 }  { cw_acc_ce0 mem_ce 1 1 }  { cw_acc_q0 mem_dout 0 64 } } }
	cw_powers { ap_memory {  { cw_powers_address0 mem_address 1 11 }  { cw_powers_ce0 mem_ce 1 1 }  { cw_powers_we0 mem_we 1 1 }  { cw_powers_d0 mem_din 1 32 } } }
	down_powers { ap_memory {  { down_powers_address0 mem_address 1 11 }  { down_powers_ce0 mem_ce 1 1 }  { down_powers_we0 mem_we 1 1 }  { down_powers_d0 mem_din 1 32 } } }
}
