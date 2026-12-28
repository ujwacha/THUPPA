`timescale 1 ns / 1 ps

module range_fft_kernel_hls_deadlock_idx7_monitor ( // for module range_fft_kernel_range_fft_kernel_inst.singlefft_2_U0
    input wire clock,
    input wire reset,
    input wire [14:0] axis_block_sigs,
    input wire [18:0] inst_idle_sigs,
    input wire [8:0] inst_block_sigs,
    output wire block
);

// signal declare
reg monitor_find_block;
wire idx8_block;
wire idx9_block;
wire [1:0] process_idle_vec;
wire [1:0] process_chan_block_vec;
wire [1:0] process_axis_block_vec;
wire df_has_axis_block;
wire all_process_stop;

assign block = monitor_find_block;
assign process_axis_block_vec[0] = idx8_block & (1'b0 | axis_block_sigs[10] | axis_block_sigs[11]);
assign process_idle_vec[0] = inst_idle_sigs[7];
assign process_chan_block_vec[0] = inst_block_sigs[7];
assign process_axis_block_vec[1] = idx9_block & (1'b0 | axis_block_sigs[12] | axis_block_sigs[13] | axis_block_sigs[14]);
assign process_idle_vec[1] = inst_idle_sigs[8];
assign process_chan_block_vec[1] = inst_block_sigs[8];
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
 range_fft_kernel_hls_deadlock_idx8_monitor range_fft_kernel_hls_deadlock_idx8_monitor_U (
    .clock(clock),
    .reset(reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(idx8_block)
);

 range_fft_kernel_hls_deadlock_idx9_monitor range_fft_kernel_hls_deadlock_idx9_monitor_U (
    .clock(clock),
    .reset(reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(idx9_block)
);

endmodule
