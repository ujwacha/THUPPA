
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [14:0] axis_block_sigs;
wire [18:0] inst_idle_sigs;
wire [8:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~singlefft_U0.tx_U0.in_beat_00_TDATA_blk_n;
assign axis_block_sigs[1] = ~singlefft_U0.tx_U0.out_fft_00_TDATA_blk_n;
assign axis_block_sigs[2] = ~singlefft_U0.rx_U0.in_fft_00_TDATA_blk_n;
assign axis_block_sigs[3] = ~singlefft_U0.rx_U0.out_00_TDATA_blk_n;
assign axis_block_sigs[4] = ~singlefft_U0.rx_U0.out_01_TDATA_blk_n;
assign axis_block_sigs[5] = ~singlefft_1_U0.tx_3_U0.in_beat_01_TDATA_blk_n;
assign axis_block_sigs[6] = ~singlefft_1_U0.tx_3_U0.out_fft_01_TDATA_blk_n;
assign axis_block_sigs[7] = ~singlefft_1_U0.rx_4_U0.in_fft_01_TDATA_blk_n;
assign axis_block_sigs[8] = ~singlefft_1_U0.rx_4_U0.out_02_TDATA_blk_n;
assign axis_block_sigs[9] = ~singlefft_1_U0.rx_4_U0.out_03_TDATA_blk_n;
assign axis_block_sigs[10] = ~singlefft_2_U0.tx_5_U0.in_beat_02_TDATA_blk_n;
assign axis_block_sigs[11] = ~singlefft_2_U0.tx_5_U0.out_fft_02_TDATA_blk_n;
assign axis_block_sigs[12] = ~singlefft_2_U0.rx_6_U0.in_fft_02_TDATA_blk_n;
assign axis_block_sigs[13] = ~singlefft_2_U0.rx_6_U0.out_04_TDATA_blk_n;
assign axis_block_sigs[14] = ~singlefft_2_U0.rx_6_U0.out_05_TDATA_blk_n;

assign inst_idle_sigs[0] = singlefft_U0.ap_idle;
assign inst_block_sigs[0] = (singlefft_U0.ap_done & ~singlefft_U0.ap_continue);
assign inst_idle_sigs[1] = singlefft_1_U0.ap_idle;
assign inst_block_sigs[1] = (singlefft_1_U0.ap_done & ~singlefft_1_U0.ap_continue);
assign inst_idle_sigs[2] = singlefft_2_U0.ap_idle;
assign inst_block_sigs[2] = (singlefft_2_U0.ap_done & ~singlefft_2_U0.ap_continue);
assign inst_idle_sigs[3] = singlefft_U0.tx_U0.ap_idle;
assign inst_block_sigs[3] = (singlefft_U0.tx_U0.ap_done & ~singlefft_U0.tx_U0.ap_continue);
assign inst_idle_sigs[4] = singlefft_U0.rx_U0.ap_idle;
assign inst_block_sigs[4] = (singlefft_U0.rx_U0.ap_done & ~singlefft_U0.rx_U0.ap_continue);
assign inst_idle_sigs[5] = singlefft_1_U0.tx_3_U0.ap_idle;
assign inst_block_sigs[5] = (singlefft_1_U0.tx_3_U0.ap_done & ~singlefft_1_U0.tx_3_U0.ap_continue);
assign inst_idle_sigs[6] = singlefft_1_U0.rx_4_U0.ap_idle;
assign inst_block_sigs[6] = (singlefft_1_U0.rx_4_U0.ap_done & ~singlefft_1_U0.rx_4_U0.ap_continue);
assign inst_idle_sigs[7] = singlefft_2_U0.tx_5_U0.ap_idle;
assign inst_block_sigs[7] = (singlefft_2_U0.tx_5_U0.ap_done & ~singlefft_2_U0.tx_5_U0.ap_continue);
assign inst_idle_sigs[8] = singlefft_2_U0.rx_6_U0.ap_idle;
assign inst_block_sigs[8] = (singlefft_2_U0.rx_6_U0.ap_done & ~singlefft_2_U0.rx_6_U0.ap_continue);

assign inst_idle_sigs[9] = 1'b0;
assign inst_idle_sigs[10] = singlefft_U0.ap_idle;
assign inst_idle_sigs[11] = singlefft_U0.tx_U0.ap_idle;
assign inst_idle_sigs[12] = singlefft_U0.rx_U0.ap_idle;
assign inst_idle_sigs[13] = singlefft_1_U0.ap_idle;
assign inst_idle_sigs[14] = singlefft_1_U0.tx_3_U0.ap_idle;
assign inst_idle_sigs[15] = singlefft_1_U0.rx_4_U0.ap_idle;
assign inst_idle_sigs[16] = singlefft_2_U0.ap_idle;
assign inst_idle_sigs[17] = singlefft_2_U0.tx_5_U0.ap_idle;
assign inst_idle_sigs[18] = singlefft_2_U0.rx_6_U0.ap_idle;

range_fft_kernel_hls_deadlock_idx0_monitor range_fft_kernel_hls_deadlock_idx0_monitor_U (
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
