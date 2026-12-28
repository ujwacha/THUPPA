`timescale 1 ns / 1 ps

module pair_processor_kernel_hls_deadlock_idx5_monitor ( // for module pair_processor_kernel_pair_processor_kernel_inst.grp_pair_pipeline_fu_218.anglefft_chooser_U0
    input wire clock,
    input wire reset,
    input wire [8:0] axis_block_sigs,
    input wire [14:0] inst_idle_sigs,
    input wire [5:0] inst_block_sigs,
    output wire block
);

// signal declare
reg monitor_find_block;
wire idx6_block;
wire sub_parallel_block;
wire all_sub_parallel_has_block;
wire all_sub_single_has_block;
wire cur_axis_has_block;
wire seq_is_axis_block;

assign block = monitor_find_block;
assign idx6_block = axis_block_sigs[4];
assign all_sub_parallel_has_block = 1'b0;
assign all_sub_single_has_block = 1'b0 | (idx6_block & (axis_block_sigs[4]));
assign cur_axis_has_block = 1'b0 | axis_block_sigs[3];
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
endmodule
