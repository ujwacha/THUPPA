
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [8:0] axis_block_sigs;
wire [14:0] inst_idle_sigs;
wire [5:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2_fu_160.in_u32_00_TDATA_blk_n;
assign axis_block_sigs[1] = ~grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21_fu_167.in_u32_01_TDATA_blk_n;
assign axis_block_sigs[2] = ~grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22_fu_174.in_u32_02_TDATA_blk_n;
assign axis_block_sigs[3] = ~grp_pair_pipeline_fu_218.anglefft_chooser_U0.out_u16_TDATA_blk_n;
assign axis_block_sigs[4] = ~grp_pair_pipeline_fu_218.anglefft_chooser_U0.grp_anglefft_chooser_Pipeline_VITIS_LOOP_125_1_fu_52.out_u16_TDATA_blk_n;
assign axis_block_sigs[5] = ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.request_out_TDATA_blk_n;
assign axis_block_sigs[6] = ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.response_in_TDATA_blk_n;
assign axis_block_sigs[7] = ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.grp_angle_cost_processor_Pipeline_VITIS_LOOP_159_3_fu_155.request_out_TDATA_blk_n;
assign axis_block_sigs[8] = ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.grp_angle_cost_processor_Pipeline_VITIS_LOOP_159_3_fu_155.response_in_TDATA_blk_n;

assign inst_idle_sigs[0] = grp_pair_pipeline_fu_218.pair_picker_U0.ap_idle;
assign inst_block_sigs[0] = (grp_pair_pipeline_fu_218.pair_picker_U0.ap_done & ~grp_pair_pipeline_fu_218.pair_picker_U0.ap_continue) | ~grp_pair_pipeline_fu_218.pair_picker_U0.pair_angle_blk_n | ~grp_pair_pipeline_fu_218.pair_picker_U0.grp_pair_picker_Pipeline_VITIS_LOOP_174_2_fu_138.pair_angle_blk_n | ~grp_pair_pipeline_fu_218.pair_picker_U0.pair_corr_blk_n | ~grp_pair_pipeline_fu_218.pair_picker_U0.grp_pair_picker_Pipeline_VITIS_LOOP_174_2_fu_138.pair_corr_blk_n | ~grp_pair_pipeline_fu_218.pair_picker_U0.pair_amp_blk_n | ~grp_pair_pipeline_fu_218.pair_picker_U0.grp_pair_picker_Pipeline_VITIS_LOOP_174_2_fu_138.pair_amp_blk_n;
assign inst_idle_sigs[1] = grp_pair_pipeline_fu_218.anglefft_chooser_U0.ap_idle;
assign inst_block_sigs[1] = (grp_pair_pipeline_fu_218.anglefft_chooser_U0.ap_done & ~grp_pair_pipeline_fu_218.anglefft_chooser_U0.ap_continue);
assign inst_idle_sigs[2] = grp_pair_pipeline_fu_218.angle_cost_processor_U0.ap_idle;
assign inst_block_sigs[2] = (grp_pair_pipeline_fu_218.angle_cost_processor_U0.ap_done & ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.ap_continue) | ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.pair_angle_blk_n | ~grp_pair_pipeline_fu_218.angle_cost_processor_U0.cost_angle_blk_n;
assign inst_idle_sigs[3] = grp_pair_pipeline_fu_218.correlation_cost_processor_U0.ap_idle;
assign inst_block_sigs[3] = (grp_pair_pipeline_fu_218.correlation_cost_processor_U0.ap_done & ~grp_pair_pipeline_fu_218.correlation_cost_processor_U0.ap_continue) | ~grp_pair_pipeline_fu_218.correlation_cost_processor_U0.grp_correlation_cost_processor_Pipeline_VITIS_LOOP_202_1_fu_63.pair_corr_blk_n | ~grp_pair_pipeline_fu_218.correlation_cost_processor_U0.cost_corr_blk_n | ~grp_pair_pipeline_fu_218.correlation_cost_processor_U0.grp_correlation_cost_processor_Pipeline_VITIS_LOOP_202_1_fu_63.cost_corr_blk_n;
assign inst_idle_sigs[4] = grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.ap_idle;
assign inst_block_sigs[4] = (grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.ap_done & ~grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.ap_continue) | ~grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.grp_amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1_fu_47.pair_amp_blk_n | ~grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.cost_amp_blk_n | ~grp_pair_pipeline_fu_218.amplitude_cost_processor_U0.grp_amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1_fu_47.cost_amp_blk_n;
assign inst_idle_sigs[5] = grp_pair_pipeline_fu_218.storeback_U0.ap_idle;
assign inst_block_sigs[5] = (grp_pair_pipeline_fu_218.storeback_U0.ap_done & ~grp_pair_pipeline_fu_218.storeback_U0.ap_continue) | ~grp_pair_pipeline_fu_218.storeback_U0.cost_angle_blk_n | ~grp_pair_pipeline_fu_218.storeback_U0.cost_corr_blk_n | ~grp_pair_pipeline_fu_218.storeback_U0.cost_amp_blk_n;

assign inst_idle_sigs[6] = 1'b0;
assign inst_idle_sigs[7] = grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2_fu_160.ap_idle;
assign inst_idle_sigs[8] = grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21_fu_167.ap_idle;
assign inst_idle_sigs[9] = grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22_fu_174.ap_idle;
assign inst_idle_sigs[10] = grp_pair_pipeline_fu_218.ap_idle;
assign inst_idle_sigs[11] = grp_pair_pipeline_fu_218.anglefft_chooser_U0.ap_idle;
assign inst_idle_sigs[12] = grp_pair_pipeline_fu_218.anglefft_chooser_U0.grp_anglefft_chooser_Pipeline_VITIS_LOOP_125_1_fu_52.ap_idle;
assign inst_idle_sigs[13] = grp_pair_pipeline_fu_218.angle_cost_processor_U0.ap_idle;
assign inst_idle_sigs[14] = grp_pair_pipeline_fu_218.angle_cost_processor_U0.grp_angle_cost_processor_Pipeline_VITIS_LOOP_159_3_fu_155.ap_idle;

pair_processor_kernel_hls_deadlock_idx0_monitor pair_processor_kernel_hls_deadlock_idx0_monitor_U (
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
