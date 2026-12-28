`timescale 1 ns / 1 ps

module angle_fft_kernel_hls_deadlock_idx20_monitor ( // for module angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0
    input wire clock,
    input wire reset,
    input wire [21:0] axis_block_sigs,
    input wire [72:0] inst_idle_sigs,
    input wire [26:0] inst_block_sigs,
    output wire block
);

// signal declare
reg monitor_find_block;
wire idx21_block;
wire idx23_block;
wire [1:0] process_idle_vec;
wire [1:0] process_chan_block_vec;
wire [1:0] process_axis_block_vec;
wire df_has_axis_block;
wire all_process_stop;

assign block = monitor_find_block;
assign idx21_block = axis_block_sigs[11];
assign idx23_block = axis_block_sigs[12];
assign process_axis_block_vec[0] = idx21_block & (1'b0 | axis_block_sigs[11]);
assign process_idle_vec[0] = inst_idle_sigs[17];
assign process_chan_block_vec[0] = inst_block_sigs[17];
assign process_axis_block_vec[1] = idx23_block & (1'b0 | axis_block_sigs[12]);
assign process_idle_vec[1] = inst_idle_sigs[18];
assign process_chan_block_vec[1] = inst_block_sigs[18];
assign df_has_axis_block = |{process_axis_block_vec};
assign all_process_stop = (process_idle_vec[0] | process_chan_block_vec[0] | process_axis_block_vec[0]) & (process_idle_vec[1] | process_chan_block_vec[1] | process_axis_block_vec[1]);

always @(posedge clock) begin
    if (reset == 1'b1)
        monitor_find_block <= 1'b0;
    else if (df_has_axis_block == 1'b1 && all_process_stop == 1'b1)
        monitor_find_block <= 1'b1;
    else
        monitor_find_block <= 1'b0;
end


// instant sub module
endmodule
