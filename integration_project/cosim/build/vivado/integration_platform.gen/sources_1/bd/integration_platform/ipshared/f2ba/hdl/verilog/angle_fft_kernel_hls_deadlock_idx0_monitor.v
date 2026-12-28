`timescale 1 ns / 1 ps

module angle_fft_kernel_hls_deadlock_idx0_monitor ( // for module angle_fft_kernel_angle_fft_kernel_inst
    input wire clock,
    input wire reset,
    input wire [21:0] axis_block_sigs,
    input wire [72:0] inst_idle_sigs,
    input wire [26:0] inst_block_sigs,
    output wire block
);

// signal declare
reg monitor_find_block;
wire idx1_block;
wire idx2_block;
wire idx45_block;
wire sub_parallel_block;
wire all_sub_parallel_has_block;
wire all_sub_single_has_block;
wire cur_axis_has_block;
wire seq_is_axis_block;

assign block = monitor_find_block;
assign idx45_block = axis_block_sigs[21];
assign all_sub_parallel_has_block = 1'b0;
assign all_sub_single_has_block = 1'b0 | (idx1_block & (axis_block_sigs[2] | axis_block_sigs[3])) | (idx2_block & (axis_block_sigs[4] | axis_block_sigs[5] | axis_block_sigs[7] | axis_block_sigs[9] | axis_block_sigs[11] | axis_block_sigs[13] | axis_block_sigs[15] | axis_block_sigs[17] | axis_block_sigs[19] | axis_block_sigs[6] | axis_block_sigs[8] | axis_block_sigs[10] | axis_block_sigs[12] | axis_block_sigs[14] | axis_block_sigs[16] | axis_block_sigs[18] | axis_block_sigs[20])) | (idx45_block & (axis_block_sigs[21]));
assign cur_axis_has_block = 1'b0 | axis_block_sigs[0] | axis_block_sigs[1];
assign seq_is_axis_block = all_sub_parallel_has_block | all_sub_single_has_block | cur_axis_has_block;

always @(posedge clock) begin
    if (reset == 1'b1)
        monitor_find_block <= 1'b0;
    else if (seq_is_axis_block == 1'b1)
        monitor_find_block <= 1'b1;
    else
        monitor_find_block <= 1'b0;
end


// instant sub module
 angle_fft_kernel_hls_deadlock_idx1_monitor angle_fft_kernel_hls_deadlock_idx1_monitor_U (
    .clock(clock),
    .reset(reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(idx1_block)
);

 angle_fft_kernel_hls_deadlock_idx2_monitor angle_fft_kernel_hls_deadlock_idx2_monitor_U (
    .clock(clock),
    .reset(reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(idx2_block)
);

endmodule
