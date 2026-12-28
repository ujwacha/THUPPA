
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [21:0] axis_block_sigs;
wire [72:0] inst_idle_sigs;
wire [26:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~request_in_TDATA_blk_n;
assign axis_block_sigs[1] = ~response_out_TDATA_blk_n;
assign axis_block_sigs[2] = ~grp_collector_fu_242.in_u32_00_TDATA_blk_n;
assign axis_block_sigs[3] = ~grp_collector_fu_242.in_u32_01_TDATA_blk_n;
assign axis_block_sigs[4] = ~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_in_TDATA_blk_n;
assign axis_block_sigs[5] = ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_00_TDATA_blk_n;
assign axis_block_sigs[6] = ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_00_TDATA_blk_n;
assign axis_block_sigs[7] = ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_01_TDATA_blk_n;
assign axis_block_sigs[8] = ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_01_TDATA_blk_n;
assign axis_block_sigs[9] = ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_02_TDATA_blk_n;
assign axis_block_sigs[10] = ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_02_TDATA_blk_n;
assign axis_block_sigs[11] = ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_03_TDATA_blk_n;
assign axis_block_sigs[12] = ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_03_TDATA_blk_n;
assign axis_block_sigs[13] = ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_04_TDATA_blk_n;
assign axis_block_sigs[14] = ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_04_TDATA_blk_n;
assign axis_block_sigs[15] = ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_05_TDATA_blk_n;
assign axis_block_sigs[16] = ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_05_TDATA_blk_n;
assign axis_block_sigs[17] = ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_06_TDATA_blk_n;
assign axis_block_sigs[18] = ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_06_TDATA_blk_n;
assign axis_block_sigs[19] = ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.out_fft_07_TDATA_blk_n;
assign axis_block_sigs[20] = ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_122_2_fu_435.in_fft_07_TDATA_blk_n;
assign axis_block_sigs[21] = ~grp_angle_fft_kernel_Pipeline_VITIS_LOOP_58_2_fu_308.response_out_TDATA_blk_n;

assign inst_idle_sigs[0] = grp_fft_manager_fu_258.valid_splitter_U0.ap_idle;
assign inst_block_sigs[0] = (grp_fft_manager_fu_258.valid_splitter_U0.ap_done & ~grp_fft_manager_fu_258.valid_splitter_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[1] = grp_fft_manager_fu_258.fft_controller_U0.ap_idle;
assign inst_block_sigs[1] = (grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn3_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.frame_cmd_blk_n;
assign inst_idle_sigs[2] = grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle;
assign inst_block_sigs[2] = (grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[3] = grp_fft_manager_fu_258.fft_U0.ap_idle;
assign inst_block_sigs[3] = (grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn2_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.frame_cmd_blk_n;
assign inst_idle_sigs[4] = grp_fft_manager_fu_258.fft_2_U0.ap_idle;
assign inst_block_sigs[4] = (grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[5] = grp_fft_manager_fu_258.fft_3_U0.ap_idle;
assign inst_block_sigs[5] = (grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn1_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.frame_cmd_blk_n;
assign inst_idle_sigs[6] = grp_fft_manager_fu_258.fft_4_U0.ap_idle;
assign inst_block_sigs[6] = (grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[7] = grp_fft_manager_fu_258.fft_5_U0.ap_idle;
assign inst_block_sigs[7] = (grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.frame_cmd_blk_n;
assign inst_idle_sigs[8] = grp_fft_manager_fu_258.fft_6_U0.ap_idle;
assign inst_block_sigs[8] = (grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[9] = grp_fft_manager_fu_258.fft_7_U0.ap_idle;
assign inst_block_sigs[9] = (grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_238_12_fu_512.out_up3_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.frame_cmd_blk_n;
assign inst_idle_sigs[10] = grp_fft_manager_fu_258.fft_8_U0.ap_idle;
assign inst_block_sigs[10] = (grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[11] = grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_idle;
assign inst_block_sigs[11] = (grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_238_12_fu_512.out_up2_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.frame_cmd_blk_n;
assign inst_idle_sigs[12] = grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_idle;
assign inst_block_sigs[12] = (grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[13] = grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_idle;
assign inst_block_sigs[13] = (grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_238_12_fu_512.out_up1_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.frame_cmd_blk_n;
assign inst_idle_sigs[14] = grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_idle;
assign inst_block_sigs[14] = (grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.frame_cmd_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n;
assign inst_idle_sigs[15] = grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_idle;
assign inst_block_sigs[15] = (grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_238_12_fu_512.out_up0_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.frame_cmd_blk_n;
assign inst_idle_sigs[16] = grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_idle;
assign inst_block_sigs[16] = (grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_continue) | ~grp_fft_manager_fu_258.valid_splitter_U0.valid_up_blk_n | ~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_up_blk_n | ~grp_fft_manager_fu_258.valid_splitter_U0.valid_down_blk_n | ~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_down_blk_n;
assign inst_idle_sigs[17] = grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_idle;
assign inst_block_sigs[17] = (grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_304_2_fu_132.valid_up_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n;
assign inst_idle_sigs[18] = grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_idle;
assign inst_block_sigs[18] = (grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_304_2_fu_132.valid_down_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n;
assign inst_idle_sigs[19] = grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_idle;
assign inst_block_sigs[19] = (grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n | ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_238_12_fu_512.out_up0_blk_n;
assign inst_idle_sigs[20] = grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_idle;
assign inst_block_sigs[20] = (grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n | ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_238_12_fu_512.out_up1_blk_n;
assign inst_idle_sigs[21] = grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_idle;
assign inst_block_sigs[21] = (grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n | ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_238_12_fu_512.out_up2_blk_n;
assign inst_idle_sigs[22] = grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_idle;
assign inst_block_sigs[22] = (grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n | ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_238_12_fu_512.out_up3_blk_n;
assign inst_idle_sigs[23] = grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_idle;
assign inst_block_sigs[23] = (grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n | ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn0_blk_n;
assign inst_idle_sigs[24] = grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_idle;
assign inst_block_sigs[24] = (grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n | ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn1_blk_n;
assign inst_idle_sigs[25] = grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_idle;
assign inst_block_sigs[25] = (grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n | ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn2_blk_n;
assign inst_idle_sigs[26] = grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_idle;
assign inst_block_sigs[26] = (grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_continue) | ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n | ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn3_blk_n;

assign inst_idle_sigs[27] = 1'b0;
assign inst_idle_sigs[28] = grp_collector_fu_242.ap_idle;
assign inst_idle_sigs[29] = grp_fft_manager_fu_258.ap_idle;
assign inst_idle_sigs[30] = grp_fft_manager_fu_258.valid_splitter_U0.ap_idle;
assign inst_idle_sigs[31] = grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.ap_idle;
assign inst_idle_sigs[32] = grp_fft_manager_fu_258.fft_U0.ap_idle;
assign inst_idle_sigs[33] = grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_idle;
assign inst_idle_sigs[34] = grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[35] = grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_idle;
assign inst_idle_sigs[36] = grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[37] = grp_fft_manager_fu_258.fft_2_U0.ap_idle;
assign inst_idle_sigs[38] = grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_idle;
assign inst_idle_sigs[39] = grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[40] = grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_idle;
assign inst_idle_sigs[41] = grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[42] = grp_fft_manager_fu_258.fft_3_U0.ap_idle;
assign inst_idle_sigs[43] = grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_idle;
assign inst_idle_sigs[44] = grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[45] = grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_idle;
assign inst_idle_sigs[46] = grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[47] = grp_fft_manager_fu_258.fft_4_U0.ap_idle;
assign inst_idle_sigs[48] = grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_idle;
assign inst_idle_sigs[49] = grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[50] = grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_idle;
assign inst_idle_sigs[51] = grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[52] = grp_fft_manager_fu_258.fft_5_U0.ap_idle;
assign inst_idle_sigs[53] = grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_idle;
assign inst_idle_sigs[54] = grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[55] = grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_idle;
assign inst_idle_sigs[56] = grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[57] = grp_fft_manager_fu_258.fft_6_U0.ap_idle;
assign inst_idle_sigs[58] = grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_idle;
assign inst_idle_sigs[59] = grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[60] = grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_idle;
assign inst_idle_sigs[61] = grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[62] = grp_fft_manager_fu_258.fft_7_U0.ap_idle;
assign inst_idle_sigs[63] = grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_idle;
assign inst_idle_sigs[64] = grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[65] = grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_idle;
assign inst_idle_sigs[66] = grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[67] = grp_fft_manager_fu_258.fft_8_U0.ap_idle;
assign inst_idle_sigs[68] = grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_idle;
assign inst_idle_sigs[69] = grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.ap_idle;
assign inst_idle_sigs[70] = grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_idle;
assign inst_idle_sigs[71] = grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_122_2_fu_435.ap_idle;
assign inst_idle_sigs[72] = grp_angle_fft_kernel_Pipeline_VITIS_LOOP_58_2_fu_308.ap_idle;

angle_fft_kernel_hls_deadlock_idx0_monitor angle_fft_kernel_hls_deadlock_idx0_monitor_U (
    .clock(kernel_monitor_clock),
    .reset(kernel_monitor_reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(kernel_block)
);


always @ (kernel_block or kernel_monitor_reset) begin
    if (kernel_block == 1'b1 && kernel_monitor_reset == 1'b0) begin
        find_kernel_block = 1'b1;
    end
    else begin
        find_kernel_block = 1'b0;
    end
end
