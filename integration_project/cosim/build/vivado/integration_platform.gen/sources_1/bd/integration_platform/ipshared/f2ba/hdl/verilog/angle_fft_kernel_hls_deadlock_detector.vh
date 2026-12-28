
    wire dl_reset;
    wire dl_clock;
    assign dl_reset = ap_rst_n;
    assign dl_clock = ap_clk;
    wire [1:0] proc_0_data_FIFO_blk;
    wire [1:0] proc_0_data_PIPO_blk;
    wire [1:0] proc_0_start_FIFO_blk;
    wire [1:0] proc_0_TLF_FIFO_blk;
    wire [1:0] proc_0_input_sync_blk;
    wire [1:0] proc_0_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_0;
    reg [1:0] proc_dep_vld_vec_0_reg;
    wire [1:0] in_chan_dep_vld_vec_0;
    wire [53:0] in_chan_dep_data_vec_0;
    wire [1:0] token_in_vec_0;
    wire [1:0] out_chan_dep_vld_vec_0;
    wire [26:0] out_chan_dep_data_0;
    wire [1:0] token_out_vec_0;
    wire dl_detect_out_0;
    wire dep_chan_vld_1_0;
    wire [26:0] dep_chan_data_1_0;
    wire token_1_0;
    wire dep_chan_vld_2_0;
    wire [26:0] dep_chan_data_2_0;
    wire token_2_0;
    wire [17:0] proc_1_data_FIFO_blk;
    wire [17:0] proc_1_data_PIPO_blk;
    wire [17:0] proc_1_start_FIFO_blk;
    wire [17:0] proc_1_TLF_FIFO_blk;
    wire [17:0] proc_1_input_sync_blk;
    wire [17:0] proc_1_output_sync_blk;
    wire [17:0] proc_dep_vld_vec_1;
    reg [17:0] proc_dep_vld_vec_1_reg;
    wire [17:0] in_chan_dep_vld_vec_1;
    wire [485:0] in_chan_dep_data_vec_1;
    wire [17:0] token_in_vec_1;
    wire [17:0] out_chan_dep_vld_vec_1;
    wire [26:0] out_chan_dep_data_1;
    wire [17:0] token_out_vec_1;
    wire dl_detect_out_1;
    wire dep_chan_vld_0_1;
    wire [26:0] dep_chan_data_0_1;
    wire token_0_1;
    wire dep_chan_vld_2_1;
    wire [26:0] dep_chan_data_2_1;
    wire token_2_1;
    wire dep_chan_vld_3_1;
    wire [26:0] dep_chan_data_3_1;
    wire token_3_1;
    wire dep_chan_vld_4_1;
    wire [26:0] dep_chan_data_4_1;
    wire token_4_1;
    wire dep_chan_vld_5_1;
    wire [26:0] dep_chan_data_5_1;
    wire token_5_1;
    wire dep_chan_vld_6_1;
    wire [26:0] dep_chan_data_6_1;
    wire token_6_1;
    wire dep_chan_vld_7_1;
    wire [26:0] dep_chan_data_7_1;
    wire token_7_1;
    wire dep_chan_vld_8_1;
    wire [26:0] dep_chan_data_8_1;
    wire token_8_1;
    wire dep_chan_vld_9_1;
    wire [26:0] dep_chan_data_9_1;
    wire token_9_1;
    wire dep_chan_vld_10_1;
    wire [26:0] dep_chan_data_10_1;
    wire token_10_1;
    wire dep_chan_vld_11_1;
    wire [26:0] dep_chan_data_11_1;
    wire token_11_1;
    wire dep_chan_vld_12_1;
    wire [26:0] dep_chan_data_12_1;
    wire token_12_1;
    wire dep_chan_vld_13_1;
    wire [26:0] dep_chan_data_13_1;
    wire token_13_1;
    wire dep_chan_vld_14_1;
    wire [26:0] dep_chan_data_14_1;
    wire token_14_1;
    wire dep_chan_vld_15_1;
    wire [26:0] dep_chan_data_15_1;
    wire token_15_1;
    wire dep_chan_vld_18_1;
    wire [26:0] dep_chan_data_18_1;
    wire token_18_1;
    wire dep_chan_vld_21_1;
    wire [26:0] dep_chan_data_21_1;
    wire token_21_1;
    wire dep_chan_vld_24_1;
    wire [26:0] dep_chan_data_24_1;
    wire token_24_1;
    wire [17:0] proc_2_data_FIFO_blk;
    wire [17:0] proc_2_data_PIPO_blk;
    wire [17:0] proc_2_start_FIFO_blk;
    wire [17:0] proc_2_TLF_FIFO_blk;
    wire [17:0] proc_2_input_sync_blk;
    wire [17:0] proc_2_output_sync_blk;
    wire [17:0] proc_dep_vld_vec_2;
    reg [17:0] proc_dep_vld_vec_2_reg;
    wire [17:0] in_chan_dep_vld_vec_2;
    wire [485:0] in_chan_dep_data_vec_2;
    wire [17:0] token_in_vec_2;
    wire [17:0] out_chan_dep_vld_vec_2;
    wire [26:0] out_chan_dep_data_2;
    wire [17:0] token_out_vec_2;
    wire dl_detect_out_2;
    wire dep_chan_vld_0_2;
    wire [26:0] dep_chan_data_0_2;
    wire token_0_2;
    wire dep_chan_vld_1_2;
    wire [26:0] dep_chan_data_1_2;
    wire token_1_2;
    wire dep_chan_vld_3_2;
    wire [26:0] dep_chan_data_3_2;
    wire token_3_2;
    wire dep_chan_vld_6_2;
    wire [26:0] dep_chan_data_6_2;
    wire token_6_2;
    wire dep_chan_vld_9_2;
    wire [26:0] dep_chan_data_9_2;
    wire token_9_2;
    wire dep_chan_vld_12_2;
    wire [26:0] dep_chan_data_12_2;
    wire token_12_2;
    wire dep_chan_vld_15_2;
    wire [26:0] dep_chan_data_15_2;
    wire token_15_2;
    wire dep_chan_vld_16_2;
    wire [26:0] dep_chan_data_16_2;
    wire token_16_2;
    wire dep_chan_vld_17_2;
    wire [26:0] dep_chan_data_17_2;
    wire token_17_2;
    wire dep_chan_vld_18_2;
    wire [26:0] dep_chan_data_18_2;
    wire token_18_2;
    wire dep_chan_vld_19_2;
    wire [26:0] dep_chan_data_19_2;
    wire token_19_2;
    wire dep_chan_vld_20_2;
    wire [26:0] dep_chan_data_20_2;
    wire token_20_2;
    wire dep_chan_vld_21_2;
    wire [26:0] dep_chan_data_21_2;
    wire token_21_2;
    wire dep_chan_vld_22_2;
    wire [26:0] dep_chan_data_22_2;
    wire token_22_2;
    wire dep_chan_vld_23_2;
    wire [26:0] dep_chan_data_23_2;
    wire token_23_2;
    wire dep_chan_vld_24_2;
    wire [26:0] dep_chan_data_24_2;
    wire token_24_2;
    wire dep_chan_vld_25_2;
    wire [26:0] dep_chan_data_25_2;
    wire token_25_2;
    wire dep_chan_vld_26_2;
    wire [26:0] dep_chan_data_26_2;
    wire token_26_2;
    wire [8:0] proc_3_data_FIFO_blk;
    wire [8:0] proc_3_data_PIPO_blk;
    wire [8:0] proc_3_start_FIFO_blk;
    wire [8:0] proc_3_TLF_FIFO_blk;
    wire [8:0] proc_3_input_sync_blk;
    wire [8:0] proc_3_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_3;
    reg [8:0] proc_dep_vld_vec_3_reg;
    wire [8:0] in_chan_dep_vld_vec_3;
    wire [242:0] in_chan_dep_data_vec_3;
    wire [8:0] token_in_vec_3;
    wire [8:0] out_chan_dep_vld_vec_3;
    wire [26:0] out_chan_dep_data_3;
    wire [8:0] token_out_vec_3;
    wire dl_detect_out_3;
    wire dep_chan_vld_1_3;
    wire [26:0] dep_chan_data_1_3;
    wire token_1_3;
    wire dep_chan_vld_2_3;
    wire [26:0] dep_chan_data_2_3;
    wire token_2_3;
    wire dep_chan_vld_6_3;
    wire [26:0] dep_chan_data_6_3;
    wire token_6_3;
    wire dep_chan_vld_9_3;
    wire [26:0] dep_chan_data_9_3;
    wire token_9_3;
    wire dep_chan_vld_12_3;
    wire [26:0] dep_chan_data_12_3;
    wire token_12_3;
    wire dep_chan_vld_15_3;
    wire [26:0] dep_chan_data_15_3;
    wire token_15_3;
    wire dep_chan_vld_18_3;
    wire [26:0] dep_chan_data_18_3;
    wire token_18_3;
    wire dep_chan_vld_21_3;
    wire [26:0] dep_chan_data_21_3;
    wire token_21_3;
    wire dep_chan_vld_24_3;
    wire [26:0] dep_chan_data_24_3;
    wire token_24_3;
    wire [1:0] proc_4_data_FIFO_blk;
    wire [1:0] proc_4_data_PIPO_blk;
    wire [1:0] proc_4_start_FIFO_blk;
    wire [1:0] proc_4_TLF_FIFO_blk;
    wire [1:0] proc_4_input_sync_blk;
    wire [1:0] proc_4_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_4;
    reg [1:0] proc_dep_vld_vec_4_reg;
    wire [1:0] in_chan_dep_vld_vec_4;
    wire [53:0] in_chan_dep_data_vec_4;
    wire [1:0] token_in_vec_4;
    wire [1:0] out_chan_dep_vld_vec_4;
    wire [26:0] out_chan_dep_data_4;
    wire [1:0] token_out_vec_4;
    wire dl_detect_out_4;
    wire dep_chan_vld_1_4;
    wire [26:0] dep_chan_data_1_4;
    wire token_1_4;
    wire dep_chan_vld_5_4;
    wire [26:0] dep_chan_data_5_4;
    wire token_5_4;
    wire [1:0] proc_5_data_FIFO_blk;
    wire [1:0] proc_5_data_PIPO_blk;
    wire [1:0] proc_5_start_FIFO_blk;
    wire [1:0] proc_5_TLF_FIFO_blk;
    wire [1:0] proc_5_input_sync_blk;
    wire [1:0] proc_5_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_5;
    reg [1:0] proc_dep_vld_vec_5_reg;
    wire [1:0] in_chan_dep_vld_vec_5;
    wire [53:0] in_chan_dep_data_vec_5;
    wire [1:0] token_in_vec_5;
    wire [1:0] out_chan_dep_vld_vec_5;
    wire [26:0] out_chan_dep_data_5;
    wire [1:0] token_out_vec_5;
    wire dl_detect_out_5;
    wire dep_chan_vld_1_5;
    wire [26:0] dep_chan_data_1_5;
    wire token_1_5;
    wire dep_chan_vld_4_5;
    wire [26:0] dep_chan_data_4_5;
    wire token_4_5;
    wire [8:0] proc_6_data_FIFO_blk;
    wire [8:0] proc_6_data_PIPO_blk;
    wire [8:0] proc_6_start_FIFO_blk;
    wire [8:0] proc_6_TLF_FIFO_blk;
    wire [8:0] proc_6_input_sync_blk;
    wire [8:0] proc_6_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_6;
    reg [8:0] proc_dep_vld_vec_6_reg;
    wire [8:0] in_chan_dep_vld_vec_6;
    wire [242:0] in_chan_dep_data_vec_6;
    wire [8:0] token_in_vec_6;
    wire [8:0] out_chan_dep_vld_vec_6;
    wire [26:0] out_chan_dep_data_6;
    wire [8:0] token_out_vec_6;
    wire dl_detect_out_6;
    wire dep_chan_vld_1_6;
    wire [26:0] dep_chan_data_1_6;
    wire token_1_6;
    wire dep_chan_vld_2_6;
    wire [26:0] dep_chan_data_2_6;
    wire token_2_6;
    wire dep_chan_vld_3_6;
    wire [26:0] dep_chan_data_3_6;
    wire token_3_6;
    wire dep_chan_vld_9_6;
    wire [26:0] dep_chan_data_9_6;
    wire token_9_6;
    wire dep_chan_vld_12_6;
    wire [26:0] dep_chan_data_12_6;
    wire token_12_6;
    wire dep_chan_vld_15_6;
    wire [26:0] dep_chan_data_15_6;
    wire token_15_6;
    wire dep_chan_vld_18_6;
    wire [26:0] dep_chan_data_18_6;
    wire token_18_6;
    wire dep_chan_vld_21_6;
    wire [26:0] dep_chan_data_21_6;
    wire token_21_6;
    wire dep_chan_vld_24_6;
    wire [26:0] dep_chan_data_24_6;
    wire token_24_6;
    wire [1:0] proc_7_data_FIFO_blk;
    wire [1:0] proc_7_data_PIPO_blk;
    wire [1:0] proc_7_start_FIFO_blk;
    wire [1:0] proc_7_TLF_FIFO_blk;
    wire [1:0] proc_7_input_sync_blk;
    wire [1:0] proc_7_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_7;
    reg [1:0] proc_dep_vld_vec_7_reg;
    wire [1:0] in_chan_dep_vld_vec_7;
    wire [53:0] in_chan_dep_data_vec_7;
    wire [1:0] token_in_vec_7;
    wire [1:0] out_chan_dep_vld_vec_7;
    wire [26:0] out_chan_dep_data_7;
    wire [1:0] token_out_vec_7;
    wire dl_detect_out_7;
    wire dep_chan_vld_1_7;
    wire [26:0] dep_chan_data_1_7;
    wire token_1_7;
    wire dep_chan_vld_8_7;
    wire [26:0] dep_chan_data_8_7;
    wire token_8_7;
    wire [1:0] proc_8_data_FIFO_blk;
    wire [1:0] proc_8_data_PIPO_blk;
    wire [1:0] proc_8_start_FIFO_blk;
    wire [1:0] proc_8_TLF_FIFO_blk;
    wire [1:0] proc_8_input_sync_blk;
    wire [1:0] proc_8_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_8;
    reg [1:0] proc_dep_vld_vec_8_reg;
    wire [1:0] in_chan_dep_vld_vec_8;
    wire [53:0] in_chan_dep_data_vec_8;
    wire [1:0] token_in_vec_8;
    wire [1:0] out_chan_dep_vld_vec_8;
    wire [26:0] out_chan_dep_data_8;
    wire [1:0] token_out_vec_8;
    wire dl_detect_out_8;
    wire dep_chan_vld_1_8;
    wire [26:0] dep_chan_data_1_8;
    wire token_1_8;
    wire dep_chan_vld_7_8;
    wire [26:0] dep_chan_data_7_8;
    wire token_7_8;
    wire [8:0] proc_9_data_FIFO_blk;
    wire [8:0] proc_9_data_PIPO_blk;
    wire [8:0] proc_9_start_FIFO_blk;
    wire [8:0] proc_9_TLF_FIFO_blk;
    wire [8:0] proc_9_input_sync_blk;
    wire [8:0] proc_9_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_9;
    reg [8:0] proc_dep_vld_vec_9_reg;
    wire [8:0] in_chan_dep_vld_vec_9;
    wire [242:0] in_chan_dep_data_vec_9;
    wire [8:0] token_in_vec_9;
    wire [8:0] out_chan_dep_vld_vec_9;
    wire [26:0] out_chan_dep_data_9;
    wire [8:0] token_out_vec_9;
    wire dl_detect_out_9;
    wire dep_chan_vld_1_9;
    wire [26:0] dep_chan_data_1_9;
    wire token_1_9;
    wire dep_chan_vld_2_9;
    wire [26:0] dep_chan_data_2_9;
    wire token_2_9;
    wire dep_chan_vld_3_9;
    wire [26:0] dep_chan_data_3_9;
    wire token_3_9;
    wire dep_chan_vld_6_9;
    wire [26:0] dep_chan_data_6_9;
    wire token_6_9;
    wire dep_chan_vld_12_9;
    wire [26:0] dep_chan_data_12_9;
    wire token_12_9;
    wire dep_chan_vld_15_9;
    wire [26:0] dep_chan_data_15_9;
    wire token_15_9;
    wire dep_chan_vld_18_9;
    wire [26:0] dep_chan_data_18_9;
    wire token_18_9;
    wire dep_chan_vld_21_9;
    wire [26:0] dep_chan_data_21_9;
    wire token_21_9;
    wire dep_chan_vld_24_9;
    wire [26:0] dep_chan_data_24_9;
    wire token_24_9;
    wire [1:0] proc_10_data_FIFO_blk;
    wire [1:0] proc_10_data_PIPO_blk;
    wire [1:0] proc_10_start_FIFO_blk;
    wire [1:0] proc_10_TLF_FIFO_blk;
    wire [1:0] proc_10_input_sync_blk;
    wire [1:0] proc_10_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_10;
    reg [1:0] proc_dep_vld_vec_10_reg;
    wire [1:0] in_chan_dep_vld_vec_10;
    wire [53:0] in_chan_dep_data_vec_10;
    wire [1:0] token_in_vec_10;
    wire [1:0] out_chan_dep_vld_vec_10;
    wire [26:0] out_chan_dep_data_10;
    wire [1:0] token_out_vec_10;
    wire dl_detect_out_10;
    wire dep_chan_vld_1_10;
    wire [26:0] dep_chan_data_1_10;
    wire token_1_10;
    wire dep_chan_vld_11_10;
    wire [26:0] dep_chan_data_11_10;
    wire token_11_10;
    wire [1:0] proc_11_data_FIFO_blk;
    wire [1:0] proc_11_data_PIPO_blk;
    wire [1:0] proc_11_start_FIFO_blk;
    wire [1:0] proc_11_TLF_FIFO_blk;
    wire [1:0] proc_11_input_sync_blk;
    wire [1:0] proc_11_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_11;
    reg [1:0] proc_dep_vld_vec_11_reg;
    wire [1:0] in_chan_dep_vld_vec_11;
    wire [53:0] in_chan_dep_data_vec_11;
    wire [1:0] token_in_vec_11;
    wire [1:0] out_chan_dep_vld_vec_11;
    wire [26:0] out_chan_dep_data_11;
    wire [1:0] token_out_vec_11;
    wire dl_detect_out_11;
    wire dep_chan_vld_1_11;
    wire [26:0] dep_chan_data_1_11;
    wire token_1_11;
    wire dep_chan_vld_10_11;
    wire [26:0] dep_chan_data_10_11;
    wire token_10_11;
    wire [8:0] proc_12_data_FIFO_blk;
    wire [8:0] proc_12_data_PIPO_blk;
    wire [8:0] proc_12_start_FIFO_blk;
    wire [8:0] proc_12_TLF_FIFO_blk;
    wire [8:0] proc_12_input_sync_blk;
    wire [8:0] proc_12_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_12;
    reg [8:0] proc_dep_vld_vec_12_reg;
    wire [8:0] in_chan_dep_vld_vec_12;
    wire [242:0] in_chan_dep_data_vec_12;
    wire [8:0] token_in_vec_12;
    wire [8:0] out_chan_dep_vld_vec_12;
    wire [26:0] out_chan_dep_data_12;
    wire [8:0] token_out_vec_12;
    wire dl_detect_out_12;
    wire dep_chan_vld_1_12;
    wire [26:0] dep_chan_data_1_12;
    wire token_1_12;
    wire dep_chan_vld_2_12;
    wire [26:0] dep_chan_data_2_12;
    wire token_2_12;
    wire dep_chan_vld_3_12;
    wire [26:0] dep_chan_data_3_12;
    wire token_3_12;
    wire dep_chan_vld_6_12;
    wire [26:0] dep_chan_data_6_12;
    wire token_6_12;
    wire dep_chan_vld_9_12;
    wire [26:0] dep_chan_data_9_12;
    wire token_9_12;
    wire dep_chan_vld_15_12;
    wire [26:0] dep_chan_data_15_12;
    wire token_15_12;
    wire dep_chan_vld_18_12;
    wire [26:0] dep_chan_data_18_12;
    wire token_18_12;
    wire dep_chan_vld_21_12;
    wire [26:0] dep_chan_data_21_12;
    wire token_21_12;
    wire dep_chan_vld_24_12;
    wire [26:0] dep_chan_data_24_12;
    wire token_24_12;
    wire [1:0] proc_13_data_FIFO_blk;
    wire [1:0] proc_13_data_PIPO_blk;
    wire [1:0] proc_13_start_FIFO_blk;
    wire [1:0] proc_13_TLF_FIFO_blk;
    wire [1:0] proc_13_input_sync_blk;
    wire [1:0] proc_13_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_13;
    reg [1:0] proc_dep_vld_vec_13_reg;
    wire [1:0] in_chan_dep_vld_vec_13;
    wire [53:0] in_chan_dep_data_vec_13;
    wire [1:0] token_in_vec_13;
    wire [1:0] out_chan_dep_vld_vec_13;
    wire [26:0] out_chan_dep_data_13;
    wire [1:0] token_out_vec_13;
    wire dl_detect_out_13;
    wire dep_chan_vld_1_13;
    wire [26:0] dep_chan_data_1_13;
    wire token_1_13;
    wire dep_chan_vld_14_13;
    wire [26:0] dep_chan_data_14_13;
    wire token_14_13;
    wire [1:0] proc_14_data_FIFO_blk;
    wire [1:0] proc_14_data_PIPO_blk;
    wire [1:0] proc_14_start_FIFO_blk;
    wire [1:0] proc_14_TLF_FIFO_blk;
    wire [1:0] proc_14_input_sync_blk;
    wire [1:0] proc_14_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_14;
    reg [1:0] proc_dep_vld_vec_14_reg;
    wire [1:0] in_chan_dep_vld_vec_14;
    wire [53:0] in_chan_dep_data_vec_14;
    wire [1:0] token_in_vec_14;
    wire [1:0] out_chan_dep_vld_vec_14;
    wire [26:0] out_chan_dep_data_14;
    wire [1:0] token_out_vec_14;
    wire dl_detect_out_14;
    wire dep_chan_vld_1_14;
    wire [26:0] dep_chan_data_1_14;
    wire token_1_14;
    wire dep_chan_vld_13_14;
    wire [26:0] dep_chan_data_13_14;
    wire token_13_14;
    wire [8:0] proc_15_data_FIFO_blk;
    wire [8:0] proc_15_data_PIPO_blk;
    wire [8:0] proc_15_start_FIFO_blk;
    wire [8:0] proc_15_TLF_FIFO_blk;
    wire [8:0] proc_15_input_sync_blk;
    wire [8:0] proc_15_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_15;
    reg [8:0] proc_dep_vld_vec_15_reg;
    wire [8:0] in_chan_dep_vld_vec_15;
    wire [242:0] in_chan_dep_data_vec_15;
    wire [8:0] token_in_vec_15;
    wire [8:0] out_chan_dep_vld_vec_15;
    wire [26:0] out_chan_dep_data_15;
    wire [8:0] token_out_vec_15;
    wire dl_detect_out_15;
    wire dep_chan_vld_1_15;
    wire [26:0] dep_chan_data_1_15;
    wire token_1_15;
    wire dep_chan_vld_2_15;
    wire [26:0] dep_chan_data_2_15;
    wire token_2_15;
    wire dep_chan_vld_3_15;
    wire [26:0] dep_chan_data_3_15;
    wire token_3_15;
    wire dep_chan_vld_6_15;
    wire [26:0] dep_chan_data_6_15;
    wire token_6_15;
    wire dep_chan_vld_9_15;
    wire [26:0] dep_chan_data_9_15;
    wire token_9_15;
    wire dep_chan_vld_12_15;
    wire [26:0] dep_chan_data_12_15;
    wire token_12_15;
    wire dep_chan_vld_18_15;
    wire [26:0] dep_chan_data_18_15;
    wire token_18_15;
    wire dep_chan_vld_21_15;
    wire [26:0] dep_chan_data_21_15;
    wire token_21_15;
    wire dep_chan_vld_24_15;
    wire [26:0] dep_chan_data_24_15;
    wire token_24_15;
    wire [1:0] proc_16_data_FIFO_blk;
    wire [1:0] proc_16_data_PIPO_blk;
    wire [1:0] proc_16_start_FIFO_blk;
    wire [1:0] proc_16_TLF_FIFO_blk;
    wire [1:0] proc_16_input_sync_blk;
    wire [1:0] proc_16_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_16;
    reg [1:0] proc_dep_vld_vec_16_reg;
    wire [1:0] in_chan_dep_vld_vec_16;
    wire [53:0] in_chan_dep_data_vec_16;
    wire [1:0] token_in_vec_16;
    wire [1:0] out_chan_dep_vld_vec_16;
    wire [26:0] out_chan_dep_data_16;
    wire [1:0] token_out_vec_16;
    wire dl_detect_out_16;
    wire dep_chan_vld_2_16;
    wire [26:0] dep_chan_data_2_16;
    wire token_2_16;
    wire dep_chan_vld_17_16;
    wire [26:0] dep_chan_data_17_16;
    wire token_17_16;
    wire [1:0] proc_17_data_FIFO_blk;
    wire [1:0] proc_17_data_PIPO_blk;
    wire [1:0] proc_17_start_FIFO_blk;
    wire [1:0] proc_17_TLF_FIFO_blk;
    wire [1:0] proc_17_input_sync_blk;
    wire [1:0] proc_17_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_17;
    reg [1:0] proc_dep_vld_vec_17_reg;
    wire [1:0] in_chan_dep_vld_vec_17;
    wire [53:0] in_chan_dep_data_vec_17;
    wire [1:0] token_in_vec_17;
    wire [1:0] out_chan_dep_vld_vec_17;
    wire [26:0] out_chan_dep_data_17;
    wire [1:0] token_out_vec_17;
    wire dl_detect_out_17;
    wire dep_chan_vld_2_17;
    wire [26:0] dep_chan_data_2_17;
    wire token_2_17;
    wire dep_chan_vld_16_17;
    wire [26:0] dep_chan_data_16_17;
    wire token_16_17;
    wire [8:0] proc_18_data_FIFO_blk;
    wire [8:0] proc_18_data_PIPO_blk;
    wire [8:0] proc_18_start_FIFO_blk;
    wire [8:0] proc_18_TLF_FIFO_blk;
    wire [8:0] proc_18_input_sync_blk;
    wire [8:0] proc_18_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_18;
    reg [8:0] proc_dep_vld_vec_18_reg;
    wire [8:0] in_chan_dep_vld_vec_18;
    wire [242:0] in_chan_dep_data_vec_18;
    wire [8:0] token_in_vec_18;
    wire [8:0] out_chan_dep_vld_vec_18;
    wire [26:0] out_chan_dep_data_18;
    wire [8:0] token_out_vec_18;
    wire dl_detect_out_18;
    wire dep_chan_vld_1_18;
    wire [26:0] dep_chan_data_1_18;
    wire token_1_18;
    wire dep_chan_vld_2_18;
    wire [26:0] dep_chan_data_2_18;
    wire token_2_18;
    wire dep_chan_vld_3_18;
    wire [26:0] dep_chan_data_3_18;
    wire token_3_18;
    wire dep_chan_vld_6_18;
    wire [26:0] dep_chan_data_6_18;
    wire token_6_18;
    wire dep_chan_vld_9_18;
    wire [26:0] dep_chan_data_9_18;
    wire token_9_18;
    wire dep_chan_vld_12_18;
    wire [26:0] dep_chan_data_12_18;
    wire token_12_18;
    wire dep_chan_vld_15_18;
    wire [26:0] dep_chan_data_15_18;
    wire token_15_18;
    wire dep_chan_vld_21_18;
    wire [26:0] dep_chan_data_21_18;
    wire token_21_18;
    wire dep_chan_vld_24_18;
    wire [26:0] dep_chan_data_24_18;
    wire token_24_18;
    wire [1:0] proc_19_data_FIFO_blk;
    wire [1:0] proc_19_data_PIPO_blk;
    wire [1:0] proc_19_start_FIFO_blk;
    wire [1:0] proc_19_TLF_FIFO_blk;
    wire [1:0] proc_19_input_sync_blk;
    wire [1:0] proc_19_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_19;
    reg [1:0] proc_dep_vld_vec_19_reg;
    wire [1:0] in_chan_dep_vld_vec_19;
    wire [53:0] in_chan_dep_data_vec_19;
    wire [1:0] token_in_vec_19;
    wire [1:0] out_chan_dep_vld_vec_19;
    wire [26:0] out_chan_dep_data_19;
    wire [1:0] token_out_vec_19;
    wire dl_detect_out_19;
    wire dep_chan_vld_2_19;
    wire [26:0] dep_chan_data_2_19;
    wire token_2_19;
    wire dep_chan_vld_20_19;
    wire [26:0] dep_chan_data_20_19;
    wire token_20_19;
    wire [1:0] proc_20_data_FIFO_blk;
    wire [1:0] proc_20_data_PIPO_blk;
    wire [1:0] proc_20_start_FIFO_blk;
    wire [1:0] proc_20_TLF_FIFO_blk;
    wire [1:0] proc_20_input_sync_blk;
    wire [1:0] proc_20_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_20;
    reg [1:0] proc_dep_vld_vec_20_reg;
    wire [1:0] in_chan_dep_vld_vec_20;
    wire [53:0] in_chan_dep_data_vec_20;
    wire [1:0] token_in_vec_20;
    wire [1:0] out_chan_dep_vld_vec_20;
    wire [26:0] out_chan_dep_data_20;
    wire [1:0] token_out_vec_20;
    wire dl_detect_out_20;
    wire dep_chan_vld_2_20;
    wire [26:0] dep_chan_data_2_20;
    wire token_2_20;
    wire dep_chan_vld_19_20;
    wire [26:0] dep_chan_data_19_20;
    wire token_19_20;
    wire [8:0] proc_21_data_FIFO_blk;
    wire [8:0] proc_21_data_PIPO_blk;
    wire [8:0] proc_21_start_FIFO_blk;
    wire [8:0] proc_21_TLF_FIFO_blk;
    wire [8:0] proc_21_input_sync_blk;
    wire [8:0] proc_21_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_21;
    reg [8:0] proc_dep_vld_vec_21_reg;
    wire [8:0] in_chan_dep_vld_vec_21;
    wire [242:0] in_chan_dep_data_vec_21;
    wire [8:0] token_in_vec_21;
    wire [8:0] out_chan_dep_vld_vec_21;
    wire [26:0] out_chan_dep_data_21;
    wire [8:0] token_out_vec_21;
    wire dl_detect_out_21;
    wire dep_chan_vld_1_21;
    wire [26:0] dep_chan_data_1_21;
    wire token_1_21;
    wire dep_chan_vld_2_21;
    wire [26:0] dep_chan_data_2_21;
    wire token_2_21;
    wire dep_chan_vld_3_21;
    wire [26:0] dep_chan_data_3_21;
    wire token_3_21;
    wire dep_chan_vld_6_21;
    wire [26:0] dep_chan_data_6_21;
    wire token_6_21;
    wire dep_chan_vld_9_21;
    wire [26:0] dep_chan_data_9_21;
    wire token_9_21;
    wire dep_chan_vld_12_21;
    wire [26:0] dep_chan_data_12_21;
    wire token_12_21;
    wire dep_chan_vld_15_21;
    wire [26:0] dep_chan_data_15_21;
    wire token_15_21;
    wire dep_chan_vld_18_21;
    wire [26:0] dep_chan_data_18_21;
    wire token_18_21;
    wire dep_chan_vld_24_21;
    wire [26:0] dep_chan_data_24_21;
    wire token_24_21;
    wire [1:0] proc_22_data_FIFO_blk;
    wire [1:0] proc_22_data_PIPO_blk;
    wire [1:0] proc_22_start_FIFO_blk;
    wire [1:0] proc_22_TLF_FIFO_blk;
    wire [1:0] proc_22_input_sync_blk;
    wire [1:0] proc_22_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_22;
    reg [1:0] proc_dep_vld_vec_22_reg;
    wire [1:0] in_chan_dep_vld_vec_22;
    wire [53:0] in_chan_dep_data_vec_22;
    wire [1:0] token_in_vec_22;
    wire [1:0] out_chan_dep_vld_vec_22;
    wire [26:0] out_chan_dep_data_22;
    wire [1:0] token_out_vec_22;
    wire dl_detect_out_22;
    wire dep_chan_vld_2_22;
    wire [26:0] dep_chan_data_2_22;
    wire token_2_22;
    wire dep_chan_vld_23_22;
    wire [26:0] dep_chan_data_23_22;
    wire token_23_22;
    wire [1:0] proc_23_data_FIFO_blk;
    wire [1:0] proc_23_data_PIPO_blk;
    wire [1:0] proc_23_start_FIFO_blk;
    wire [1:0] proc_23_TLF_FIFO_blk;
    wire [1:0] proc_23_input_sync_blk;
    wire [1:0] proc_23_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_23;
    reg [1:0] proc_dep_vld_vec_23_reg;
    wire [1:0] in_chan_dep_vld_vec_23;
    wire [53:0] in_chan_dep_data_vec_23;
    wire [1:0] token_in_vec_23;
    wire [1:0] out_chan_dep_vld_vec_23;
    wire [26:0] out_chan_dep_data_23;
    wire [1:0] token_out_vec_23;
    wire dl_detect_out_23;
    wire dep_chan_vld_2_23;
    wire [26:0] dep_chan_data_2_23;
    wire token_2_23;
    wire dep_chan_vld_22_23;
    wire [26:0] dep_chan_data_22_23;
    wire token_22_23;
    wire [8:0] proc_24_data_FIFO_blk;
    wire [8:0] proc_24_data_PIPO_blk;
    wire [8:0] proc_24_start_FIFO_blk;
    wire [8:0] proc_24_TLF_FIFO_blk;
    wire [8:0] proc_24_input_sync_blk;
    wire [8:0] proc_24_output_sync_blk;
    wire [8:0] proc_dep_vld_vec_24;
    reg [8:0] proc_dep_vld_vec_24_reg;
    wire [8:0] in_chan_dep_vld_vec_24;
    wire [242:0] in_chan_dep_data_vec_24;
    wire [8:0] token_in_vec_24;
    wire [8:0] out_chan_dep_vld_vec_24;
    wire [26:0] out_chan_dep_data_24;
    wire [8:0] token_out_vec_24;
    wire dl_detect_out_24;
    wire dep_chan_vld_1_24;
    wire [26:0] dep_chan_data_1_24;
    wire token_1_24;
    wire dep_chan_vld_2_24;
    wire [26:0] dep_chan_data_2_24;
    wire token_2_24;
    wire dep_chan_vld_3_24;
    wire [26:0] dep_chan_data_3_24;
    wire token_3_24;
    wire dep_chan_vld_6_24;
    wire [26:0] dep_chan_data_6_24;
    wire token_6_24;
    wire dep_chan_vld_9_24;
    wire [26:0] dep_chan_data_9_24;
    wire token_9_24;
    wire dep_chan_vld_12_24;
    wire [26:0] dep_chan_data_12_24;
    wire token_12_24;
    wire dep_chan_vld_15_24;
    wire [26:0] dep_chan_data_15_24;
    wire token_15_24;
    wire dep_chan_vld_18_24;
    wire [26:0] dep_chan_data_18_24;
    wire token_18_24;
    wire dep_chan_vld_21_24;
    wire [26:0] dep_chan_data_21_24;
    wire token_21_24;
    wire [1:0] proc_25_data_FIFO_blk;
    wire [1:0] proc_25_data_PIPO_blk;
    wire [1:0] proc_25_start_FIFO_blk;
    wire [1:0] proc_25_TLF_FIFO_blk;
    wire [1:0] proc_25_input_sync_blk;
    wire [1:0] proc_25_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_25;
    reg [1:0] proc_dep_vld_vec_25_reg;
    wire [1:0] in_chan_dep_vld_vec_25;
    wire [53:0] in_chan_dep_data_vec_25;
    wire [1:0] token_in_vec_25;
    wire [1:0] out_chan_dep_vld_vec_25;
    wire [26:0] out_chan_dep_data_25;
    wire [1:0] token_out_vec_25;
    wire dl_detect_out_25;
    wire dep_chan_vld_2_25;
    wire [26:0] dep_chan_data_2_25;
    wire token_2_25;
    wire dep_chan_vld_26_25;
    wire [26:0] dep_chan_data_26_25;
    wire token_26_25;
    wire [1:0] proc_26_data_FIFO_blk;
    wire [1:0] proc_26_data_PIPO_blk;
    wire [1:0] proc_26_start_FIFO_blk;
    wire [1:0] proc_26_TLF_FIFO_blk;
    wire [1:0] proc_26_input_sync_blk;
    wire [1:0] proc_26_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_26;
    reg [1:0] proc_dep_vld_vec_26_reg;
    wire [1:0] in_chan_dep_vld_vec_26;
    wire [53:0] in_chan_dep_data_vec_26;
    wire [1:0] token_in_vec_26;
    wire [1:0] out_chan_dep_vld_vec_26;
    wire [26:0] out_chan_dep_data_26;
    wire [1:0] token_out_vec_26;
    wire dl_detect_out_26;
    wire dep_chan_vld_2_26;
    wire [26:0] dep_chan_data_2_26;
    wire token_2_26;
    wire dep_chan_vld_25_26;
    wire [26:0] dep_chan_data_25_26;
    wire token_25_26;
    wire [26:0] dl_in_vec;
    wire dl_detect_out;
    wire token_clear;
    reg [26:0] origin;

    reg ap_done_reg_0;// for module grp_fft_manager_fu_258.fft_controller_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_0 <= 'b0;
        end
        else begin
            ap_done_reg_0 <= grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_continue;
        end
    end

    reg ap_done_reg_1;// for module grp_fft_manager_fu_258.fft_controller_1_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_1 <= 'b0;
        end
        else begin
            ap_done_reg_1 <= grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_continue;
        end
    end

    reg ap_done_reg_2;// for module grp_fft_manager_fu_258.fft_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_2 <= 'b0;
        end
        else begin
            ap_done_reg_2 <= grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_continue;
        end
    end

    reg ap_done_reg_3;// for module grp_fft_manager_fu_258.fft_2_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_3 <= 'b0;
        end
        else begin
            ap_done_reg_3 <= grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_continue;
        end
    end

    reg ap_done_reg_4;// for module grp_fft_manager_fu_258.fft_3_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_4 <= 'b0;
        end
        else begin
            ap_done_reg_4 <= grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_continue;
        end
    end

    reg ap_done_reg_5;// for module grp_fft_manager_fu_258.fft_4_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_5 <= 'b0;
        end
        else begin
            ap_done_reg_5 <= grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_continue;
        end
    end

    reg ap_done_reg_6;// for module grp_fft_manager_fu_258.fft_5_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_6 <= 'b0;
        end
        else begin
            ap_done_reg_6 <= grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_continue;
        end
    end

    reg ap_done_reg_7;// for module grp_fft_manager_fu_258.fft_6_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_7 <= 'b0;
        end
        else begin
            ap_done_reg_7 <= grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_continue;
        end
    end

    reg ap_done_reg_8;// for module grp_fft_manager_fu_258.fft_7_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_8 <= 'b0;
        end
        else begin
            ap_done_reg_8 <= grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_continue;
        end
    end

    reg ap_done_reg_9;// for module grp_fft_manager_fu_258.fft_8_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_9 <= 'b0;
        end
        else begin
            ap_done_reg_9 <= grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_continue;
        end
    end

    reg ap_done_reg_10;// for module grp_fft_manager_fu_258.fft_U0.fft_tx_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_10 <= 'b0;
        end
        else begin
            ap_done_reg_10 <= grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_continue;
        end
    end

    reg ap_done_reg_11;// for module grp_fft_manager_fu_258.fft_U0.fft_rx_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_11 <= 'b0;
        end
        else begin
            ap_done_reg_11 <= grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_continue;
        end
    end

    reg ap_done_reg_12;// for module grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_12 <= 'b0;
        end
        else begin
            ap_done_reg_12 <= grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_continue;
        end
    end

    reg ap_done_reg_13;// for module grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_13 <= 'b0;
        end
        else begin
            ap_done_reg_13 <= grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_continue;
        end
    end

    reg ap_done_reg_14;// for module grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_14 <= 'b0;
        end
        else begin
            ap_done_reg_14 <= grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_continue;
        end
    end

    reg ap_done_reg_15;// for module grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_15 <= 'b0;
        end
        else begin
            ap_done_reg_15 <= grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_continue;
        end
    end

    reg ap_done_reg_16;// for module grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_16 <= 'b0;
        end
        else begin
            ap_done_reg_16 <= grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_continue;
        end
    end

    reg ap_done_reg_17;// for module grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_17 <= 'b0;
        end
        else begin
            ap_done_reg_17 <= grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_continue;
        end
    end

    reg ap_done_reg_18;// for module grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_18 <= 'b0;
        end
        else begin
            ap_done_reg_18 <= grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_continue;
        end
    end

    reg ap_done_reg_19;// for module grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_19 <= 'b0;
        end
        else begin
            ap_done_reg_19 <= grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_continue;
        end
    end

    reg ap_done_reg_20;// for module grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_20 <= 'b0;
        end
        else begin
            ap_done_reg_20 <= grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_continue;
        end
    end

    reg ap_done_reg_21;// for module grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_21 <= 'b0;
        end
        else begin
            ap_done_reg_21 <= grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_continue;
        end
    end

    reg ap_done_reg_22;// for module grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_22 <= 'b0;
        end
        else begin
            ap_done_reg_22 <= grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_continue;
        end
    end

    reg ap_done_reg_23;// for module grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_23 <= 'b0;
        end
        else begin
            ap_done_reg_23 <= grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_continue;
        end
    end

    reg ap_done_reg_24;// for module grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_24 <= 'b0;
        end
        else begin
            ap_done_reg_24 <= grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_continue;
        end
    end

    reg ap_done_reg_25;// for module grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_25 <= 'b0;
        end
        else begin
            ap_done_reg_25 <= grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_continue;
        end
    end

reg [15:0] trans_in_cnt_0;// for process grp_fft_manager_fu_258.fft_controller_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_0 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_controller_U0.start_write == 1'b1) begin
        trans_in_cnt_0 <= trans_in_cnt_0 + 16'h1;
    end
    else begin
        trans_in_cnt_0 <= trans_in_cnt_0;
    end
end

reg [15:0] trans_out_cnt_0;// for process grp_fft_manager_fu_258.fft_controller_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_0 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_controller_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_controller_U0.ap_continue == 1'b1) begin
        trans_out_cnt_0 <= trans_out_cnt_0 + 16'h1;
    end
    else begin
        trans_out_cnt_0 <= trans_out_cnt_0;
    end
end

reg [15:0] trans_in_cnt_1;// for process grp_fft_manager_fu_258.fft_U0.fft_tx_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_1 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_U0.fft_tx_U0.start_write == 1'b1) begin
        trans_in_cnt_1 <= trans_in_cnt_1 + 16'h1;
    end
    else begin
        trans_in_cnt_1 <= trans_in_cnt_1;
    end
end

reg [15:0] trans_out_cnt_1;// for process grp_fft_manager_fu_258.fft_U0.fft_tx_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_1 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_continue == 1'b1) begin
        trans_out_cnt_1 <= trans_out_cnt_1 + 16'h1;
    end
    else begin
        trans_out_cnt_1 <= trans_out_cnt_1;
    end
end

reg [15:0] trans_in_cnt_2;// for process grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_2 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.start_write == 1'b1) begin
        trans_in_cnt_2 <= trans_in_cnt_2 + 16'h1;
    end
    else begin
        trans_in_cnt_2 <= trans_in_cnt_2;
    end
end

reg [15:0] trans_out_cnt_2;// for process grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_2 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_continue == 1'b1) begin
        trans_out_cnt_2 <= trans_out_cnt_2 + 16'h1;
    end
    else begin
        trans_out_cnt_2 <= trans_out_cnt_2;
    end
end

reg [15:0] trans_in_cnt_3;// for process grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_3 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.start_write == 1'b1) begin
        trans_in_cnt_3 <= trans_in_cnt_3 + 16'h1;
    end
    else begin
        trans_in_cnt_3 <= trans_in_cnt_3;
    end
end

reg [15:0] trans_out_cnt_3;// for process grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_3 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_continue == 1'b1) begin
        trans_out_cnt_3 <= trans_out_cnt_3 + 16'h1;
    end
    else begin
        trans_out_cnt_3 <= trans_out_cnt_3;
    end
end

reg [15:0] trans_in_cnt_4;// for process grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_4 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.start_write == 1'b1) begin
        trans_in_cnt_4 <= trans_in_cnt_4 + 16'h1;
    end
    else begin
        trans_in_cnt_4 <= trans_in_cnt_4;
    end
end

reg [15:0] trans_out_cnt_4;// for process grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_4 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_continue == 1'b1) begin
        trans_out_cnt_4 <= trans_out_cnt_4 + 16'h1;
    end
    else begin
        trans_out_cnt_4 <= trans_out_cnt_4;
    end
end

reg [15:0] trans_in_cnt_5;// for process grp_fft_manager_fu_258.fft_controller_1_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_5 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_controller_1_U0.start_write == 1'b1) begin
        trans_in_cnt_5 <= trans_in_cnt_5 + 16'h1;
    end
    else begin
        trans_in_cnt_5 <= trans_in_cnt_5;
    end
end

reg [15:0] trans_out_cnt_5;// for process grp_fft_manager_fu_258.fft_controller_1_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_5 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_controller_1_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_controller_1_U0.ap_continue == 1'b1) begin
        trans_out_cnt_5 <= trans_out_cnt_5 + 16'h1;
    end
    else begin
        trans_out_cnt_5 <= trans_out_cnt_5;
    end
end

reg [15:0] trans_in_cnt_6;// for process grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_6 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.start_write == 1'b1) begin
        trans_in_cnt_6 <= trans_in_cnt_6 + 16'h1;
    end
    else begin
        trans_in_cnt_6 <= trans_in_cnt_6;
    end
end

reg [15:0] trans_out_cnt_6;// for process grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_6 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_continue == 1'b1) begin
        trans_out_cnt_6 <= trans_out_cnt_6 + 16'h1;
    end
    else begin
        trans_out_cnt_6 <= trans_out_cnt_6;
    end
end

reg [15:0] trans_in_cnt_7;// for process grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_7 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.start_write == 1'b1) begin
        trans_in_cnt_7 <= trans_in_cnt_7 + 16'h1;
    end
    else begin
        trans_in_cnt_7 <= trans_in_cnt_7;
    end
end

reg [15:0] trans_out_cnt_7;// for process grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_7 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_continue == 1'b1) begin
        trans_out_cnt_7 <= trans_out_cnt_7 + 16'h1;
    end
    else begin
        trans_out_cnt_7 <= trans_out_cnt_7;
    end
end

reg [15:0] trans_in_cnt_8;// for process grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_8 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.start_write == 1'b1) begin
        trans_in_cnt_8 <= trans_in_cnt_8 + 16'h1;
    end
    else begin
        trans_in_cnt_8 <= trans_in_cnt_8;
    end
end

reg [15:0] trans_out_cnt_8;// for process grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_8 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_continue == 1'b1) begin
        trans_out_cnt_8 <= trans_out_cnt_8 + 16'h1;
    end
    else begin
        trans_out_cnt_8 <= trans_out_cnt_8;
    end
end

reg [15:0] trans_in_cnt_9;// for process grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_9 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.start_write == 1'b1) begin
        trans_in_cnt_9 <= trans_in_cnt_9 + 16'h1;
    end
    else begin
        trans_in_cnt_9 <= trans_in_cnt_9;
    end
end

reg [15:0] trans_out_cnt_9;// for process grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_9 <= 16'h0;
    end
    else if (grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done == 1'b1 && grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_continue == 1'b1) begin
        trans_out_cnt_9 <= trans_out_cnt_9 + 16'h1;
    end
    else begin
        trans_out_cnt_9 <= trans_out_cnt_9;
    end
end

    // Process: grp_fft_manager_fu_258.valid_splitter_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 0, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_0 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_0),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_0),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_0),
        .token_in_vec(token_in_vec_0),
        .dl_detect_in(dl_detect_out),
        .origin(origin[0]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_0),
        .out_chan_dep_data(out_chan_dep_data_0),
        .token_out_vec(token_out_vec_0),
        .dl_detect_out(dl_in_vec[0]));

    assign proc_0_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.valid_splitter_U0.valid_up_blk_n) | (~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_up_blk_n);
    assign proc_0_data_PIPO_blk[0] = 1'b0;
    assign proc_0_start_FIFO_blk[0] = 1'b0;
    assign proc_0_TLF_FIFO_blk[0] = 1'b0;
    assign proc_0_input_sync_blk[0] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready);
    assign proc_0_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_0[0] = dl_detect_out ? proc_dep_vld_vec_0_reg[0] : (proc_0_data_FIFO_blk[0] | proc_0_data_PIPO_blk[0] | proc_0_start_FIFO_blk[0] | proc_0_TLF_FIFO_blk[0] | proc_0_input_sync_blk[0] | proc_0_output_sync_blk[0]);
    assign proc_0_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.valid_splitter_U0.valid_down_blk_n) | (~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_down_blk_n);
    assign proc_0_data_PIPO_blk[1] = 1'b0;
    assign proc_0_start_FIFO_blk[1] = 1'b0;
    assign proc_0_TLF_FIFO_blk[1] = 1'b0;
    assign proc_0_input_sync_blk[1] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready);
    assign proc_0_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_0[1] = dl_detect_out ? proc_dep_vld_vec_0_reg[1] : (proc_0_data_FIFO_blk[1] | proc_0_data_PIPO_blk[1] | proc_0_start_FIFO_blk[1] | proc_0_TLF_FIFO_blk[1] | proc_0_input_sync_blk[1] | proc_0_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_0_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_0_reg <= proc_dep_vld_vec_0;
        end
    end
    assign in_chan_dep_vld_vec_0[0] = dep_chan_vld_1_0;
    assign in_chan_dep_data_vec_0[26 : 0] = dep_chan_data_1_0;
    assign token_in_vec_0[0] = token_1_0;
    assign in_chan_dep_vld_vec_0[1] = dep_chan_vld_2_0;
    assign in_chan_dep_data_vec_0[53 : 27] = dep_chan_data_2_0;
    assign token_in_vec_0[1] = token_2_0;
    assign dep_chan_vld_0_1 = out_chan_dep_vld_vec_0[0];
    assign dep_chan_data_0_1 = out_chan_dep_data_0;
    assign token_0_1 = token_out_vec_0[0];
    assign dep_chan_vld_0_2 = out_chan_dep_vld_vec_0[1];
    assign dep_chan_data_0_2 = out_chan_dep_data_0;
    assign token_0_2 = token_out_vec_0[1];

    // Process: grp_fft_manager_fu_258.fft_controller_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 1, 18, 18) angle_fft_kernel_hls_deadlock_detect_unit_1 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_1),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_1),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_1),
        .token_in_vec(token_in_vec_1),
        .dl_detect_in(dl_detect_out),
        .origin(origin[1]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_1),
        .out_chan_dep_data(out_chan_dep_data_1),
        .token_out_vec(token_out_vec_1),
        .dl_detect_out(dl_in_vec[1]));

    assign proc_1_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_304_2_fu_132.valid_up_blk_n);
    assign proc_1_data_PIPO_blk[0] = 1'b0;
    assign proc_1_start_FIFO_blk[0] = 1'b0;
    assign proc_1_TLF_FIFO_blk[0] = 1'b0;
    assign proc_1_input_sync_blk[0] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready);
    assign proc_1_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_1[0] = dl_detect_out ? proc_dep_vld_vec_1_reg[0] : (proc_1_data_FIFO_blk[0] | proc_1_data_PIPO_blk[0] | proc_1_start_FIFO_blk[0] | proc_1_TLF_FIFO_blk[0] | proc_1_input_sync_blk[0] | proc_1_output_sync_blk[0]);
    assign proc_1_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[1] = 1'b0;
    assign proc_1_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_U0_U.if_read);
    assign proc_1_TLF_FIFO_blk[1] = 1'b0;
    assign proc_1_input_sync_blk[1] = 1'b0;
    assign proc_1_output_sync_blk[1] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_1[1] = dl_detect_out ? proc_dep_vld_vec_1_reg[1] : (proc_1_data_FIFO_blk[1] | proc_1_data_PIPO_blk[1] | proc_1_start_FIFO_blk[1] | proc_1_TLF_FIFO_blk[1] | proc_1_input_sync_blk[1] | proc_1_output_sync_blk[1]);
    assign proc_1_data_FIFO_blk[2] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n);
    assign proc_1_data_PIPO_blk[2] = 1'b0;
    assign proc_1_start_FIFO_blk[2] = 1'b0;
    assign proc_1_TLF_FIFO_blk[2] = 1'b0;
    assign proc_1_input_sync_blk[2] = 1'b0;
    assign proc_1_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_1[2] = dl_detect_out ? proc_dep_vld_vec_1_reg[2] : (proc_1_data_FIFO_blk[2] | proc_1_data_PIPO_blk[2] | proc_1_start_FIFO_blk[2] | proc_1_TLF_FIFO_blk[2] | proc_1_input_sync_blk[2] | proc_1_output_sync_blk[2]);
    assign proc_1_data_FIFO_blk[3] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[3] = 1'b0;
    assign proc_1_start_FIFO_blk[3] = 1'b0;
    assign proc_1_TLF_FIFO_blk[3] = 1'b0;
    assign proc_1_input_sync_blk[3] = 1'b0;
    assign proc_1_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_1[3] = dl_detect_out ? proc_dep_vld_vec_1_reg[3] : (proc_1_data_FIFO_blk[3] | proc_1_data_PIPO_blk[3] | proc_1_start_FIFO_blk[3] | proc_1_TLF_FIFO_blk[3] | proc_1_input_sync_blk[3] | proc_1_output_sync_blk[3]);
    assign proc_1_data_FIFO_blk[4] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[4] = 1'b0;
    assign proc_1_start_FIFO_blk[4] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_read);
    assign proc_1_TLF_FIFO_blk[4] = 1'b0;
    assign proc_1_input_sync_blk[4] = 1'b0;
    assign proc_1_output_sync_blk[4] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_1[4] = dl_detect_out ? proc_dep_vld_vec_1_reg[4] : (proc_1_data_FIFO_blk[4] | proc_1_data_PIPO_blk[4] | proc_1_start_FIFO_blk[4] | proc_1_TLF_FIFO_blk[4] | proc_1_input_sync_blk[4] | proc_1_output_sync_blk[4]);
    assign proc_1_data_FIFO_blk[5] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n);
    assign proc_1_data_PIPO_blk[5] = 1'b0;
    assign proc_1_start_FIFO_blk[5] = 1'b0;
    assign proc_1_TLF_FIFO_blk[5] = 1'b0;
    assign proc_1_input_sync_blk[5] = 1'b0;
    assign proc_1_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_1[5] = dl_detect_out ? proc_dep_vld_vec_1_reg[5] : (proc_1_data_FIFO_blk[5] | proc_1_data_PIPO_blk[5] | proc_1_start_FIFO_blk[5] | proc_1_TLF_FIFO_blk[5] | proc_1_input_sync_blk[5] | proc_1_output_sync_blk[5]);
    assign proc_1_data_FIFO_blk[6] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[6] = 1'b0;
    assign proc_1_start_FIFO_blk[6] = 1'b0;
    assign proc_1_TLF_FIFO_blk[6] = 1'b0;
    assign proc_1_input_sync_blk[6] = 1'b0;
    assign proc_1_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_1[6] = dl_detect_out ? proc_dep_vld_vec_1_reg[6] : (proc_1_data_FIFO_blk[6] | proc_1_data_PIPO_blk[6] | proc_1_start_FIFO_blk[6] | proc_1_TLF_FIFO_blk[6] | proc_1_input_sync_blk[6] | proc_1_output_sync_blk[6]);
    assign proc_1_data_FIFO_blk[7] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[7] = 1'b0;
    assign proc_1_start_FIFO_blk[7] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_read);
    assign proc_1_TLF_FIFO_blk[7] = 1'b0;
    assign proc_1_input_sync_blk[7] = 1'b0;
    assign proc_1_output_sync_blk[7] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_1[7] = dl_detect_out ? proc_dep_vld_vec_1_reg[7] : (proc_1_data_FIFO_blk[7] | proc_1_data_PIPO_blk[7] | proc_1_start_FIFO_blk[7] | proc_1_TLF_FIFO_blk[7] | proc_1_input_sync_blk[7] | proc_1_output_sync_blk[7]);
    assign proc_1_data_FIFO_blk[8] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n);
    assign proc_1_data_PIPO_blk[8] = 1'b0;
    assign proc_1_start_FIFO_blk[8] = 1'b0;
    assign proc_1_TLF_FIFO_blk[8] = 1'b0;
    assign proc_1_input_sync_blk[8] = 1'b0;
    assign proc_1_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_1[8] = dl_detect_out ? proc_dep_vld_vec_1_reg[8] : (proc_1_data_FIFO_blk[8] | proc_1_data_PIPO_blk[8] | proc_1_start_FIFO_blk[8] | proc_1_TLF_FIFO_blk[8] | proc_1_input_sync_blk[8] | proc_1_output_sync_blk[8]);
    assign proc_1_data_FIFO_blk[9] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[9] = 1'b0;
    assign proc_1_start_FIFO_blk[9] = 1'b0;
    assign proc_1_TLF_FIFO_blk[9] = 1'b0;
    assign proc_1_input_sync_blk[9] = 1'b0;
    assign proc_1_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_1[9] = dl_detect_out ? proc_dep_vld_vec_1_reg[9] : (proc_1_data_FIFO_blk[9] | proc_1_data_PIPO_blk[9] | proc_1_start_FIFO_blk[9] | proc_1_TLF_FIFO_blk[9] | proc_1_input_sync_blk[9] | proc_1_output_sync_blk[9]);
    assign proc_1_data_FIFO_blk[10] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[10] = 1'b0;
    assign proc_1_start_FIFO_blk[10] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_read);
    assign proc_1_TLF_FIFO_blk[10] = 1'b0;
    assign proc_1_input_sync_blk[10] = 1'b0;
    assign proc_1_output_sync_blk[10] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_1[10] = dl_detect_out ? proc_dep_vld_vec_1_reg[10] : (proc_1_data_FIFO_blk[10] | proc_1_data_PIPO_blk[10] | proc_1_start_FIFO_blk[10] | proc_1_TLF_FIFO_blk[10] | proc_1_input_sync_blk[10] | proc_1_output_sync_blk[10]);
    assign proc_1_data_FIFO_blk[11] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n);
    assign proc_1_data_PIPO_blk[11] = 1'b0;
    assign proc_1_start_FIFO_blk[11] = 1'b0;
    assign proc_1_TLF_FIFO_blk[11] = 1'b0;
    assign proc_1_input_sync_blk[11] = 1'b0;
    assign proc_1_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_1[11] = dl_detect_out ? proc_dep_vld_vec_1_reg[11] : (proc_1_data_FIFO_blk[11] | proc_1_data_PIPO_blk[11] | proc_1_start_FIFO_blk[11] | proc_1_TLF_FIFO_blk[11] | proc_1_input_sync_blk[11] | proc_1_output_sync_blk[11]);
    assign proc_1_data_FIFO_blk[12] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_1_data_PIPO_blk[12] = 1'b0;
    assign proc_1_start_FIFO_blk[12] = 1'b0;
    assign proc_1_TLF_FIFO_blk[12] = 1'b0;
    assign proc_1_input_sync_blk[12] = 1'b0;
    assign proc_1_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_1[12] = dl_detect_out ? proc_dep_vld_vec_1_reg[12] : (proc_1_data_FIFO_blk[12] | proc_1_data_PIPO_blk[12] | proc_1_start_FIFO_blk[12] | proc_1_TLF_FIFO_blk[12] | proc_1_input_sync_blk[12] | proc_1_output_sync_blk[12]);
    assign proc_1_data_FIFO_blk[13] = 1'b0;
    assign proc_1_data_PIPO_blk[13] = 1'b0;
    assign proc_1_start_FIFO_blk[13] = 1'b0;
    assign proc_1_TLF_FIFO_blk[13] = 1'b0;
    assign proc_1_input_sync_blk[13] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready);
    assign proc_1_output_sync_blk[13] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_1[13] = dl_detect_out ? proc_dep_vld_vec_1_reg[13] : (proc_1_data_FIFO_blk[13] | proc_1_data_PIPO_blk[13] | proc_1_start_FIFO_blk[13] | proc_1_TLF_FIFO_blk[13] | proc_1_input_sync_blk[13] | proc_1_output_sync_blk[13]);
    assign proc_1_data_FIFO_blk[14] = 1'b0;
    assign proc_1_data_PIPO_blk[14] = 1'b0;
    assign proc_1_start_FIFO_blk[14] = 1'b0;
    assign proc_1_TLF_FIFO_blk[14] = 1'b0;
    assign proc_1_input_sync_blk[14] = 1'b0;
    assign proc_1_output_sync_blk[14] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_1[14] = dl_detect_out ? proc_dep_vld_vec_1_reg[14] : (proc_1_data_FIFO_blk[14] | proc_1_data_PIPO_blk[14] | proc_1_start_FIFO_blk[14] | proc_1_TLF_FIFO_blk[14] | proc_1_input_sync_blk[14] | proc_1_output_sync_blk[14]);
    assign proc_1_data_FIFO_blk[15] = 1'b0;
    assign proc_1_data_PIPO_blk[15] = 1'b0;
    assign proc_1_start_FIFO_blk[15] = 1'b0;
    assign proc_1_TLF_FIFO_blk[15] = 1'b0;
    assign proc_1_input_sync_blk[15] = 1'b0;
    assign proc_1_output_sync_blk[15] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_1[15] = dl_detect_out ? proc_dep_vld_vec_1_reg[15] : (proc_1_data_FIFO_blk[15] | proc_1_data_PIPO_blk[15] | proc_1_start_FIFO_blk[15] | proc_1_TLF_FIFO_blk[15] | proc_1_input_sync_blk[15] | proc_1_output_sync_blk[15]);
    assign proc_1_data_FIFO_blk[16] = 1'b0;
    assign proc_1_data_PIPO_blk[16] = 1'b0;
    assign proc_1_start_FIFO_blk[16] = 1'b0;
    assign proc_1_TLF_FIFO_blk[16] = 1'b0;
    assign proc_1_input_sync_blk[16] = 1'b0;
    assign proc_1_output_sync_blk[16] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_1[16] = dl_detect_out ? proc_dep_vld_vec_1_reg[16] : (proc_1_data_FIFO_blk[16] | proc_1_data_PIPO_blk[16] | proc_1_start_FIFO_blk[16] | proc_1_TLF_FIFO_blk[16] | proc_1_input_sync_blk[16] | proc_1_output_sync_blk[16]);
    assign proc_1_data_FIFO_blk[17] = 1'b0;
    assign proc_1_data_PIPO_blk[17] = 1'b0;
    assign proc_1_start_FIFO_blk[17] = 1'b0;
    assign proc_1_TLF_FIFO_blk[17] = 1'b0;
    assign proc_1_input_sync_blk[17] = 1'b0;
    assign proc_1_output_sync_blk[17] = 1'b0 | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_1[17] = dl_detect_out ? proc_dep_vld_vec_1_reg[17] : (proc_1_data_FIFO_blk[17] | proc_1_data_PIPO_blk[17] | proc_1_start_FIFO_blk[17] | proc_1_TLF_FIFO_blk[17] | proc_1_input_sync_blk[17] | proc_1_output_sync_blk[17]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_1_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_1_reg <= proc_dep_vld_vec_1;
        end
    end
    assign in_chan_dep_vld_vec_1[0] = dep_chan_vld_0_1;
    assign in_chan_dep_data_vec_1[26 : 0] = dep_chan_data_0_1;
    assign token_in_vec_1[0] = token_0_1;
    assign in_chan_dep_vld_vec_1[1] = dep_chan_vld_2_1;
    assign in_chan_dep_data_vec_1[53 : 27] = dep_chan_data_2_1;
    assign token_in_vec_1[1] = token_2_1;
    assign in_chan_dep_vld_vec_1[2] = dep_chan_vld_3_1;
    assign in_chan_dep_data_vec_1[80 : 54] = dep_chan_data_3_1;
    assign token_in_vec_1[2] = token_3_1;
    assign in_chan_dep_vld_vec_1[3] = dep_chan_vld_4_1;
    assign in_chan_dep_data_vec_1[107 : 81] = dep_chan_data_4_1;
    assign token_in_vec_1[3] = token_4_1;
    assign in_chan_dep_vld_vec_1[4] = dep_chan_vld_5_1;
    assign in_chan_dep_data_vec_1[134 : 108] = dep_chan_data_5_1;
    assign token_in_vec_1[4] = token_5_1;
    assign in_chan_dep_vld_vec_1[5] = dep_chan_vld_6_1;
    assign in_chan_dep_data_vec_1[161 : 135] = dep_chan_data_6_1;
    assign token_in_vec_1[5] = token_6_1;
    assign in_chan_dep_vld_vec_1[6] = dep_chan_vld_7_1;
    assign in_chan_dep_data_vec_1[188 : 162] = dep_chan_data_7_1;
    assign token_in_vec_1[6] = token_7_1;
    assign in_chan_dep_vld_vec_1[7] = dep_chan_vld_8_1;
    assign in_chan_dep_data_vec_1[215 : 189] = dep_chan_data_8_1;
    assign token_in_vec_1[7] = token_8_1;
    assign in_chan_dep_vld_vec_1[8] = dep_chan_vld_9_1;
    assign in_chan_dep_data_vec_1[242 : 216] = dep_chan_data_9_1;
    assign token_in_vec_1[8] = token_9_1;
    assign in_chan_dep_vld_vec_1[9] = dep_chan_vld_10_1;
    assign in_chan_dep_data_vec_1[269 : 243] = dep_chan_data_10_1;
    assign token_in_vec_1[9] = token_10_1;
    assign in_chan_dep_vld_vec_1[10] = dep_chan_vld_11_1;
    assign in_chan_dep_data_vec_1[296 : 270] = dep_chan_data_11_1;
    assign token_in_vec_1[10] = token_11_1;
    assign in_chan_dep_vld_vec_1[11] = dep_chan_vld_12_1;
    assign in_chan_dep_data_vec_1[323 : 297] = dep_chan_data_12_1;
    assign token_in_vec_1[11] = token_12_1;
    assign in_chan_dep_vld_vec_1[12] = dep_chan_vld_13_1;
    assign in_chan_dep_data_vec_1[350 : 324] = dep_chan_data_13_1;
    assign token_in_vec_1[12] = token_13_1;
    assign in_chan_dep_vld_vec_1[13] = dep_chan_vld_14_1;
    assign in_chan_dep_data_vec_1[377 : 351] = dep_chan_data_14_1;
    assign token_in_vec_1[13] = token_14_1;
    assign in_chan_dep_vld_vec_1[14] = dep_chan_vld_15_1;
    assign in_chan_dep_data_vec_1[404 : 378] = dep_chan_data_15_1;
    assign token_in_vec_1[14] = token_15_1;
    assign in_chan_dep_vld_vec_1[15] = dep_chan_vld_18_1;
    assign in_chan_dep_data_vec_1[431 : 405] = dep_chan_data_18_1;
    assign token_in_vec_1[15] = token_18_1;
    assign in_chan_dep_vld_vec_1[16] = dep_chan_vld_21_1;
    assign in_chan_dep_data_vec_1[458 : 432] = dep_chan_data_21_1;
    assign token_in_vec_1[16] = token_21_1;
    assign in_chan_dep_vld_vec_1[17] = dep_chan_vld_24_1;
    assign in_chan_dep_data_vec_1[485 : 459] = dep_chan_data_24_1;
    assign token_in_vec_1[17] = token_24_1;
    assign dep_chan_vld_1_0 = out_chan_dep_vld_vec_1[0];
    assign dep_chan_data_1_0 = out_chan_dep_data_1;
    assign token_1_0 = token_out_vec_1[0];
    assign dep_chan_vld_1_3 = out_chan_dep_vld_vec_1[1];
    assign dep_chan_data_1_3 = out_chan_dep_data_1;
    assign token_1_3 = token_out_vec_1[1];
    assign dep_chan_vld_1_4 = out_chan_dep_vld_vec_1[2];
    assign dep_chan_data_1_4 = out_chan_dep_data_1;
    assign token_1_4 = token_out_vec_1[2];
    assign dep_chan_vld_1_5 = out_chan_dep_vld_vec_1[3];
    assign dep_chan_data_1_5 = out_chan_dep_data_1;
    assign token_1_5 = token_out_vec_1[3];
    assign dep_chan_vld_1_6 = out_chan_dep_vld_vec_1[4];
    assign dep_chan_data_1_6 = out_chan_dep_data_1;
    assign token_1_6 = token_out_vec_1[4];
    assign dep_chan_vld_1_7 = out_chan_dep_vld_vec_1[5];
    assign dep_chan_data_1_7 = out_chan_dep_data_1;
    assign token_1_7 = token_out_vec_1[5];
    assign dep_chan_vld_1_8 = out_chan_dep_vld_vec_1[6];
    assign dep_chan_data_1_8 = out_chan_dep_data_1;
    assign token_1_8 = token_out_vec_1[6];
    assign dep_chan_vld_1_9 = out_chan_dep_vld_vec_1[7];
    assign dep_chan_data_1_9 = out_chan_dep_data_1;
    assign token_1_9 = token_out_vec_1[7];
    assign dep_chan_vld_1_10 = out_chan_dep_vld_vec_1[8];
    assign dep_chan_data_1_10 = out_chan_dep_data_1;
    assign token_1_10 = token_out_vec_1[8];
    assign dep_chan_vld_1_11 = out_chan_dep_vld_vec_1[9];
    assign dep_chan_data_1_11 = out_chan_dep_data_1;
    assign token_1_11 = token_out_vec_1[9];
    assign dep_chan_vld_1_12 = out_chan_dep_vld_vec_1[10];
    assign dep_chan_data_1_12 = out_chan_dep_data_1;
    assign token_1_12 = token_out_vec_1[10];
    assign dep_chan_vld_1_13 = out_chan_dep_vld_vec_1[11];
    assign dep_chan_data_1_13 = out_chan_dep_data_1;
    assign token_1_13 = token_out_vec_1[11];
    assign dep_chan_vld_1_14 = out_chan_dep_vld_vec_1[12];
    assign dep_chan_data_1_14 = out_chan_dep_data_1;
    assign token_1_14 = token_out_vec_1[12];
    assign dep_chan_vld_1_2 = out_chan_dep_vld_vec_1[13];
    assign dep_chan_data_1_2 = out_chan_dep_data_1;
    assign token_1_2 = token_out_vec_1[13];
    assign dep_chan_vld_1_15 = out_chan_dep_vld_vec_1[14];
    assign dep_chan_data_1_15 = out_chan_dep_data_1;
    assign token_1_15 = token_out_vec_1[14];
    assign dep_chan_vld_1_18 = out_chan_dep_vld_vec_1[15];
    assign dep_chan_data_1_18 = out_chan_dep_data_1;
    assign token_1_18 = token_out_vec_1[15];
    assign dep_chan_vld_1_21 = out_chan_dep_vld_vec_1[16];
    assign dep_chan_data_1_21 = out_chan_dep_data_1;
    assign token_1_21 = token_out_vec_1[16];
    assign dep_chan_vld_1_24 = out_chan_dep_vld_vec_1[17];
    assign dep_chan_data_1_24 = out_chan_dep_data_1;
    assign token_1_24 = token_out_vec_1[17];

    // Process: grp_fft_manager_fu_258.fft_controller_1_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 2, 18, 18) angle_fft_kernel_hls_deadlock_detect_unit_2 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_2),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_2),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_2),
        .token_in_vec(token_in_vec_2),
        .dl_detect_in(dl_detect_out),
        .origin(origin[2]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_2),
        .out_chan_dep_data(out_chan_dep_data_2),
        .token_out_vec(token_out_vec_2),
        .dl_detect_out(dl_in_vec[2]));

    assign proc_2_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_304_2_fu_132.valid_down_blk_n);
    assign proc_2_data_PIPO_blk[0] = 1'b0;
    assign proc_2_start_FIFO_blk[0] = 1'b0;
    assign proc_2_TLF_FIFO_blk[0] = 1'b0;
    assign proc_2_input_sync_blk[0] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready);
    assign proc_2_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_2[0] = dl_detect_out ? proc_dep_vld_vec_2_reg[0] : (proc_2_data_FIFO_blk[0] | proc_2_data_PIPO_blk[0] | proc_2_start_FIFO_blk[0] | proc_2_TLF_FIFO_blk[0] | proc_2_input_sync_blk[0] | proc_2_output_sync_blk[0]);
    assign proc_2_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[1] = 1'b0;
    assign proc_2_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_read);
    assign proc_2_TLF_FIFO_blk[1] = 1'b0;
    assign proc_2_input_sync_blk[1] = 1'b0;
    assign proc_2_output_sync_blk[1] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_2[1] = dl_detect_out ? proc_dep_vld_vec_2_reg[1] : (proc_2_data_FIFO_blk[1] | proc_2_data_PIPO_blk[1] | proc_2_start_FIFO_blk[1] | proc_2_TLF_FIFO_blk[1] | proc_2_input_sync_blk[1] | proc_2_output_sync_blk[1]);
    assign proc_2_data_FIFO_blk[2] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n);
    assign proc_2_data_PIPO_blk[2] = 1'b0;
    assign proc_2_start_FIFO_blk[2] = 1'b0;
    assign proc_2_TLF_FIFO_blk[2] = 1'b0;
    assign proc_2_input_sync_blk[2] = 1'b0;
    assign proc_2_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_2[2] = dl_detect_out ? proc_dep_vld_vec_2_reg[2] : (proc_2_data_FIFO_blk[2] | proc_2_data_PIPO_blk[2] | proc_2_start_FIFO_blk[2] | proc_2_TLF_FIFO_blk[2] | proc_2_input_sync_blk[2] | proc_2_output_sync_blk[2]);
    assign proc_2_data_FIFO_blk[3] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[3] = 1'b0;
    assign proc_2_start_FIFO_blk[3] = 1'b0;
    assign proc_2_TLF_FIFO_blk[3] = 1'b0;
    assign proc_2_input_sync_blk[3] = 1'b0;
    assign proc_2_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_2[3] = dl_detect_out ? proc_dep_vld_vec_2_reg[3] : (proc_2_data_FIFO_blk[3] | proc_2_data_PIPO_blk[3] | proc_2_start_FIFO_blk[3] | proc_2_TLF_FIFO_blk[3] | proc_2_input_sync_blk[3] | proc_2_output_sync_blk[3]);
    assign proc_2_data_FIFO_blk[4] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[4] = 1'b0;
    assign proc_2_start_FIFO_blk[4] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_read);
    assign proc_2_TLF_FIFO_blk[4] = 1'b0;
    assign proc_2_input_sync_blk[4] = 1'b0;
    assign proc_2_output_sync_blk[4] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_2[4] = dl_detect_out ? proc_dep_vld_vec_2_reg[4] : (proc_2_data_FIFO_blk[4] | proc_2_data_PIPO_blk[4] | proc_2_start_FIFO_blk[4] | proc_2_TLF_FIFO_blk[4] | proc_2_input_sync_blk[4] | proc_2_output_sync_blk[4]);
    assign proc_2_data_FIFO_blk[5] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n);
    assign proc_2_data_PIPO_blk[5] = 1'b0;
    assign proc_2_start_FIFO_blk[5] = 1'b0;
    assign proc_2_TLF_FIFO_blk[5] = 1'b0;
    assign proc_2_input_sync_blk[5] = 1'b0;
    assign proc_2_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_2[5] = dl_detect_out ? proc_dep_vld_vec_2_reg[5] : (proc_2_data_FIFO_blk[5] | proc_2_data_PIPO_blk[5] | proc_2_start_FIFO_blk[5] | proc_2_TLF_FIFO_blk[5] | proc_2_input_sync_blk[5] | proc_2_output_sync_blk[5]);
    assign proc_2_data_FIFO_blk[6] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[6] = 1'b0;
    assign proc_2_start_FIFO_blk[6] = 1'b0;
    assign proc_2_TLF_FIFO_blk[6] = 1'b0;
    assign proc_2_input_sync_blk[6] = 1'b0;
    assign proc_2_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_2[6] = dl_detect_out ? proc_dep_vld_vec_2_reg[6] : (proc_2_data_FIFO_blk[6] | proc_2_data_PIPO_blk[6] | proc_2_start_FIFO_blk[6] | proc_2_TLF_FIFO_blk[6] | proc_2_input_sync_blk[6] | proc_2_output_sync_blk[6]);
    assign proc_2_data_FIFO_blk[7] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[7] = 1'b0;
    assign proc_2_start_FIFO_blk[7] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_read);
    assign proc_2_TLF_FIFO_blk[7] = 1'b0;
    assign proc_2_input_sync_blk[7] = 1'b0;
    assign proc_2_output_sync_blk[7] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_2[7] = dl_detect_out ? proc_dep_vld_vec_2_reg[7] : (proc_2_data_FIFO_blk[7] | proc_2_data_PIPO_blk[7] | proc_2_start_FIFO_blk[7] | proc_2_TLF_FIFO_blk[7] | proc_2_input_sync_blk[7] | proc_2_output_sync_blk[7]);
    assign proc_2_data_FIFO_blk[8] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n);
    assign proc_2_data_PIPO_blk[8] = 1'b0;
    assign proc_2_start_FIFO_blk[8] = 1'b0;
    assign proc_2_TLF_FIFO_blk[8] = 1'b0;
    assign proc_2_input_sync_blk[8] = 1'b0;
    assign proc_2_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_2[8] = dl_detect_out ? proc_dep_vld_vec_2_reg[8] : (proc_2_data_FIFO_blk[8] | proc_2_data_PIPO_blk[8] | proc_2_start_FIFO_blk[8] | proc_2_TLF_FIFO_blk[8] | proc_2_input_sync_blk[8] | proc_2_output_sync_blk[8]);
    assign proc_2_data_FIFO_blk[9] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[9] = 1'b0;
    assign proc_2_start_FIFO_blk[9] = 1'b0;
    assign proc_2_TLF_FIFO_blk[9] = 1'b0;
    assign proc_2_input_sync_blk[9] = 1'b0;
    assign proc_2_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_2[9] = dl_detect_out ? proc_dep_vld_vec_2_reg[9] : (proc_2_data_FIFO_blk[9] | proc_2_data_PIPO_blk[9] | proc_2_start_FIFO_blk[9] | proc_2_TLF_FIFO_blk[9] | proc_2_input_sync_blk[9] | proc_2_output_sync_blk[9]);
    assign proc_2_data_FIFO_blk[10] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[10] = 1'b0;
    assign proc_2_start_FIFO_blk[10] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_read);
    assign proc_2_TLF_FIFO_blk[10] = 1'b0;
    assign proc_2_input_sync_blk[10] = 1'b0;
    assign proc_2_output_sync_blk[10] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_2[10] = dl_detect_out ? proc_dep_vld_vec_2_reg[10] : (proc_2_data_FIFO_blk[10] | proc_2_data_PIPO_blk[10] | proc_2_start_FIFO_blk[10] | proc_2_TLF_FIFO_blk[10] | proc_2_input_sync_blk[10] | proc_2_output_sync_blk[10]);
    assign proc_2_data_FIFO_blk[11] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n);
    assign proc_2_data_PIPO_blk[11] = 1'b0;
    assign proc_2_start_FIFO_blk[11] = 1'b0;
    assign proc_2_TLF_FIFO_blk[11] = 1'b0;
    assign proc_2_input_sync_blk[11] = 1'b0;
    assign proc_2_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_2[11] = dl_detect_out ? proc_dep_vld_vec_2_reg[11] : (proc_2_data_FIFO_blk[11] | proc_2_data_PIPO_blk[11] | proc_2_start_FIFO_blk[11] | proc_2_TLF_FIFO_blk[11] | proc_2_input_sync_blk[11] | proc_2_output_sync_blk[11]);
    assign proc_2_data_FIFO_blk[12] = 1'b0 | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n);
    assign proc_2_data_PIPO_blk[12] = 1'b0;
    assign proc_2_start_FIFO_blk[12] = 1'b0;
    assign proc_2_TLF_FIFO_blk[12] = 1'b0;
    assign proc_2_input_sync_blk[12] = 1'b0;
    assign proc_2_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_2[12] = dl_detect_out ? proc_dep_vld_vec_2_reg[12] : (proc_2_data_FIFO_blk[12] | proc_2_data_PIPO_blk[12] | proc_2_start_FIFO_blk[12] | proc_2_TLF_FIFO_blk[12] | proc_2_input_sync_blk[12] | proc_2_output_sync_blk[12]);
    assign proc_2_data_FIFO_blk[13] = 1'b0;
    assign proc_2_data_PIPO_blk[13] = 1'b0;
    assign proc_2_start_FIFO_blk[13] = 1'b0;
    assign proc_2_TLF_FIFO_blk[13] = 1'b0;
    assign proc_2_input_sync_blk[13] = 1'b0 | (grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready);
    assign proc_2_output_sync_blk[13] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_2[13] = dl_detect_out ? proc_dep_vld_vec_2_reg[13] : (proc_2_data_FIFO_blk[13] | proc_2_data_PIPO_blk[13] | proc_2_start_FIFO_blk[13] | proc_2_TLF_FIFO_blk[13] | proc_2_input_sync_blk[13] | proc_2_output_sync_blk[13]);
    assign proc_2_data_FIFO_blk[14] = 1'b0;
    assign proc_2_data_PIPO_blk[14] = 1'b0;
    assign proc_2_start_FIFO_blk[14] = 1'b0;
    assign proc_2_TLF_FIFO_blk[14] = 1'b0;
    assign proc_2_input_sync_blk[14] = 1'b0;
    assign proc_2_output_sync_blk[14] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_2[14] = dl_detect_out ? proc_dep_vld_vec_2_reg[14] : (proc_2_data_FIFO_blk[14] | proc_2_data_PIPO_blk[14] | proc_2_start_FIFO_blk[14] | proc_2_TLF_FIFO_blk[14] | proc_2_input_sync_blk[14] | proc_2_output_sync_blk[14]);
    assign proc_2_data_FIFO_blk[15] = 1'b0;
    assign proc_2_data_PIPO_blk[15] = 1'b0;
    assign proc_2_start_FIFO_blk[15] = 1'b0;
    assign proc_2_TLF_FIFO_blk[15] = 1'b0;
    assign proc_2_input_sync_blk[15] = 1'b0;
    assign proc_2_output_sync_blk[15] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_2[15] = dl_detect_out ? proc_dep_vld_vec_2_reg[15] : (proc_2_data_FIFO_blk[15] | proc_2_data_PIPO_blk[15] | proc_2_start_FIFO_blk[15] | proc_2_TLF_FIFO_blk[15] | proc_2_input_sync_blk[15] | proc_2_output_sync_blk[15]);
    assign proc_2_data_FIFO_blk[16] = 1'b0;
    assign proc_2_data_PIPO_blk[16] = 1'b0;
    assign proc_2_start_FIFO_blk[16] = 1'b0;
    assign proc_2_TLF_FIFO_blk[16] = 1'b0;
    assign proc_2_input_sync_blk[16] = 1'b0;
    assign proc_2_output_sync_blk[16] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_2[16] = dl_detect_out ? proc_dep_vld_vec_2_reg[16] : (proc_2_data_FIFO_blk[16] | proc_2_data_PIPO_blk[16] | proc_2_start_FIFO_blk[16] | proc_2_TLF_FIFO_blk[16] | proc_2_input_sync_blk[16] | proc_2_output_sync_blk[16]);
    assign proc_2_data_FIFO_blk[17] = 1'b0;
    assign proc_2_data_PIPO_blk[17] = 1'b0;
    assign proc_2_start_FIFO_blk[17] = 1'b0;
    assign proc_2_TLF_FIFO_blk[17] = 1'b0;
    assign proc_2_input_sync_blk[17] = 1'b0;
    assign proc_2_output_sync_blk[17] = 1'b0 | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_2[17] = dl_detect_out ? proc_dep_vld_vec_2_reg[17] : (proc_2_data_FIFO_blk[17] | proc_2_data_PIPO_blk[17] | proc_2_start_FIFO_blk[17] | proc_2_TLF_FIFO_blk[17] | proc_2_input_sync_blk[17] | proc_2_output_sync_blk[17]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_2_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_2_reg <= proc_dep_vld_vec_2;
        end
    end
    assign in_chan_dep_vld_vec_2[0] = dep_chan_vld_0_2;
    assign in_chan_dep_data_vec_2[26 : 0] = dep_chan_data_0_2;
    assign token_in_vec_2[0] = token_0_2;
    assign in_chan_dep_vld_vec_2[1] = dep_chan_vld_1_2;
    assign in_chan_dep_data_vec_2[53 : 27] = dep_chan_data_1_2;
    assign token_in_vec_2[1] = token_1_2;
    assign in_chan_dep_vld_vec_2[2] = dep_chan_vld_3_2;
    assign in_chan_dep_data_vec_2[80 : 54] = dep_chan_data_3_2;
    assign token_in_vec_2[2] = token_3_2;
    assign in_chan_dep_vld_vec_2[3] = dep_chan_vld_6_2;
    assign in_chan_dep_data_vec_2[107 : 81] = dep_chan_data_6_2;
    assign token_in_vec_2[3] = token_6_2;
    assign in_chan_dep_vld_vec_2[4] = dep_chan_vld_9_2;
    assign in_chan_dep_data_vec_2[134 : 108] = dep_chan_data_9_2;
    assign token_in_vec_2[4] = token_9_2;
    assign in_chan_dep_vld_vec_2[5] = dep_chan_vld_12_2;
    assign in_chan_dep_data_vec_2[161 : 135] = dep_chan_data_12_2;
    assign token_in_vec_2[5] = token_12_2;
    assign in_chan_dep_vld_vec_2[6] = dep_chan_vld_15_2;
    assign in_chan_dep_data_vec_2[188 : 162] = dep_chan_data_15_2;
    assign token_in_vec_2[6] = token_15_2;
    assign in_chan_dep_vld_vec_2[7] = dep_chan_vld_16_2;
    assign in_chan_dep_data_vec_2[215 : 189] = dep_chan_data_16_2;
    assign token_in_vec_2[7] = token_16_2;
    assign in_chan_dep_vld_vec_2[8] = dep_chan_vld_17_2;
    assign in_chan_dep_data_vec_2[242 : 216] = dep_chan_data_17_2;
    assign token_in_vec_2[8] = token_17_2;
    assign in_chan_dep_vld_vec_2[9] = dep_chan_vld_18_2;
    assign in_chan_dep_data_vec_2[269 : 243] = dep_chan_data_18_2;
    assign token_in_vec_2[9] = token_18_2;
    assign in_chan_dep_vld_vec_2[10] = dep_chan_vld_19_2;
    assign in_chan_dep_data_vec_2[296 : 270] = dep_chan_data_19_2;
    assign token_in_vec_2[10] = token_19_2;
    assign in_chan_dep_vld_vec_2[11] = dep_chan_vld_20_2;
    assign in_chan_dep_data_vec_2[323 : 297] = dep_chan_data_20_2;
    assign token_in_vec_2[11] = token_20_2;
    assign in_chan_dep_vld_vec_2[12] = dep_chan_vld_21_2;
    assign in_chan_dep_data_vec_2[350 : 324] = dep_chan_data_21_2;
    assign token_in_vec_2[12] = token_21_2;
    assign in_chan_dep_vld_vec_2[13] = dep_chan_vld_22_2;
    assign in_chan_dep_data_vec_2[377 : 351] = dep_chan_data_22_2;
    assign token_in_vec_2[13] = token_22_2;
    assign in_chan_dep_vld_vec_2[14] = dep_chan_vld_23_2;
    assign in_chan_dep_data_vec_2[404 : 378] = dep_chan_data_23_2;
    assign token_in_vec_2[14] = token_23_2;
    assign in_chan_dep_vld_vec_2[15] = dep_chan_vld_24_2;
    assign in_chan_dep_data_vec_2[431 : 405] = dep_chan_data_24_2;
    assign token_in_vec_2[15] = token_24_2;
    assign in_chan_dep_vld_vec_2[16] = dep_chan_vld_25_2;
    assign in_chan_dep_data_vec_2[458 : 432] = dep_chan_data_25_2;
    assign token_in_vec_2[16] = token_25_2;
    assign in_chan_dep_vld_vec_2[17] = dep_chan_vld_26_2;
    assign in_chan_dep_data_vec_2[485 : 459] = dep_chan_data_26_2;
    assign token_in_vec_2[17] = token_26_2;
    assign dep_chan_vld_2_0 = out_chan_dep_vld_vec_2[0];
    assign dep_chan_data_2_0 = out_chan_dep_data_2;
    assign token_2_0 = token_out_vec_2[0];
    assign dep_chan_vld_2_15 = out_chan_dep_vld_vec_2[1];
    assign dep_chan_data_2_15 = out_chan_dep_data_2;
    assign token_2_15 = token_out_vec_2[1];
    assign dep_chan_vld_2_16 = out_chan_dep_vld_vec_2[2];
    assign dep_chan_data_2_16 = out_chan_dep_data_2;
    assign token_2_16 = token_out_vec_2[2];
    assign dep_chan_vld_2_17 = out_chan_dep_vld_vec_2[3];
    assign dep_chan_data_2_17 = out_chan_dep_data_2;
    assign token_2_17 = token_out_vec_2[3];
    assign dep_chan_vld_2_18 = out_chan_dep_vld_vec_2[4];
    assign dep_chan_data_2_18 = out_chan_dep_data_2;
    assign token_2_18 = token_out_vec_2[4];
    assign dep_chan_vld_2_19 = out_chan_dep_vld_vec_2[5];
    assign dep_chan_data_2_19 = out_chan_dep_data_2;
    assign token_2_19 = token_out_vec_2[5];
    assign dep_chan_vld_2_20 = out_chan_dep_vld_vec_2[6];
    assign dep_chan_data_2_20 = out_chan_dep_data_2;
    assign token_2_20 = token_out_vec_2[6];
    assign dep_chan_vld_2_21 = out_chan_dep_vld_vec_2[7];
    assign dep_chan_data_2_21 = out_chan_dep_data_2;
    assign token_2_21 = token_out_vec_2[7];
    assign dep_chan_vld_2_22 = out_chan_dep_vld_vec_2[8];
    assign dep_chan_data_2_22 = out_chan_dep_data_2;
    assign token_2_22 = token_out_vec_2[8];
    assign dep_chan_vld_2_23 = out_chan_dep_vld_vec_2[9];
    assign dep_chan_data_2_23 = out_chan_dep_data_2;
    assign token_2_23 = token_out_vec_2[9];
    assign dep_chan_vld_2_24 = out_chan_dep_vld_vec_2[10];
    assign dep_chan_data_2_24 = out_chan_dep_data_2;
    assign token_2_24 = token_out_vec_2[10];
    assign dep_chan_vld_2_25 = out_chan_dep_vld_vec_2[11];
    assign dep_chan_data_2_25 = out_chan_dep_data_2;
    assign token_2_25 = token_out_vec_2[11];
    assign dep_chan_vld_2_26 = out_chan_dep_vld_vec_2[12];
    assign dep_chan_data_2_26 = out_chan_dep_data_2;
    assign token_2_26 = token_out_vec_2[12];
    assign dep_chan_vld_2_1 = out_chan_dep_vld_vec_2[13];
    assign dep_chan_data_2_1 = out_chan_dep_data_2;
    assign token_2_1 = token_out_vec_2[13];
    assign dep_chan_vld_2_3 = out_chan_dep_vld_vec_2[14];
    assign dep_chan_data_2_3 = out_chan_dep_data_2;
    assign token_2_3 = token_out_vec_2[14];
    assign dep_chan_vld_2_6 = out_chan_dep_vld_vec_2[15];
    assign dep_chan_data_2_6 = out_chan_dep_data_2;
    assign token_2_6 = token_out_vec_2[15];
    assign dep_chan_vld_2_9 = out_chan_dep_vld_vec_2[16];
    assign dep_chan_data_2_9 = out_chan_dep_data_2;
    assign token_2_9 = token_out_vec_2[16];
    assign dep_chan_vld_2_12 = out_chan_dep_vld_vec_2[17];
    assign dep_chan_data_2_12 = out_chan_dep_data_2;
    assign token_2_12 = token_out_vec_2[17];

    // Process: grp_fft_manager_fu_258.fft_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 3, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_3 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_3),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_3),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_3),
        .token_in_vec(token_in_vec_3),
        .dl_detect_in(dl_detect_out),
        .origin(origin[3]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_3),
        .out_chan_dep_data(out_chan_dep_data_3),
        .token_out_vec(token_out_vec_3),
        .dl_detect_out(dl_in_vec[3]));

    assign proc_3_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n) | (~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_238_12_fu_512.out_up0_blk_n);
    assign proc_3_data_PIPO_blk[0] = 1'b0;
    assign proc_3_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_U0_U.if_write);
    assign proc_3_TLF_FIFO_blk[0] = 1'b0;
    assign proc_3_input_sync_blk[0] = 1'b0;
    assign proc_3_output_sync_blk[0] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_3[0] = dl_detect_out ? proc_dep_vld_vec_3_reg[0] : (proc_3_data_FIFO_blk[0] | proc_3_data_PIPO_blk[0] | proc_3_start_FIFO_blk[0] | proc_3_TLF_FIFO_blk[0] | proc_3_input_sync_blk[0] | proc_3_output_sync_blk[0]);
    assign proc_3_data_FIFO_blk[1] = 1'b0;
    assign proc_3_data_PIPO_blk[1] = 1'b0;
    assign proc_3_start_FIFO_blk[1] = 1'b0;
    assign proc_3_TLF_FIFO_blk[1] = 1'b0;
    assign proc_3_input_sync_blk[1] = 1'b0;
    assign proc_3_output_sync_blk[1] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_3[1] = dl_detect_out ? proc_dep_vld_vec_3_reg[1] : (proc_3_data_FIFO_blk[1] | proc_3_data_PIPO_blk[1] | proc_3_start_FIFO_blk[1] | proc_3_TLF_FIFO_blk[1] | proc_3_input_sync_blk[1] | proc_3_output_sync_blk[1]);
    assign proc_3_data_FIFO_blk[2] = 1'b0;
    assign proc_3_data_PIPO_blk[2] = 1'b0;
    assign proc_3_start_FIFO_blk[2] = 1'b0;
    assign proc_3_TLF_FIFO_blk[2] = 1'b0;
    assign proc_3_input_sync_blk[2] = 1'b0;
    assign proc_3_output_sync_blk[2] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_3[2] = dl_detect_out ? proc_dep_vld_vec_3_reg[2] : (proc_3_data_FIFO_blk[2] | proc_3_data_PIPO_blk[2] | proc_3_start_FIFO_blk[2] | proc_3_TLF_FIFO_blk[2] | proc_3_input_sync_blk[2] | proc_3_output_sync_blk[2]);
    assign proc_3_data_FIFO_blk[3] = 1'b0;
    assign proc_3_data_PIPO_blk[3] = 1'b0;
    assign proc_3_start_FIFO_blk[3] = 1'b0;
    assign proc_3_TLF_FIFO_blk[3] = 1'b0;
    assign proc_3_input_sync_blk[3] = 1'b0;
    assign proc_3_output_sync_blk[3] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_3[3] = dl_detect_out ? proc_dep_vld_vec_3_reg[3] : (proc_3_data_FIFO_blk[3] | proc_3_data_PIPO_blk[3] | proc_3_start_FIFO_blk[3] | proc_3_TLF_FIFO_blk[3] | proc_3_input_sync_blk[3] | proc_3_output_sync_blk[3]);
    assign proc_3_data_FIFO_blk[4] = 1'b0;
    assign proc_3_data_PIPO_blk[4] = 1'b0;
    assign proc_3_start_FIFO_blk[4] = 1'b0;
    assign proc_3_TLF_FIFO_blk[4] = 1'b0;
    assign proc_3_input_sync_blk[4] = 1'b0;
    assign proc_3_output_sync_blk[4] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_3[4] = dl_detect_out ? proc_dep_vld_vec_3_reg[4] : (proc_3_data_FIFO_blk[4] | proc_3_data_PIPO_blk[4] | proc_3_start_FIFO_blk[4] | proc_3_TLF_FIFO_blk[4] | proc_3_input_sync_blk[4] | proc_3_output_sync_blk[4]);
    assign proc_3_data_FIFO_blk[5] = 1'b0;
    assign proc_3_data_PIPO_blk[5] = 1'b0;
    assign proc_3_start_FIFO_blk[5] = 1'b0;
    assign proc_3_TLF_FIFO_blk[5] = 1'b0;
    assign proc_3_input_sync_blk[5] = 1'b0;
    assign proc_3_output_sync_blk[5] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_3[5] = dl_detect_out ? proc_dep_vld_vec_3_reg[5] : (proc_3_data_FIFO_blk[5] | proc_3_data_PIPO_blk[5] | proc_3_start_FIFO_blk[5] | proc_3_TLF_FIFO_blk[5] | proc_3_input_sync_blk[5] | proc_3_output_sync_blk[5]);
    assign proc_3_data_FIFO_blk[6] = 1'b0;
    assign proc_3_data_PIPO_blk[6] = 1'b0;
    assign proc_3_start_FIFO_blk[6] = 1'b0;
    assign proc_3_TLF_FIFO_blk[6] = 1'b0;
    assign proc_3_input_sync_blk[6] = 1'b0;
    assign proc_3_output_sync_blk[6] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_3[6] = dl_detect_out ? proc_dep_vld_vec_3_reg[6] : (proc_3_data_FIFO_blk[6] | proc_3_data_PIPO_blk[6] | proc_3_start_FIFO_blk[6] | proc_3_TLF_FIFO_blk[6] | proc_3_input_sync_blk[6] | proc_3_output_sync_blk[6]);
    assign proc_3_data_FIFO_blk[7] = 1'b0;
    assign proc_3_data_PIPO_blk[7] = 1'b0;
    assign proc_3_start_FIFO_blk[7] = 1'b0;
    assign proc_3_TLF_FIFO_blk[7] = 1'b0;
    assign proc_3_input_sync_blk[7] = 1'b0;
    assign proc_3_output_sync_blk[7] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_3[7] = dl_detect_out ? proc_dep_vld_vec_3_reg[7] : (proc_3_data_FIFO_blk[7] | proc_3_data_PIPO_blk[7] | proc_3_start_FIFO_blk[7] | proc_3_TLF_FIFO_blk[7] | proc_3_input_sync_blk[7] | proc_3_output_sync_blk[7]);
    assign proc_3_data_FIFO_blk[8] = 1'b0;
    assign proc_3_data_PIPO_blk[8] = 1'b0;
    assign proc_3_start_FIFO_blk[8] = 1'b0;
    assign proc_3_TLF_FIFO_blk[8] = 1'b0;
    assign proc_3_input_sync_blk[8] = 1'b0;
    assign proc_3_output_sync_blk[8] = 1'b0 | (ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_3[8] = dl_detect_out ? proc_dep_vld_vec_3_reg[8] : (proc_3_data_FIFO_blk[8] | proc_3_data_PIPO_blk[8] | proc_3_start_FIFO_blk[8] | proc_3_TLF_FIFO_blk[8] | proc_3_input_sync_blk[8] | proc_3_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_3_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_3_reg <= proc_dep_vld_vec_3;
        end
    end
    assign in_chan_dep_vld_vec_3[0] = dep_chan_vld_1_3;
    assign in_chan_dep_data_vec_3[26 : 0] = dep_chan_data_1_3;
    assign token_in_vec_3[0] = token_1_3;
    assign in_chan_dep_vld_vec_3[1] = dep_chan_vld_2_3;
    assign in_chan_dep_data_vec_3[53 : 27] = dep_chan_data_2_3;
    assign token_in_vec_3[1] = token_2_3;
    assign in_chan_dep_vld_vec_3[2] = dep_chan_vld_6_3;
    assign in_chan_dep_data_vec_3[80 : 54] = dep_chan_data_6_3;
    assign token_in_vec_3[2] = token_6_3;
    assign in_chan_dep_vld_vec_3[3] = dep_chan_vld_9_3;
    assign in_chan_dep_data_vec_3[107 : 81] = dep_chan_data_9_3;
    assign token_in_vec_3[3] = token_9_3;
    assign in_chan_dep_vld_vec_3[4] = dep_chan_vld_12_3;
    assign in_chan_dep_data_vec_3[134 : 108] = dep_chan_data_12_3;
    assign token_in_vec_3[4] = token_12_3;
    assign in_chan_dep_vld_vec_3[5] = dep_chan_vld_15_3;
    assign in_chan_dep_data_vec_3[161 : 135] = dep_chan_data_15_3;
    assign token_in_vec_3[5] = token_15_3;
    assign in_chan_dep_vld_vec_3[6] = dep_chan_vld_18_3;
    assign in_chan_dep_data_vec_3[188 : 162] = dep_chan_data_18_3;
    assign token_in_vec_3[6] = token_18_3;
    assign in_chan_dep_vld_vec_3[7] = dep_chan_vld_21_3;
    assign in_chan_dep_data_vec_3[215 : 189] = dep_chan_data_21_3;
    assign token_in_vec_3[7] = token_21_3;
    assign in_chan_dep_vld_vec_3[8] = dep_chan_vld_24_3;
    assign in_chan_dep_data_vec_3[242 : 216] = dep_chan_data_24_3;
    assign token_in_vec_3[8] = token_24_3;
    assign dep_chan_vld_3_1 = out_chan_dep_vld_vec_3[0];
    assign dep_chan_data_3_1 = out_chan_dep_data_3;
    assign token_3_1 = token_out_vec_3[0];
    assign dep_chan_vld_3_2 = out_chan_dep_vld_vec_3[1];
    assign dep_chan_data_3_2 = out_chan_dep_data_3;
    assign token_3_2 = token_out_vec_3[1];
    assign dep_chan_vld_3_6 = out_chan_dep_vld_vec_3[2];
    assign dep_chan_data_3_6 = out_chan_dep_data_3;
    assign token_3_6 = token_out_vec_3[2];
    assign dep_chan_vld_3_9 = out_chan_dep_vld_vec_3[3];
    assign dep_chan_data_3_9 = out_chan_dep_data_3;
    assign token_3_9 = token_out_vec_3[3];
    assign dep_chan_vld_3_12 = out_chan_dep_vld_vec_3[4];
    assign dep_chan_data_3_12 = out_chan_dep_data_3;
    assign token_3_12 = token_out_vec_3[4];
    assign dep_chan_vld_3_15 = out_chan_dep_vld_vec_3[5];
    assign dep_chan_data_3_15 = out_chan_dep_data_3;
    assign token_3_15 = token_out_vec_3[5];
    assign dep_chan_vld_3_18 = out_chan_dep_vld_vec_3[6];
    assign dep_chan_data_3_18 = out_chan_dep_data_3;
    assign token_3_18 = token_out_vec_3[6];
    assign dep_chan_vld_3_21 = out_chan_dep_vld_vec_3[7];
    assign dep_chan_data_3_21 = out_chan_dep_data_3;
    assign token_3_21 = token_out_vec_3[7];
    assign dep_chan_vld_3_24 = out_chan_dep_vld_vec_3[8];
    assign dep_chan_data_3_24 = out_chan_dep_data_3;
    assign token_3_24 = token_out_vec_3[8];

    // Process: grp_fft_manager_fu_258.fft_U0.fft_tx_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 4, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_4 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_4),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_4),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_4),
        .token_in_vec(token_in_vec_4),
        .dl_detect_in(dl_detect_out),
        .origin(origin[4]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_4),
        .out_chan_dep_data(out_chan_dep_data_4),
        .token_out_vec(token_out_vec_4),
        .dl_detect_out(dl_in_vec[4]));

    assign proc_4_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n);
    assign proc_4_data_PIPO_blk[0] = 1'b0;
    assign proc_4_start_FIFO_blk[0] = 1'b0;
    assign proc_4_TLF_FIFO_blk[0] = 1'b0;
    assign proc_4_input_sync_blk[0] = 1'b0;
    assign proc_4_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_4[0] = dl_detect_out ? proc_dep_vld_vec_4_reg[0] : (proc_4_data_FIFO_blk[0] | proc_4_data_PIPO_blk[0] | proc_4_start_FIFO_blk[0] | proc_4_TLF_FIFO_blk[0] | proc_4_input_sync_blk[0] | proc_4_output_sync_blk[0]);
    assign proc_4_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_4_data_PIPO_blk[1] = 1'b0;
    assign proc_4_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_full_n & grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_start & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_read);
    assign proc_4_TLF_FIFO_blk[1] = 1'b0;
    assign proc_4_input_sync_blk[1] = 1'b0;
    assign proc_4_output_sync_blk[1] = 1'b0 | (ap_done_reg_10 & grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done);
    assign proc_dep_vld_vec_4[1] = dl_detect_out ? proc_dep_vld_vec_4_reg[1] : (proc_4_data_FIFO_blk[1] | proc_4_data_PIPO_blk[1] | proc_4_start_FIFO_blk[1] | proc_4_TLF_FIFO_blk[1] | proc_4_input_sync_blk[1] | proc_4_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_4_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_4_reg <= proc_dep_vld_vec_4;
        end
    end
    assign in_chan_dep_vld_vec_4[0] = dep_chan_vld_1_4;
    assign in_chan_dep_data_vec_4[26 : 0] = dep_chan_data_1_4;
    assign token_in_vec_4[0] = token_1_4;
    assign in_chan_dep_vld_vec_4[1] = dep_chan_vld_5_4;
    assign in_chan_dep_data_vec_4[53 : 27] = dep_chan_data_5_4;
    assign token_in_vec_4[1] = token_5_4;
    assign dep_chan_vld_4_1 = out_chan_dep_vld_vec_4[0];
    assign dep_chan_data_4_1 = out_chan_dep_data_4;
    assign token_4_1 = token_out_vec_4[0];
    assign dep_chan_vld_4_5 = out_chan_dep_vld_vec_4[1];
    assign dep_chan_data_4_5 = out_chan_dep_data_4;
    assign token_4_5 = token_out_vec_4[1];

    // Process: grp_fft_manager_fu_258.fft_U0.fft_rx_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 5, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_5 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_5),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_5),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_5),
        .token_in_vec(token_in_vec_5),
        .dl_detect_in(dl_detect_out),
        .origin(origin[5]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_5),
        .out_chan_dep_data(out_chan_dep_data_5),
        .token_out_vec(token_out_vec_5),
        .dl_detect_out(dl_in_vec[5]));

    assign proc_5_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n);
    assign proc_5_data_PIPO_blk[0] = 1'b0;
    assign proc_5_start_FIFO_blk[0] = 1'b0;
    assign proc_5_TLF_FIFO_blk[0] = 1'b0;
    assign proc_5_input_sync_blk[0] = 1'b0;
    assign proc_5_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_5[0] = dl_detect_out ? proc_dep_vld_vec_5_reg[0] : (proc_5_data_FIFO_blk[0] | proc_5_data_PIPO_blk[0] | proc_5_start_FIFO_blk[0] | proc_5_TLF_FIFO_blk[0] | proc_5_input_sync_blk[0] | proc_5_output_sync_blk[0]);
    assign proc_5_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.frame_cmd_blk_n);
    assign proc_5_data_PIPO_blk[1] = 1'b0;
    assign proc_5_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_idle & ~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_write);
    assign proc_5_TLF_FIFO_blk[1] = 1'b0;
    assign proc_5_input_sync_blk[1] = 1'b0;
    assign proc_5_output_sync_blk[1] = 1'b0 | (ap_done_reg_11 & grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done);
    assign proc_dep_vld_vec_5[1] = dl_detect_out ? proc_dep_vld_vec_5_reg[1] : (proc_5_data_FIFO_blk[1] | proc_5_data_PIPO_blk[1] | proc_5_start_FIFO_blk[1] | proc_5_TLF_FIFO_blk[1] | proc_5_input_sync_blk[1] | proc_5_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_5_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_5_reg <= proc_dep_vld_vec_5;
        end
    end
    assign in_chan_dep_vld_vec_5[0] = dep_chan_vld_1_5;
    assign in_chan_dep_data_vec_5[26 : 0] = dep_chan_data_1_5;
    assign token_in_vec_5[0] = token_1_5;
    assign in_chan_dep_vld_vec_5[1] = dep_chan_vld_4_5;
    assign in_chan_dep_data_vec_5[53 : 27] = dep_chan_data_4_5;
    assign token_in_vec_5[1] = token_4_5;
    assign dep_chan_vld_5_1 = out_chan_dep_vld_vec_5[0];
    assign dep_chan_data_5_1 = out_chan_dep_data_5;
    assign token_5_1 = token_out_vec_5[0];
    assign dep_chan_vld_5_4 = out_chan_dep_vld_vec_5[1];
    assign dep_chan_data_5_4 = out_chan_dep_data_5;
    assign token_5_4 = token_out_vec_5[1];

    // Process: grp_fft_manager_fu_258.fft_2_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 6, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_6 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_6),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_6),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_6),
        .token_in_vec(token_in_vec_6),
        .dl_detect_in(dl_detect_out),
        .origin(origin[6]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_6),
        .out_chan_dep_data(out_chan_dep_data_6),
        .token_out_vec(token_out_vec_6),
        .dl_detect_out(dl_in_vec[6]));

    assign proc_6_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n) | (~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_238_12_fu_512.out_up1_blk_n);
    assign proc_6_data_PIPO_blk[0] = 1'b0;
    assign proc_6_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_2_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_write);
    assign proc_6_TLF_FIFO_blk[0] = 1'b0;
    assign proc_6_input_sync_blk[0] = 1'b0;
    assign proc_6_output_sync_blk[0] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_6[0] = dl_detect_out ? proc_dep_vld_vec_6_reg[0] : (proc_6_data_FIFO_blk[0] | proc_6_data_PIPO_blk[0] | proc_6_start_FIFO_blk[0] | proc_6_TLF_FIFO_blk[0] | proc_6_input_sync_blk[0] | proc_6_output_sync_blk[0]);
    assign proc_6_data_FIFO_blk[1] = 1'b0;
    assign proc_6_data_PIPO_blk[1] = 1'b0;
    assign proc_6_start_FIFO_blk[1] = 1'b0;
    assign proc_6_TLF_FIFO_blk[1] = 1'b0;
    assign proc_6_input_sync_blk[1] = 1'b0;
    assign proc_6_output_sync_blk[1] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_6[1] = dl_detect_out ? proc_dep_vld_vec_6_reg[1] : (proc_6_data_FIFO_blk[1] | proc_6_data_PIPO_blk[1] | proc_6_start_FIFO_blk[1] | proc_6_TLF_FIFO_blk[1] | proc_6_input_sync_blk[1] | proc_6_output_sync_blk[1]);
    assign proc_6_data_FIFO_blk[2] = 1'b0;
    assign proc_6_data_PIPO_blk[2] = 1'b0;
    assign proc_6_start_FIFO_blk[2] = 1'b0;
    assign proc_6_TLF_FIFO_blk[2] = 1'b0;
    assign proc_6_input_sync_blk[2] = 1'b0;
    assign proc_6_output_sync_blk[2] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_6[2] = dl_detect_out ? proc_dep_vld_vec_6_reg[2] : (proc_6_data_FIFO_blk[2] | proc_6_data_PIPO_blk[2] | proc_6_start_FIFO_blk[2] | proc_6_TLF_FIFO_blk[2] | proc_6_input_sync_blk[2] | proc_6_output_sync_blk[2]);
    assign proc_6_data_FIFO_blk[3] = 1'b0;
    assign proc_6_data_PIPO_blk[3] = 1'b0;
    assign proc_6_start_FIFO_blk[3] = 1'b0;
    assign proc_6_TLF_FIFO_blk[3] = 1'b0;
    assign proc_6_input_sync_blk[3] = 1'b0;
    assign proc_6_output_sync_blk[3] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_6[3] = dl_detect_out ? proc_dep_vld_vec_6_reg[3] : (proc_6_data_FIFO_blk[3] | proc_6_data_PIPO_blk[3] | proc_6_start_FIFO_blk[3] | proc_6_TLF_FIFO_blk[3] | proc_6_input_sync_blk[3] | proc_6_output_sync_blk[3]);
    assign proc_6_data_FIFO_blk[4] = 1'b0;
    assign proc_6_data_PIPO_blk[4] = 1'b0;
    assign proc_6_start_FIFO_blk[4] = 1'b0;
    assign proc_6_TLF_FIFO_blk[4] = 1'b0;
    assign proc_6_input_sync_blk[4] = 1'b0;
    assign proc_6_output_sync_blk[4] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_6[4] = dl_detect_out ? proc_dep_vld_vec_6_reg[4] : (proc_6_data_FIFO_blk[4] | proc_6_data_PIPO_blk[4] | proc_6_start_FIFO_blk[4] | proc_6_TLF_FIFO_blk[4] | proc_6_input_sync_blk[4] | proc_6_output_sync_blk[4]);
    assign proc_6_data_FIFO_blk[5] = 1'b0;
    assign proc_6_data_PIPO_blk[5] = 1'b0;
    assign proc_6_start_FIFO_blk[5] = 1'b0;
    assign proc_6_TLF_FIFO_blk[5] = 1'b0;
    assign proc_6_input_sync_blk[5] = 1'b0;
    assign proc_6_output_sync_blk[5] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_6[5] = dl_detect_out ? proc_dep_vld_vec_6_reg[5] : (proc_6_data_FIFO_blk[5] | proc_6_data_PIPO_blk[5] | proc_6_start_FIFO_blk[5] | proc_6_TLF_FIFO_blk[5] | proc_6_input_sync_blk[5] | proc_6_output_sync_blk[5]);
    assign proc_6_data_FIFO_blk[6] = 1'b0;
    assign proc_6_data_PIPO_blk[6] = 1'b0;
    assign proc_6_start_FIFO_blk[6] = 1'b0;
    assign proc_6_TLF_FIFO_blk[6] = 1'b0;
    assign proc_6_input_sync_blk[6] = 1'b0;
    assign proc_6_output_sync_blk[6] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_6[6] = dl_detect_out ? proc_dep_vld_vec_6_reg[6] : (proc_6_data_FIFO_blk[6] | proc_6_data_PIPO_blk[6] | proc_6_start_FIFO_blk[6] | proc_6_TLF_FIFO_blk[6] | proc_6_input_sync_blk[6] | proc_6_output_sync_blk[6]);
    assign proc_6_data_FIFO_blk[7] = 1'b0;
    assign proc_6_data_PIPO_blk[7] = 1'b0;
    assign proc_6_start_FIFO_blk[7] = 1'b0;
    assign proc_6_TLF_FIFO_blk[7] = 1'b0;
    assign proc_6_input_sync_blk[7] = 1'b0;
    assign proc_6_output_sync_blk[7] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_6[7] = dl_detect_out ? proc_dep_vld_vec_6_reg[7] : (proc_6_data_FIFO_blk[7] | proc_6_data_PIPO_blk[7] | proc_6_start_FIFO_blk[7] | proc_6_TLF_FIFO_blk[7] | proc_6_input_sync_blk[7] | proc_6_output_sync_blk[7]);
    assign proc_6_data_FIFO_blk[8] = 1'b0;
    assign proc_6_data_PIPO_blk[8] = 1'b0;
    assign proc_6_start_FIFO_blk[8] = 1'b0;
    assign proc_6_TLF_FIFO_blk[8] = 1'b0;
    assign proc_6_input_sync_blk[8] = 1'b0;
    assign proc_6_output_sync_blk[8] = 1'b0 | (ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_6[8] = dl_detect_out ? proc_dep_vld_vec_6_reg[8] : (proc_6_data_FIFO_blk[8] | proc_6_data_PIPO_blk[8] | proc_6_start_FIFO_blk[8] | proc_6_TLF_FIFO_blk[8] | proc_6_input_sync_blk[8] | proc_6_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_6_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_6_reg <= proc_dep_vld_vec_6;
        end
    end
    assign in_chan_dep_vld_vec_6[0] = dep_chan_vld_1_6;
    assign in_chan_dep_data_vec_6[26 : 0] = dep_chan_data_1_6;
    assign token_in_vec_6[0] = token_1_6;
    assign in_chan_dep_vld_vec_6[1] = dep_chan_vld_2_6;
    assign in_chan_dep_data_vec_6[53 : 27] = dep_chan_data_2_6;
    assign token_in_vec_6[1] = token_2_6;
    assign in_chan_dep_vld_vec_6[2] = dep_chan_vld_3_6;
    assign in_chan_dep_data_vec_6[80 : 54] = dep_chan_data_3_6;
    assign token_in_vec_6[2] = token_3_6;
    assign in_chan_dep_vld_vec_6[3] = dep_chan_vld_9_6;
    assign in_chan_dep_data_vec_6[107 : 81] = dep_chan_data_9_6;
    assign token_in_vec_6[3] = token_9_6;
    assign in_chan_dep_vld_vec_6[4] = dep_chan_vld_12_6;
    assign in_chan_dep_data_vec_6[134 : 108] = dep_chan_data_12_6;
    assign token_in_vec_6[4] = token_12_6;
    assign in_chan_dep_vld_vec_6[5] = dep_chan_vld_15_6;
    assign in_chan_dep_data_vec_6[161 : 135] = dep_chan_data_15_6;
    assign token_in_vec_6[5] = token_15_6;
    assign in_chan_dep_vld_vec_6[6] = dep_chan_vld_18_6;
    assign in_chan_dep_data_vec_6[188 : 162] = dep_chan_data_18_6;
    assign token_in_vec_6[6] = token_18_6;
    assign in_chan_dep_vld_vec_6[7] = dep_chan_vld_21_6;
    assign in_chan_dep_data_vec_6[215 : 189] = dep_chan_data_21_6;
    assign token_in_vec_6[7] = token_21_6;
    assign in_chan_dep_vld_vec_6[8] = dep_chan_vld_24_6;
    assign in_chan_dep_data_vec_6[242 : 216] = dep_chan_data_24_6;
    assign token_in_vec_6[8] = token_24_6;
    assign dep_chan_vld_6_1 = out_chan_dep_vld_vec_6[0];
    assign dep_chan_data_6_1 = out_chan_dep_data_6;
    assign token_6_1 = token_out_vec_6[0];
    assign dep_chan_vld_6_2 = out_chan_dep_vld_vec_6[1];
    assign dep_chan_data_6_2 = out_chan_dep_data_6;
    assign token_6_2 = token_out_vec_6[1];
    assign dep_chan_vld_6_3 = out_chan_dep_vld_vec_6[2];
    assign dep_chan_data_6_3 = out_chan_dep_data_6;
    assign token_6_3 = token_out_vec_6[2];
    assign dep_chan_vld_6_9 = out_chan_dep_vld_vec_6[3];
    assign dep_chan_data_6_9 = out_chan_dep_data_6;
    assign token_6_9 = token_out_vec_6[3];
    assign dep_chan_vld_6_12 = out_chan_dep_vld_vec_6[4];
    assign dep_chan_data_6_12 = out_chan_dep_data_6;
    assign token_6_12 = token_out_vec_6[4];
    assign dep_chan_vld_6_15 = out_chan_dep_vld_vec_6[5];
    assign dep_chan_data_6_15 = out_chan_dep_data_6;
    assign token_6_15 = token_out_vec_6[5];
    assign dep_chan_vld_6_18 = out_chan_dep_vld_vec_6[6];
    assign dep_chan_data_6_18 = out_chan_dep_data_6;
    assign token_6_18 = token_out_vec_6[6];
    assign dep_chan_vld_6_21 = out_chan_dep_vld_vec_6[7];
    assign dep_chan_data_6_21 = out_chan_dep_data_6;
    assign token_6_21 = token_out_vec_6[7];
    assign dep_chan_vld_6_24 = out_chan_dep_vld_vec_6[8];
    assign dep_chan_data_6_24 = out_chan_dep_data_6;
    assign token_6_24 = token_out_vec_6[8];

    // Process: grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 7, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_7 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_7),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_7),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_7),
        .token_in_vec(token_in_vec_7),
        .dl_detect_in(dl_detect_out),
        .origin(origin[7]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_7),
        .out_chan_dep_data(out_chan_dep_data_7),
        .token_out_vec(token_out_vec_7),
        .dl_detect_out(dl_in_vec[7]));

    assign proc_7_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n);
    assign proc_7_data_PIPO_blk[0] = 1'b0;
    assign proc_7_start_FIFO_blk[0] = 1'b0;
    assign proc_7_TLF_FIFO_blk[0] = 1'b0;
    assign proc_7_input_sync_blk[0] = 1'b0;
    assign proc_7_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_7[0] = dl_detect_out ? proc_dep_vld_vec_7_reg[0] : (proc_7_data_FIFO_blk[0] | proc_7_data_PIPO_blk[0] | proc_7_start_FIFO_blk[0] | proc_7_TLF_FIFO_blk[0] | proc_7_input_sync_blk[0] | proc_7_output_sync_blk[0]);
    assign proc_7_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_7_data_PIPO_blk[1] = 1'b0;
    assign proc_7_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_full_n & grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_start & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_read);
    assign proc_7_TLF_FIFO_blk[1] = 1'b0;
    assign proc_7_input_sync_blk[1] = 1'b0;
    assign proc_7_output_sync_blk[1] = 1'b0 | (ap_done_reg_12 & grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done);
    assign proc_dep_vld_vec_7[1] = dl_detect_out ? proc_dep_vld_vec_7_reg[1] : (proc_7_data_FIFO_blk[1] | proc_7_data_PIPO_blk[1] | proc_7_start_FIFO_blk[1] | proc_7_TLF_FIFO_blk[1] | proc_7_input_sync_blk[1] | proc_7_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_7_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_7_reg <= proc_dep_vld_vec_7;
        end
    end
    assign in_chan_dep_vld_vec_7[0] = dep_chan_vld_1_7;
    assign in_chan_dep_data_vec_7[26 : 0] = dep_chan_data_1_7;
    assign token_in_vec_7[0] = token_1_7;
    assign in_chan_dep_vld_vec_7[1] = dep_chan_vld_8_7;
    assign in_chan_dep_data_vec_7[53 : 27] = dep_chan_data_8_7;
    assign token_in_vec_7[1] = token_8_7;
    assign dep_chan_vld_7_1 = out_chan_dep_vld_vec_7[0];
    assign dep_chan_data_7_1 = out_chan_dep_data_7;
    assign token_7_1 = token_out_vec_7[0];
    assign dep_chan_vld_7_8 = out_chan_dep_vld_vec_7[1];
    assign dep_chan_data_7_8 = out_chan_dep_data_7;
    assign token_7_8 = token_out_vec_7[1];

    // Process: grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 8, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_8 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_8),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_8),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_8),
        .token_in_vec(token_in_vec_8),
        .dl_detect_in(dl_detect_out),
        .origin(origin[8]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_8),
        .out_chan_dep_data(out_chan_dep_data_8),
        .token_out_vec(token_out_vec_8),
        .dl_detect_out(dl_in_vec[8]));

    assign proc_8_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n);
    assign proc_8_data_PIPO_blk[0] = 1'b0;
    assign proc_8_start_FIFO_blk[0] = 1'b0;
    assign proc_8_TLF_FIFO_blk[0] = 1'b0;
    assign proc_8_input_sync_blk[0] = 1'b0;
    assign proc_8_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_8[0] = dl_detect_out ? proc_dep_vld_vec_8_reg[0] : (proc_8_data_FIFO_blk[0] | proc_8_data_PIPO_blk[0] | proc_8_start_FIFO_blk[0] | proc_8_TLF_FIFO_blk[0] | proc_8_input_sync_blk[0] | proc_8_output_sync_blk[0]);
    assign proc_8_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.frame_cmd_blk_n);
    assign proc_8_data_PIPO_blk[1] = 1'b0;
    assign proc_8_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_idle & ~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_write);
    assign proc_8_TLF_FIFO_blk[1] = 1'b0;
    assign proc_8_input_sync_blk[1] = 1'b0;
    assign proc_8_output_sync_blk[1] = 1'b0 | (ap_done_reg_13 & grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done);
    assign proc_dep_vld_vec_8[1] = dl_detect_out ? proc_dep_vld_vec_8_reg[1] : (proc_8_data_FIFO_blk[1] | proc_8_data_PIPO_blk[1] | proc_8_start_FIFO_blk[1] | proc_8_TLF_FIFO_blk[1] | proc_8_input_sync_blk[1] | proc_8_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_8_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_8_reg <= proc_dep_vld_vec_8;
        end
    end
    assign in_chan_dep_vld_vec_8[0] = dep_chan_vld_1_8;
    assign in_chan_dep_data_vec_8[26 : 0] = dep_chan_data_1_8;
    assign token_in_vec_8[0] = token_1_8;
    assign in_chan_dep_vld_vec_8[1] = dep_chan_vld_7_8;
    assign in_chan_dep_data_vec_8[53 : 27] = dep_chan_data_7_8;
    assign token_in_vec_8[1] = token_7_8;
    assign dep_chan_vld_8_1 = out_chan_dep_vld_vec_8[0];
    assign dep_chan_data_8_1 = out_chan_dep_data_8;
    assign token_8_1 = token_out_vec_8[0];
    assign dep_chan_vld_8_7 = out_chan_dep_vld_vec_8[1];
    assign dep_chan_data_8_7 = out_chan_dep_data_8;
    assign token_8_7 = token_out_vec_8[1];

    // Process: grp_fft_manager_fu_258.fft_3_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 9, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_9 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_9),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_9),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_9),
        .token_in_vec(token_in_vec_9),
        .dl_detect_in(dl_detect_out),
        .origin(origin[9]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_9),
        .out_chan_dep_data(out_chan_dep_data_9),
        .token_out_vec(token_out_vec_9),
        .dl_detect_out(dl_in_vec[9]));

    assign proc_9_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n) | (~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_238_12_fu_512.out_up2_blk_n);
    assign proc_9_data_PIPO_blk[0] = 1'b0;
    assign proc_9_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_3_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_write);
    assign proc_9_TLF_FIFO_blk[0] = 1'b0;
    assign proc_9_input_sync_blk[0] = 1'b0;
    assign proc_9_output_sync_blk[0] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_9[0] = dl_detect_out ? proc_dep_vld_vec_9_reg[0] : (proc_9_data_FIFO_blk[0] | proc_9_data_PIPO_blk[0] | proc_9_start_FIFO_blk[0] | proc_9_TLF_FIFO_blk[0] | proc_9_input_sync_blk[0] | proc_9_output_sync_blk[0]);
    assign proc_9_data_FIFO_blk[1] = 1'b0;
    assign proc_9_data_PIPO_blk[1] = 1'b0;
    assign proc_9_start_FIFO_blk[1] = 1'b0;
    assign proc_9_TLF_FIFO_blk[1] = 1'b0;
    assign proc_9_input_sync_blk[1] = 1'b0;
    assign proc_9_output_sync_blk[1] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_9[1] = dl_detect_out ? proc_dep_vld_vec_9_reg[1] : (proc_9_data_FIFO_blk[1] | proc_9_data_PIPO_blk[1] | proc_9_start_FIFO_blk[1] | proc_9_TLF_FIFO_blk[1] | proc_9_input_sync_blk[1] | proc_9_output_sync_blk[1]);
    assign proc_9_data_FIFO_blk[2] = 1'b0;
    assign proc_9_data_PIPO_blk[2] = 1'b0;
    assign proc_9_start_FIFO_blk[2] = 1'b0;
    assign proc_9_TLF_FIFO_blk[2] = 1'b0;
    assign proc_9_input_sync_blk[2] = 1'b0;
    assign proc_9_output_sync_blk[2] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_9[2] = dl_detect_out ? proc_dep_vld_vec_9_reg[2] : (proc_9_data_FIFO_blk[2] | proc_9_data_PIPO_blk[2] | proc_9_start_FIFO_blk[2] | proc_9_TLF_FIFO_blk[2] | proc_9_input_sync_blk[2] | proc_9_output_sync_blk[2]);
    assign proc_9_data_FIFO_blk[3] = 1'b0;
    assign proc_9_data_PIPO_blk[3] = 1'b0;
    assign proc_9_start_FIFO_blk[3] = 1'b0;
    assign proc_9_TLF_FIFO_blk[3] = 1'b0;
    assign proc_9_input_sync_blk[3] = 1'b0;
    assign proc_9_output_sync_blk[3] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_9[3] = dl_detect_out ? proc_dep_vld_vec_9_reg[3] : (proc_9_data_FIFO_blk[3] | proc_9_data_PIPO_blk[3] | proc_9_start_FIFO_blk[3] | proc_9_TLF_FIFO_blk[3] | proc_9_input_sync_blk[3] | proc_9_output_sync_blk[3]);
    assign proc_9_data_FIFO_blk[4] = 1'b0;
    assign proc_9_data_PIPO_blk[4] = 1'b0;
    assign proc_9_start_FIFO_blk[4] = 1'b0;
    assign proc_9_TLF_FIFO_blk[4] = 1'b0;
    assign proc_9_input_sync_blk[4] = 1'b0;
    assign proc_9_output_sync_blk[4] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_9[4] = dl_detect_out ? proc_dep_vld_vec_9_reg[4] : (proc_9_data_FIFO_blk[4] | proc_9_data_PIPO_blk[4] | proc_9_start_FIFO_blk[4] | proc_9_TLF_FIFO_blk[4] | proc_9_input_sync_blk[4] | proc_9_output_sync_blk[4]);
    assign proc_9_data_FIFO_blk[5] = 1'b0;
    assign proc_9_data_PIPO_blk[5] = 1'b0;
    assign proc_9_start_FIFO_blk[5] = 1'b0;
    assign proc_9_TLF_FIFO_blk[5] = 1'b0;
    assign proc_9_input_sync_blk[5] = 1'b0;
    assign proc_9_output_sync_blk[5] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_9[5] = dl_detect_out ? proc_dep_vld_vec_9_reg[5] : (proc_9_data_FIFO_blk[5] | proc_9_data_PIPO_blk[5] | proc_9_start_FIFO_blk[5] | proc_9_TLF_FIFO_blk[5] | proc_9_input_sync_blk[5] | proc_9_output_sync_blk[5]);
    assign proc_9_data_FIFO_blk[6] = 1'b0;
    assign proc_9_data_PIPO_blk[6] = 1'b0;
    assign proc_9_start_FIFO_blk[6] = 1'b0;
    assign proc_9_TLF_FIFO_blk[6] = 1'b0;
    assign proc_9_input_sync_blk[6] = 1'b0;
    assign proc_9_output_sync_blk[6] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_9[6] = dl_detect_out ? proc_dep_vld_vec_9_reg[6] : (proc_9_data_FIFO_blk[6] | proc_9_data_PIPO_blk[6] | proc_9_start_FIFO_blk[6] | proc_9_TLF_FIFO_blk[6] | proc_9_input_sync_blk[6] | proc_9_output_sync_blk[6]);
    assign proc_9_data_FIFO_blk[7] = 1'b0;
    assign proc_9_data_PIPO_blk[7] = 1'b0;
    assign proc_9_start_FIFO_blk[7] = 1'b0;
    assign proc_9_TLF_FIFO_blk[7] = 1'b0;
    assign proc_9_input_sync_blk[7] = 1'b0;
    assign proc_9_output_sync_blk[7] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_9[7] = dl_detect_out ? proc_dep_vld_vec_9_reg[7] : (proc_9_data_FIFO_blk[7] | proc_9_data_PIPO_blk[7] | proc_9_start_FIFO_blk[7] | proc_9_TLF_FIFO_blk[7] | proc_9_input_sync_blk[7] | proc_9_output_sync_blk[7]);
    assign proc_9_data_FIFO_blk[8] = 1'b0;
    assign proc_9_data_PIPO_blk[8] = 1'b0;
    assign proc_9_start_FIFO_blk[8] = 1'b0;
    assign proc_9_TLF_FIFO_blk[8] = 1'b0;
    assign proc_9_input_sync_blk[8] = 1'b0;
    assign proc_9_output_sync_blk[8] = 1'b0 | (ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_9[8] = dl_detect_out ? proc_dep_vld_vec_9_reg[8] : (proc_9_data_FIFO_blk[8] | proc_9_data_PIPO_blk[8] | proc_9_start_FIFO_blk[8] | proc_9_TLF_FIFO_blk[8] | proc_9_input_sync_blk[8] | proc_9_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_9_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_9_reg <= proc_dep_vld_vec_9;
        end
    end
    assign in_chan_dep_vld_vec_9[0] = dep_chan_vld_1_9;
    assign in_chan_dep_data_vec_9[26 : 0] = dep_chan_data_1_9;
    assign token_in_vec_9[0] = token_1_9;
    assign in_chan_dep_vld_vec_9[1] = dep_chan_vld_2_9;
    assign in_chan_dep_data_vec_9[53 : 27] = dep_chan_data_2_9;
    assign token_in_vec_9[1] = token_2_9;
    assign in_chan_dep_vld_vec_9[2] = dep_chan_vld_3_9;
    assign in_chan_dep_data_vec_9[80 : 54] = dep_chan_data_3_9;
    assign token_in_vec_9[2] = token_3_9;
    assign in_chan_dep_vld_vec_9[3] = dep_chan_vld_6_9;
    assign in_chan_dep_data_vec_9[107 : 81] = dep_chan_data_6_9;
    assign token_in_vec_9[3] = token_6_9;
    assign in_chan_dep_vld_vec_9[4] = dep_chan_vld_12_9;
    assign in_chan_dep_data_vec_9[134 : 108] = dep_chan_data_12_9;
    assign token_in_vec_9[4] = token_12_9;
    assign in_chan_dep_vld_vec_9[5] = dep_chan_vld_15_9;
    assign in_chan_dep_data_vec_9[161 : 135] = dep_chan_data_15_9;
    assign token_in_vec_9[5] = token_15_9;
    assign in_chan_dep_vld_vec_9[6] = dep_chan_vld_18_9;
    assign in_chan_dep_data_vec_9[188 : 162] = dep_chan_data_18_9;
    assign token_in_vec_9[6] = token_18_9;
    assign in_chan_dep_vld_vec_9[7] = dep_chan_vld_21_9;
    assign in_chan_dep_data_vec_9[215 : 189] = dep_chan_data_21_9;
    assign token_in_vec_9[7] = token_21_9;
    assign in_chan_dep_vld_vec_9[8] = dep_chan_vld_24_9;
    assign in_chan_dep_data_vec_9[242 : 216] = dep_chan_data_24_9;
    assign token_in_vec_9[8] = token_24_9;
    assign dep_chan_vld_9_1 = out_chan_dep_vld_vec_9[0];
    assign dep_chan_data_9_1 = out_chan_dep_data_9;
    assign token_9_1 = token_out_vec_9[0];
    assign dep_chan_vld_9_2 = out_chan_dep_vld_vec_9[1];
    assign dep_chan_data_9_2 = out_chan_dep_data_9;
    assign token_9_2 = token_out_vec_9[1];
    assign dep_chan_vld_9_3 = out_chan_dep_vld_vec_9[2];
    assign dep_chan_data_9_3 = out_chan_dep_data_9;
    assign token_9_3 = token_out_vec_9[2];
    assign dep_chan_vld_9_6 = out_chan_dep_vld_vec_9[3];
    assign dep_chan_data_9_6 = out_chan_dep_data_9;
    assign token_9_6 = token_out_vec_9[3];
    assign dep_chan_vld_9_12 = out_chan_dep_vld_vec_9[4];
    assign dep_chan_data_9_12 = out_chan_dep_data_9;
    assign token_9_12 = token_out_vec_9[4];
    assign dep_chan_vld_9_15 = out_chan_dep_vld_vec_9[5];
    assign dep_chan_data_9_15 = out_chan_dep_data_9;
    assign token_9_15 = token_out_vec_9[5];
    assign dep_chan_vld_9_18 = out_chan_dep_vld_vec_9[6];
    assign dep_chan_data_9_18 = out_chan_dep_data_9;
    assign token_9_18 = token_out_vec_9[6];
    assign dep_chan_vld_9_21 = out_chan_dep_vld_vec_9[7];
    assign dep_chan_data_9_21 = out_chan_dep_data_9;
    assign token_9_21 = token_out_vec_9[7];
    assign dep_chan_vld_9_24 = out_chan_dep_vld_vec_9[8];
    assign dep_chan_data_9_24 = out_chan_dep_data_9;
    assign token_9_24 = token_out_vec_9[8];

    // Process: grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 10, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_10 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_10),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_10),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_10),
        .token_in_vec(token_in_vec_10),
        .dl_detect_in(dl_detect_out),
        .origin(origin[10]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_10),
        .out_chan_dep_data(out_chan_dep_data_10),
        .token_out_vec(token_out_vec_10),
        .dl_detect_out(dl_in_vec[10]));

    assign proc_10_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n);
    assign proc_10_data_PIPO_blk[0] = 1'b0;
    assign proc_10_start_FIFO_blk[0] = 1'b0;
    assign proc_10_TLF_FIFO_blk[0] = 1'b0;
    assign proc_10_input_sync_blk[0] = 1'b0;
    assign proc_10_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_10[0] = dl_detect_out ? proc_dep_vld_vec_10_reg[0] : (proc_10_data_FIFO_blk[0] | proc_10_data_PIPO_blk[0] | proc_10_start_FIFO_blk[0] | proc_10_TLF_FIFO_blk[0] | proc_10_input_sync_blk[0] | proc_10_output_sync_blk[0]);
    assign proc_10_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_10_data_PIPO_blk[1] = 1'b0;
    assign proc_10_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_full_n & grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_start & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_read);
    assign proc_10_TLF_FIFO_blk[1] = 1'b0;
    assign proc_10_input_sync_blk[1] = 1'b0;
    assign proc_10_output_sync_blk[1] = 1'b0 | (ap_done_reg_14 & grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done);
    assign proc_dep_vld_vec_10[1] = dl_detect_out ? proc_dep_vld_vec_10_reg[1] : (proc_10_data_FIFO_blk[1] | proc_10_data_PIPO_blk[1] | proc_10_start_FIFO_blk[1] | proc_10_TLF_FIFO_blk[1] | proc_10_input_sync_blk[1] | proc_10_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_10_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_10_reg <= proc_dep_vld_vec_10;
        end
    end
    assign in_chan_dep_vld_vec_10[0] = dep_chan_vld_1_10;
    assign in_chan_dep_data_vec_10[26 : 0] = dep_chan_data_1_10;
    assign token_in_vec_10[0] = token_1_10;
    assign in_chan_dep_vld_vec_10[1] = dep_chan_vld_11_10;
    assign in_chan_dep_data_vec_10[53 : 27] = dep_chan_data_11_10;
    assign token_in_vec_10[1] = token_11_10;
    assign dep_chan_vld_10_1 = out_chan_dep_vld_vec_10[0];
    assign dep_chan_data_10_1 = out_chan_dep_data_10;
    assign token_10_1 = token_out_vec_10[0];
    assign dep_chan_vld_10_11 = out_chan_dep_vld_vec_10[1];
    assign dep_chan_data_10_11 = out_chan_dep_data_10;
    assign token_10_11 = token_out_vec_10[1];

    // Process: grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 11, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_11 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_11),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_11),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_11),
        .token_in_vec(token_in_vec_11),
        .dl_detect_in(dl_detect_out),
        .origin(origin[11]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_11),
        .out_chan_dep_data(out_chan_dep_data_11),
        .token_out_vec(token_out_vec_11),
        .dl_detect_out(dl_in_vec[11]));

    assign proc_11_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n);
    assign proc_11_data_PIPO_blk[0] = 1'b0;
    assign proc_11_start_FIFO_blk[0] = 1'b0;
    assign proc_11_TLF_FIFO_blk[0] = 1'b0;
    assign proc_11_input_sync_blk[0] = 1'b0;
    assign proc_11_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_11[0] = dl_detect_out ? proc_dep_vld_vec_11_reg[0] : (proc_11_data_FIFO_blk[0] | proc_11_data_PIPO_blk[0] | proc_11_start_FIFO_blk[0] | proc_11_TLF_FIFO_blk[0] | proc_11_input_sync_blk[0] | proc_11_output_sync_blk[0]);
    assign proc_11_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.frame_cmd_blk_n);
    assign proc_11_data_PIPO_blk[1] = 1'b0;
    assign proc_11_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_idle & ~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_write);
    assign proc_11_TLF_FIFO_blk[1] = 1'b0;
    assign proc_11_input_sync_blk[1] = 1'b0;
    assign proc_11_output_sync_blk[1] = 1'b0 | (ap_done_reg_15 & grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done);
    assign proc_dep_vld_vec_11[1] = dl_detect_out ? proc_dep_vld_vec_11_reg[1] : (proc_11_data_FIFO_blk[1] | proc_11_data_PIPO_blk[1] | proc_11_start_FIFO_blk[1] | proc_11_TLF_FIFO_blk[1] | proc_11_input_sync_blk[1] | proc_11_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_11_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_11_reg <= proc_dep_vld_vec_11;
        end
    end
    assign in_chan_dep_vld_vec_11[0] = dep_chan_vld_1_11;
    assign in_chan_dep_data_vec_11[26 : 0] = dep_chan_data_1_11;
    assign token_in_vec_11[0] = token_1_11;
    assign in_chan_dep_vld_vec_11[1] = dep_chan_vld_10_11;
    assign in_chan_dep_data_vec_11[53 : 27] = dep_chan_data_10_11;
    assign token_in_vec_11[1] = token_10_11;
    assign dep_chan_vld_11_1 = out_chan_dep_vld_vec_11[0];
    assign dep_chan_data_11_1 = out_chan_dep_data_11;
    assign token_11_1 = token_out_vec_11[0];
    assign dep_chan_vld_11_10 = out_chan_dep_vld_vec_11[1];
    assign dep_chan_data_11_10 = out_chan_dep_data_11;
    assign token_11_10 = token_out_vec_11[1];

    // Process: grp_fft_manager_fu_258.fft_4_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 12, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_12 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_12),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_12),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_12),
        .token_in_vec(token_in_vec_12),
        .dl_detect_in(dl_detect_out),
        .origin(origin[12]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_12),
        .out_chan_dep_data(out_chan_dep_data_12),
        .token_out_vec(token_out_vec_12),
        .dl_detect_out(dl_in_vec[12]));

    assign proc_12_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n) | (~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_238_12_fu_512.out_up3_blk_n);
    assign proc_12_data_PIPO_blk[0] = 1'b0;
    assign proc_12_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_4_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_write);
    assign proc_12_TLF_FIFO_blk[0] = 1'b0;
    assign proc_12_input_sync_blk[0] = 1'b0;
    assign proc_12_output_sync_blk[0] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_12[0] = dl_detect_out ? proc_dep_vld_vec_12_reg[0] : (proc_12_data_FIFO_blk[0] | proc_12_data_PIPO_blk[0] | proc_12_start_FIFO_blk[0] | proc_12_TLF_FIFO_blk[0] | proc_12_input_sync_blk[0] | proc_12_output_sync_blk[0]);
    assign proc_12_data_FIFO_blk[1] = 1'b0;
    assign proc_12_data_PIPO_blk[1] = 1'b0;
    assign proc_12_start_FIFO_blk[1] = 1'b0;
    assign proc_12_TLF_FIFO_blk[1] = 1'b0;
    assign proc_12_input_sync_blk[1] = 1'b0;
    assign proc_12_output_sync_blk[1] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_12[1] = dl_detect_out ? proc_dep_vld_vec_12_reg[1] : (proc_12_data_FIFO_blk[1] | proc_12_data_PIPO_blk[1] | proc_12_start_FIFO_blk[1] | proc_12_TLF_FIFO_blk[1] | proc_12_input_sync_blk[1] | proc_12_output_sync_blk[1]);
    assign proc_12_data_FIFO_blk[2] = 1'b0;
    assign proc_12_data_PIPO_blk[2] = 1'b0;
    assign proc_12_start_FIFO_blk[2] = 1'b0;
    assign proc_12_TLF_FIFO_blk[2] = 1'b0;
    assign proc_12_input_sync_blk[2] = 1'b0;
    assign proc_12_output_sync_blk[2] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_12[2] = dl_detect_out ? proc_dep_vld_vec_12_reg[2] : (proc_12_data_FIFO_blk[2] | proc_12_data_PIPO_blk[2] | proc_12_start_FIFO_blk[2] | proc_12_TLF_FIFO_blk[2] | proc_12_input_sync_blk[2] | proc_12_output_sync_blk[2]);
    assign proc_12_data_FIFO_blk[3] = 1'b0;
    assign proc_12_data_PIPO_blk[3] = 1'b0;
    assign proc_12_start_FIFO_blk[3] = 1'b0;
    assign proc_12_TLF_FIFO_blk[3] = 1'b0;
    assign proc_12_input_sync_blk[3] = 1'b0;
    assign proc_12_output_sync_blk[3] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_12[3] = dl_detect_out ? proc_dep_vld_vec_12_reg[3] : (proc_12_data_FIFO_blk[3] | proc_12_data_PIPO_blk[3] | proc_12_start_FIFO_blk[3] | proc_12_TLF_FIFO_blk[3] | proc_12_input_sync_blk[3] | proc_12_output_sync_blk[3]);
    assign proc_12_data_FIFO_blk[4] = 1'b0;
    assign proc_12_data_PIPO_blk[4] = 1'b0;
    assign proc_12_start_FIFO_blk[4] = 1'b0;
    assign proc_12_TLF_FIFO_blk[4] = 1'b0;
    assign proc_12_input_sync_blk[4] = 1'b0;
    assign proc_12_output_sync_blk[4] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_12[4] = dl_detect_out ? proc_dep_vld_vec_12_reg[4] : (proc_12_data_FIFO_blk[4] | proc_12_data_PIPO_blk[4] | proc_12_start_FIFO_blk[4] | proc_12_TLF_FIFO_blk[4] | proc_12_input_sync_blk[4] | proc_12_output_sync_blk[4]);
    assign proc_12_data_FIFO_blk[5] = 1'b0;
    assign proc_12_data_PIPO_blk[5] = 1'b0;
    assign proc_12_start_FIFO_blk[5] = 1'b0;
    assign proc_12_TLF_FIFO_blk[5] = 1'b0;
    assign proc_12_input_sync_blk[5] = 1'b0;
    assign proc_12_output_sync_blk[5] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_12[5] = dl_detect_out ? proc_dep_vld_vec_12_reg[5] : (proc_12_data_FIFO_blk[5] | proc_12_data_PIPO_blk[5] | proc_12_start_FIFO_blk[5] | proc_12_TLF_FIFO_blk[5] | proc_12_input_sync_blk[5] | proc_12_output_sync_blk[5]);
    assign proc_12_data_FIFO_blk[6] = 1'b0;
    assign proc_12_data_PIPO_blk[6] = 1'b0;
    assign proc_12_start_FIFO_blk[6] = 1'b0;
    assign proc_12_TLF_FIFO_blk[6] = 1'b0;
    assign proc_12_input_sync_blk[6] = 1'b0;
    assign proc_12_output_sync_blk[6] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_12[6] = dl_detect_out ? proc_dep_vld_vec_12_reg[6] : (proc_12_data_FIFO_blk[6] | proc_12_data_PIPO_blk[6] | proc_12_start_FIFO_blk[6] | proc_12_TLF_FIFO_blk[6] | proc_12_input_sync_blk[6] | proc_12_output_sync_blk[6]);
    assign proc_12_data_FIFO_blk[7] = 1'b0;
    assign proc_12_data_PIPO_blk[7] = 1'b0;
    assign proc_12_start_FIFO_blk[7] = 1'b0;
    assign proc_12_TLF_FIFO_blk[7] = 1'b0;
    assign proc_12_input_sync_blk[7] = 1'b0;
    assign proc_12_output_sync_blk[7] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_12[7] = dl_detect_out ? proc_dep_vld_vec_12_reg[7] : (proc_12_data_FIFO_blk[7] | proc_12_data_PIPO_blk[7] | proc_12_start_FIFO_blk[7] | proc_12_TLF_FIFO_blk[7] | proc_12_input_sync_blk[7] | proc_12_output_sync_blk[7]);
    assign proc_12_data_FIFO_blk[8] = 1'b0;
    assign proc_12_data_PIPO_blk[8] = 1'b0;
    assign proc_12_start_FIFO_blk[8] = 1'b0;
    assign proc_12_TLF_FIFO_blk[8] = 1'b0;
    assign proc_12_input_sync_blk[8] = 1'b0;
    assign proc_12_output_sync_blk[8] = 1'b0 | (ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_12[8] = dl_detect_out ? proc_dep_vld_vec_12_reg[8] : (proc_12_data_FIFO_blk[8] | proc_12_data_PIPO_blk[8] | proc_12_start_FIFO_blk[8] | proc_12_TLF_FIFO_blk[8] | proc_12_input_sync_blk[8] | proc_12_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_12_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_12_reg <= proc_dep_vld_vec_12;
        end
    end
    assign in_chan_dep_vld_vec_12[0] = dep_chan_vld_1_12;
    assign in_chan_dep_data_vec_12[26 : 0] = dep_chan_data_1_12;
    assign token_in_vec_12[0] = token_1_12;
    assign in_chan_dep_vld_vec_12[1] = dep_chan_vld_2_12;
    assign in_chan_dep_data_vec_12[53 : 27] = dep_chan_data_2_12;
    assign token_in_vec_12[1] = token_2_12;
    assign in_chan_dep_vld_vec_12[2] = dep_chan_vld_3_12;
    assign in_chan_dep_data_vec_12[80 : 54] = dep_chan_data_3_12;
    assign token_in_vec_12[2] = token_3_12;
    assign in_chan_dep_vld_vec_12[3] = dep_chan_vld_6_12;
    assign in_chan_dep_data_vec_12[107 : 81] = dep_chan_data_6_12;
    assign token_in_vec_12[3] = token_6_12;
    assign in_chan_dep_vld_vec_12[4] = dep_chan_vld_9_12;
    assign in_chan_dep_data_vec_12[134 : 108] = dep_chan_data_9_12;
    assign token_in_vec_12[4] = token_9_12;
    assign in_chan_dep_vld_vec_12[5] = dep_chan_vld_15_12;
    assign in_chan_dep_data_vec_12[161 : 135] = dep_chan_data_15_12;
    assign token_in_vec_12[5] = token_15_12;
    assign in_chan_dep_vld_vec_12[6] = dep_chan_vld_18_12;
    assign in_chan_dep_data_vec_12[188 : 162] = dep_chan_data_18_12;
    assign token_in_vec_12[6] = token_18_12;
    assign in_chan_dep_vld_vec_12[7] = dep_chan_vld_21_12;
    assign in_chan_dep_data_vec_12[215 : 189] = dep_chan_data_21_12;
    assign token_in_vec_12[7] = token_21_12;
    assign in_chan_dep_vld_vec_12[8] = dep_chan_vld_24_12;
    assign in_chan_dep_data_vec_12[242 : 216] = dep_chan_data_24_12;
    assign token_in_vec_12[8] = token_24_12;
    assign dep_chan_vld_12_1 = out_chan_dep_vld_vec_12[0];
    assign dep_chan_data_12_1 = out_chan_dep_data_12;
    assign token_12_1 = token_out_vec_12[0];
    assign dep_chan_vld_12_2 = out_chan_dep_vld_vec_12[1];
    assign dep_chan_data_12_2 = out_chan_dep_data_12;
    assign token_12_2 = token_out_vec_12[1];
    assign dep_chan_vld_12_3 = out_chan_dep_vld_vec_12[2];
    assign dep_chan_data_12_3 = out_chan_dep_data_12;
    assign token_12_3 = token_out_vec_12[2];
    assign dep_chan_vld_12_6 = out_chan_dep_vld_vec_12[3];
    assign dep_chan_data_12_6 = out_chan_dep_data_12;
    assign token_12_6 = token_out_vec_12[3];
    assign dep_chan_vld_12_9 = out_chan_dep_vld_vec_12[4];
    assign dep_chan_data_12_9 = out_chan_dep_data_12;
    assign token_12_9 = token_out_vec_12[4];
    assign dep_chan_vld_12_15 = out_chan_dep_vld_vec_12[5];
    assign dep_chan_data_12_15 = out_chan_dep_data_12;
    assign token_12_15 = token_out_vec_12[5];
    assign dep_chan_vld_12_18 = out_chan_dep_vld_vec_12[6];
    assign dep_chan_data_12_18 = out_chan_dep_data_12;
    assign token_12_18 = token_out_vec_12[6];
    assign dep_chan_vld_12_21 = out_chan_dep_vld_vec_12[7];
    assign dep_chan_data_12_21 = out_chan_dep_data_12;
    assign token_12_21 = token_out_vec_12[7];
    assign dep_chan_vld_12_24 = out_chan_dep_vld_vec_12[8];
    assign dep_chan_data_12_24 = out_chan_dep_data_12;
    assign token_12_24 = token_out_vec_12[8];

    // Process: grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 13, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_13 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_13),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_13),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_13),
        .token_in_vec(token_in_vec_13),
        .dl_detect_in(dl_detect_out),
        .origin(origin[13]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_13),
        .out_chan_dep_data(out_chan_dep_data_13),
        .token_out_vec(token_out_vec_13),
        .dl_detect_out(dl_in_vec[13]));

    assign proc_13_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n);
    assign proc_13_data_PIPO_blk[0] = 1'b0;
    assign proc_13_start_FIFO_blk[0] = 1'b0;
    assign proc_13_TLF_FIFO_blk[0] = 1'b0;
    assign proc_13_input_sync_blk[0] = 1'b0;
    assign proc_13_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_13[0] = dl_detect_out ? proc_dep_vld_vec_13_reg[0] : (proc_13_data_FIFO_blk[0] | proc_13_data_PIPO_blk[0] | proc_13_start_FIFO_blk[0] | proc_13_TLF_FIFO_blk[0] | proc_13_input_sync_blk[0] | proc_13_output_sync_blk[0]);
    assign proc_13_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_13_data_PIPO_blk[1] = 1'b0;
    assign proc_13_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_full_n & grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_start & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_read);
    assign proc_13_TLF_FIFO_blk[1] = 1'b0;
    assign proc_13_input_sync_blk[1] = 1'b0;
    assign proc_13_output_sync_blk[1] = 1'b0 | (ap_done_reg_16 & grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done);
    assign proc_dep_vld_vec_13[1] = dl_detect_out ? proc_dep_vld_vec_13_reg[1] : (proc_13_data_FIFO_blk[1] | proc_13_data_PIPO_blk[1] | proc_13_start_FIFO_blk[1] | proc_13_TLF_FIFO_blk[1] | proc_13_input_sync_blk[1] | proc_13_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_13_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_13_reg <= proc_dep_vld_vec_13;
        end
    end
    assign in_chan_dep_vld_vec_13[0] = dep_chan_vld_1_13;
    assign in_chan_dep_data_vec_13[26 : 0] = dep_chan_data_1_13;
    assign token_in_vec_13[0] = token_1_13;
    assign in_chan_dep_vld_vec_13[1] = dep_chan_vld_14_13;
    assign in_chan_dep_data_vec_13[53 : 27] = dep_chan_data_14_13;
    assign token_in_vec_13[1] = token_14_13;
    assign dep_chan_vld_13_1 = out_chan_dep_vld_vec_13[0];
    assign dep_chan_data_13_1 = out_chan_dep_data_13;
    assign token_13_1 = token_out_vec_13[0];
    assign dep_chan_vld_13_14 = out_chan_dep_vld_vec_13[1];
    assign dep_chan_data_13_14 = out_chan_dep_data_13;
    assign token_13_14 = token_out_vec_13[1];

    // Process: grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 14, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_14 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_14),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_14),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_14),
        .token_in_vec(token_in_vec_14),
        .dl_detect_in(dl_detect_out),
        .origin(origin[14]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_14),
        .out_chan_dep_data(out_chan_dep_data_14),
        .token_out_vec(token_out_vec_14),
        .dl_detect_out(dl_in_vec[14]));

    assign proc_14_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n);
    assign proc_14_data_PIPO_blk[0] = 1'b0;
    assign proc_14_start_FIFO_blk[0] = 1'b0;
    assign proc_14_TLF_FIFO_blk[0] = 1'b0;
    assign proc_14_input_sync_blk[0] = 1'b0;
    assign proc_14_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_14[0] = dl_detect_out ? proc_dep_vld_vec_14_reg[0] : (proc_14_data_FIFO_blk[0] | proc_14_data_PIPO_blk[0] | proc_14_start_FIFO_blk[0] | proc_14_TLF_FIFO_blk[0] | proc_14_input_sync_blk[0] | proc_14_output_sync_blk[0]);
    assign proc_14_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.frame_cmd_blk_n);
    assign proc_14_data_PIPO_blk[1] = 1'b0;
    assign proc_14_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_idle & ~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_write);
    assign proc_14_TLF_FIFO_blk[1] = 1'b0;
    assign proc_14_input_sync_blk[1] = 1'b0;
    assign proc_14_output_sync_blk[1] = 1'b0 | (ap_done_reg_17 & grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done);
    assign proc_dep_vld_vec_14[1] = dl_detect_out ? proc_dep_vld_vec_14_reg[1] : (proc_14_data_FIFO_blk[1] | proc_14_data_PIPO_blk[1] | proc_14_start_FIFO_blk[1] | proc_14_TLF_FIFO_blk[1] | proc_14_input_sync_blk[1] | proc_14_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_14_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_14_reg <= proc_dep_vld_vec_14;
        end
    end
    assign in_chan_dep_vld_vec_14[0] = dep_chan_vld_1_14;
    assign in_chan_dep_data_vec_14[26 : 0] = dep_chan_data_1_14;
    assign token_in_vec_14[0] = token_1_14;
    assign in_chan_dep_vld_vec_14[1] = dep_chan_vld_13_14;
    assign in_chan_dep_data_vec_14[53 : 27] = dep_chan_data_13_14;
    assign token_in_vec_14[1] = token_13_14;
    assign dep_chan_vld_14_1 = out_chan_dep_vld_vec_14[0];
    assign dep_chan_data_14_1 = out_chan_dep_data_14;
    assign token_14_1 = token_out_vec_14[0];
    assign dep_chan_vld_14_13 = out_chan_dep_vld_vec_14[1];
    assign dep_chan_data_14_13 = out_chan_dep_data_14;
    assign token_14_13 = token_out_vec_14[1];

    // Process: grp_fft_manager_fu_258.fft_5_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 15, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_15 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_15),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_15),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_15),
        .token_in_vec(token_in_vec_15),
        .dl_detect_in(dl_detect_out),
        .origin(origin[15]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_15),
        .out_chan_dep_data(out_chan_dep_data_15),
        .token_out_vec(token_out_vec_15),
        .dl_detect_out(dl_in_vec[15]));

    assign proc_15_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn0_blk_n);
    assign proc_15_data_PIPO_blk[0] = 1'b0;
    assign proc_15_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_5_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_write);
    assign proc_15_TLF_FIFO_blk[0] = 1'b0;
    assign proc_15_input_sync_blk[0] = 1'b0;
    assign proc_15_output_sync_blk[0] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_15[0] = dl_detect_out ? proc_dep_vld_vec_15_reg[0] : (proc_15_data_FIFO_blk[0] | proc_15_data_PIPO_blk[0] | proc_15_start_FIFO_blk[0] | proc_15_TLF_FIFO_blk[0] | proc_15_input_sync_blk[0] | proc_15_output_sync_blk[0]);
    assign proc_15_data_FIFO_blk[1] = 1'b0;
    assign proc_15_data_PIPO_blk[1] = 1'b0;
    assign proc_15_start_FIFO_blk[1] = 1'b0;
    assign proc_15_TLF_FIFO_blk[1] = 1'b0;
    assign proc_15_input_sync_blk[1] = 1'b0;
    assign proc_15_output_sync_blk[1] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_15[1] = dl_detect_out ? proc_dep_vld_vec_15_reg[1] : (proc_15_data_FIFO_blk[1] | proc_15_data_PIPO_blk[1] | proc_15_start_FIFO_blk[1] | proc_15_TLF_FIFO_blk[1] | proc_15_input_sync_blk[1] | proc_15_output_sync_blk[1]);
    assign proc_15_data_FIFO_blk[2] = 1'b0;
    assign proc_15_data_PIPO_blk[2] = 1'b0;
    assign proc_15_start_FIFO_blk[2] = 1'b0;
    assign proc_15_TLF_FIFO_blk[2] = 1'b0;
    assign proc_15_input_sync_blk[2] = 1'b0;
    assign proc_15_output_sync_blk[2] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_15[2] = dl_detect_out ? proc_dep_vld_vec_15_reg[2] : (proc_15_data_FIFO_blk[2] | proc_15_data_PIPO_blk[2] | proc_15_start_FIFO_blk[2] | proc_15_TLF_FIFO_blk[2] | proc_15_input_sync_blk[2] | proc_15_output_sync_blk[2]);
    assign proc_15_data_FIFO_blk[3] = 1'b0;
    assign proc_15_data_PIPO_blk[3] = 1'b0;
    assign proc_15_start_FIFO_blk[3] = 1'b0;
    assign proc_15_TLF_FIFO_blk[3] = 1'b0;
    assign proc_15_input_sync_blk[3] = 1'b0;
    assign proc_15_output_sync_blk[3] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_15[3] = dl_detect_out ? proc_dep_vld_vec_15_reg[3] : (proc_15_data_FIFO_blk[3] | proc_15_data_PIPO_blk[3] | proc_15_start_FIFO_blk[3] | proc_15_TLF_FIFO_blk[3] | proc_15_input_sync_blk[3] | proc_15_output_sync_blk[3]);
    assign proc_15_data_FIFO_blk[4] = 1'b0;
    assign proc_15_data_PIPO_blk[4] = 1'b0;
    assign proc_15_start_FIFO_blk[4] = 1'b0;
    assign proc_15_TLF_FIFO_blk[4] = 1'b0;
    assign proc_15_input_sync_blk[4] = 1'b0;
    assign proc_15_output_sync_blk[4] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_15[4] = dl_detect_out ? proc_dep_vld_vec_15_reg[4] : (proc_15_data_FIFO_blk[4] | proc_15_data_PIPO_blk[4] | proc_15_start_FIFO_blk[4] | proc_15_TLF_FIFO_blk[4] | proc_15_input_sync_blk[4] | proc_15_output_sync_blk[4]);
    assign proc_15_data_FIFO_blk[5] = 1'b0;
    assign proc_15_data_PIPO_blk[5] = 1'b0;
    assign proc_15_start_FIFO_blk[5] = 1'b0;
    assign proc_15_TLF_FIFO_blk[5] = 1'b0;
    assign proc_15_input_sync_blk[5] = 1'b0;
    assign proc_15_output_sync_blk[5] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_15[5] = dl_detect_out ? proc_dep_vld_vec_15_reg[5] : (proc_15_data_FIFO_blk[5] | proc_15_data_PIPO_blk[5] | proc_15_start_FIFO_blk[5] | proc_15_TLF_FIFO_blk[5] | proc_15_input_sync_blk[5] | proc_15_output_sync_blk[5]);
    assign proc_15_data_FIFO_blk[6] = 1'b0;
    assign proc_15_data_PIPO_blk[6] = 1'b0;
    assign proc_15_start_FIFO_blk[6] = 1'b0;
    assign proc_15_TLF_FIFO_blk[6] = 1'b0;
    assign proc_15_input_sync_blk[6] = 1'b0;
    assign proc_15_output_sync_blk[6] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_15[6] = dl_detect_out ? proc_dep_vld_vec_15_reg[6] : (proc_15_data_FIFO_blk[6] | proc_15_data_PIPO_blk[6] | proc_15_start_FIFO_blk[6] | proc_15_TLF_FIFO_blk[6] | proc_15_input_sync_blk[6] | proc_15_output_sync_blk[6]);
    assign proc_15_data_FIFO_blk[7] = 1'b0;
    assign proc_15_data_PIPO_blk[7] = 1'b0;
    assign proc_15_start_FIFO_blk[7] = 1'b0;
    assign proc_15_TLF_FIFO_blk[7] = 1'b0;
    assign proc_15_input_sync_blk[7] = 1'b0;
    assign proc_15_output_sync_blk[7] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_15[7] = dl_detect_out ? proc_dep_vld_vec_15_reg[7] : (proc_15_data_FIFO_blk[7] | proc_15_data_PIPO_blk[7] | proc_15_start_FIFO_blk[7] | proc_15_TLF_FIFO_blk[7] | proc_15_input_sync_blk[7] | proc_15_output_sync_blk[7]);
    assign proc_15_data_FIFO_blk[8] = 1'b0;
    assign proc_15_data_PIPO_blk[8] = 1'b0;
    assign proc_15_start_FIFO_blk[8] = 1'b0;
    assign proc_15_TLF_FIFO_blk[8] = 1'b0;
    assign proc_15_input_sync_blk[8] = 1'b0;
    assign proc_15_output_sync_blk[8] = 1'b0 | (ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_15[8] = dl_detect_out ? proc_dep_vld_vec_15_reg[8] : (proc_15_data_FIFO_blk[8] | proc_15_data_PIPO_blk[8] | proc_15_start_FIFO_blk[8] | proc_15_TLF_FIFO_blk[8] | proc_15_input_sync_blk[8] | proc_15_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_15_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_15_reg <= proc_dep_vld_vec_15;
        end
    end
    assign in_chan_dep_vld_vec_15[0] = dep_chan_vld_1_15;
    assign in_chan_dep_data_vec_15[26 : 0] = dep_chan_data_1_15;
    assign token_in_vec_15[0] = token_1_15;
    assign in_chan_dep_vld_vec_15[1] = dep_chan_vld_2_15;
    assign in_chan_dep_data_vec_15[53 : 27] = dep_chan_data_2_15;
    assign token_in_vec_15[1] = token_2_15;
    assign in_chan_dep_vld_vec_15[2] = dep_chan_vld_3_15;
    assign in_chan_dep_data_vec_15[80 : 54] = dep_chan_data_3_15;
    assign token_in_vec_15[2] = token_3_15;
    assign in_chan_dep_vld_vec_15[3] = dep_chan_vld_6_15;
    assign in_chan_dep_data_vec_15[107 : 81] = dep_chan_data_6_15;
    assign token_in_vec_15[3] = token_6_15;
    assign in_chan_dep_vld_vec_15[4] = dep_chan_vld_9_15;
    assign in_chan_dep_data_vec_15[134 : 108] = dep_chan_data_9_15;
    assign token_in_vec_15[4] = token_9_15;
    assign in_chan_dep_vld_vec_15[5] = dep_chan_vld_12_15;
    assign in_chan_dep_data_vec_15[161 : 135] = dep_chan_data_12_15;
    assign token_in_vec_15[5] = token_12_15;
    assign in_chan_dep_vld_vec_15[6] = dep_chan_vld_18_15;
    assign in_chan_dep_data_vec_15[188 : 162] = dep_chan_data_18_15;
    assign token_in_vec_15[6] = token_18_15;
    assign in_chan_dep_vld_vec_15[7] = dep_chan_vld_21_15;
    assign in_chan_dep_data_vec_15[215 : 189] = dep_chan_data_21_15;
    assign token_in_vec_15[7] = token_21_15;
    assign in_chan_dep_vld_vec_15[8] = dep_chan_vld_24_15;
    assign in_chan_dep_data_vec_15[242 : 216] = dep_chan_data_24_15;
    assign token_in_vec_15[8] = token_24_15;
    assign dep_chan_vld_15_2 = out_chan_dep_vld_vec_15[0];
    assign dep_chan_data_15_2 = out_chan_dep_data_15;
    assign token_15_2 = token_out_vec_15[0];
    assign dep_chan_vld_15_1 = out_chan_dep_vld_vec_15[1];
    assign dep_chan_data_15_1 = out_chan_dep_data_15;
    assign token_15_1 = token_out_vec_15[1];
    assign dep_chan_vld_15_3 = out_chan_dep_vld_vec_15[2];
    assign dep_chan_data_15_3 = out_chan_dep_data_15;
    assign token_15_3 = token_out_vec_15[2];
    assign dep_chan_vld_15_6 = out_chan_dep_vld_vec_15[3];
    assign dep_chan_data_15_6 = out_chan_dep_data_15;
    assign token_15_6 = token_out_vec_15[3];
    assign dep_chan_vld_15_9 = out_chan_dep_vld_vec_15[4];
    assign dep_chan_data_15_9 = out_chan_dep_data_15;
    assign token_15_9 = token_out_vec_15[4];
    assign dep_chan_vld_15_12 = out_chan_dep_vld_vec_15[5];
    assign dep_chan_data_15_12 = out_chan_dep_data_15;
    assign token_15_12 = token_out_vec_15[5];
    assign dep_chan_vld_15_18 = out_chan_dep_vld_vec_15[6];
    assign dep_chan_data_15_18 = out_chan_dep_data_15;
    assign token_15_18 = token_out_vec_15[6];
    assign dep_chan_vld_15_21 = out_chan_dep_vld_vec_15[7];
    assign dep_chan_data_15_21 = out_chan_dep_data_15;
    assign token_15_21 = token_out_vec_15[7];
    assign dep_chan_vld_15_24 = out_chan_dep_vld_vec_15[8];
    assign dep_chan_data_15_24 = out_chan_dep_data_15;
    assign token_15_24 = token_out_vec_15[8];

    // Process: grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 16, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_16 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_16),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_16),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_16),
        .token_in_vec(token_in_vec_16),
        .dl_detect_in(dl_detect_out),
        .origin(origin[16]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_16),
        .out_chan_dep_data(out_chan_dep_data_16),
        .token_out_vec(token_out_vec_16),
        .dl_detect_out(dl_in_vec[16]));

    assign proc_16_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n);
    assign proc_16_data_PIPO_blk[0] = 1'b0;
    assign proc_16_start_FIFO_blk[0] = 1'b0;
    assign proc_16_TLF_FIFO_blk[0] = 1'b0;
    assign proc_16_input_sync_blk[0] = 1'b0;
    assign proc_16_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_16[0] = dl_detect_out ? proc_dep_vld_vec_16_reg[0] : (proc_16_data_FIFO_blk[0] | proc_16_data_PIPO_blk[0] | proc_16_start_FIFO_blk[0] | proc_16_TLF_FIFO_blk[0] | proc_16_input_sync_blk[0] | proc_16_output_sync_blk[0]);
    assign proc_16_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_16_data_PIPO_blk[1] = 1'b0;
    assign proc_16_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_full_n & grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_start & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_read);
    assign proc_16_TLF_FIFO_blk[1] = 1'b0;
    assign proc_16_input_sync_blk[1] = 1'b0;
    assign proc_16_output_sync_blk[1] = 1'b0 | (ap_done_reg_18 & grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done);
    assign proc_dep_vld_vec_16[1] = dl_detect_out ? proc_dep_vld_vec_16_reg[1] : (proc_16_data_FIFO_blk[1] | proc_16_data_PIPO_blk[1] | proc_16_start_FIFO_blk[1] | proc_16_TLF_FIFO_blk[1] | proc_16_input_sync_blk[1] | proc_16_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_16_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_16_reg <= proc_dep_vld_vec_16;
        end
    end
    assign in_chan_dep_vld_vec_16[0] = dep_chan_vld_2_16;
    assign in_chan_dep_data_vec_16[26 : 0] = dep_chan_data_2_16;
    assign token_in_vec_16[0] = token_2_16;
    assign in_chan_dep_vld_vec_16[1] = dep_chan_vld_17_16;
    assign in_chan_dep_data_vec_16[53 : 27] = dep_chan_data_17_16;
    assign token_in_vec_16[1] = token_17_16;
    assign dep_chan_vld_16_2 = out_chan_dep_vld_vec_16[0];
    assign dep_chan_data_16_2 = out_chan_dep_data_16;
    assign token_16_2 = token_out_vec_16[0];
    assign dep_chan_vld_16_17 = out_chan_dep_vld_vec_16[1];
    assign dep_chan_data_16_17 = out_chan_dep_data_16;
    assign token_16_17 = token_out_vec_16[1];

    // Process: grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 17, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_17 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_17),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_17),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_17),
        .token_in_vec(token_in_vec_17),
        .dl_detect_in(dl_detect_out),
        .origin(origin[17]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_17),
        .out_chan_dep_data(out_chan_dep_data_17),
        .token_out_vec(token_out_vec_17),
        .dl_detect_out(dl_in_vec[17]));

    assign proc_17_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n);
    assign proc_17_data_PIPO_blk[0] = 1'b0;
    assign proc_17_start_FIFO_blk[0] = 1'b0;
    assign proc_17_TLF_FIFO_blk[0] = 1'b0;
    assign proc_17_input_sync_blk[0] = 1'b0;
    assign proc_17_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_17[0] = dl_detect_out ? proc_dep_vld_vec_17_reg[0] : (proc_17_data_FIFO_blk[0] | proc_17_data_PIPO_blk[0] | proc_17_start_FIFO_blk[0] | proc_17_TLF_FIFO_blk[0] | proc_17_input_sync_blk[0] | proc_17_output_sync_blk[0]);
    assign proc_17_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.frame_cmd_blk_n);
    assign proc_17_data_PIPO_blk[1] = 1'b0;
    assign proc_17_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_idle & ~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_write);
    assign proc_17_TLF_FIFO_blk[1] = 1'b0;
    assign proc_17_input_sync_blk[1] = 1'b0;
    assign proc_17_output_sync_blk[1] = 1'b0 | (ap_done_reg_19 & grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done);
    assign proc_dep_vld_vec_17[1] = dl_detect_out ? proc_dep_vld_vec_17_reg[1] : (proc_17_data_FIFO_blk[1] | proc_17_data_PIPO_blk[1] | proc_17_start_FIFO_blk[1] | proc_17_TLF_FIFO_blk[1] | proc_17_input_sync_blk[1] | proc_17_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_17_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_17_reg <= proc_dep_vld_vec_17;
        end
    end
    assign in_chan_dep_vld_vec_17[0] = dep_chan_vld_2_17;
    assign in_chan_dep_data_vec_17[26 : 0] = dep_chan_data_2_17;
    assign token_in_vec_17[0] = token_2_17;
    assign in_chan_dep_vld_vec_17[1] = dep_chan_vld_16_17;
    assign in_chan_dep_data_vec_17[53 : 27] = dep_chan_data_16_17;
    assign token_in_vec_17[1] = token_16_17;
    assign dep_chan_vld_17_2 = out_chan_dep_vld_vec_17[0];
    assign dep_chan_data_17_2 = out_chan_dep_data_17;
    assign token_17_2 = token_out_vec_17[0];
    assign dep_chan_vld_17_16 = out_chan_dep_vld_vec_17[1];
    assign dep_chan_data_17_16 = out_chan_dep_data_17;
    assign token_17_16 = token_out_vec_17[1];

    // Process: grp_fft_manager_fu_258.fft_6_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 18, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_18 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_18),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_18),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_18),
        .token_in_vec(token_in_vec_18),
        .dl_detect_in(dl_detect_out),
        .origin(origin[18]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_18),
        .out_chan_dep_data(out_chan_dep_data_18),
        .token_out_vec(token_out_vec_18),
        .dl_detect_out(dl_in_vec[18]));

    assign proc_18_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn1_blk_n);
    assign proc_18_data_PIPO_blk[0] = 1'b0;
    assign proc_18_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_6_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_write);
    assign proc_18_TLF_FIFO_blk[0] = 1'b0;
    assign proc_18_input_sync_blk[0] = 1'b0;
    assign proc_18_output_sync_blk[0] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_18[0] = dl_detect_out ? proc_dep_vld_vec_18_reg[0] : (proc_18_data_FIFO_blk[0] | proc_18_data_PIPO_blk[0] | proc_18_start_FIFO_blk[0] | proc_18_TLF_FIFO_blk[0] | proc_18_input_sync_blk[0] | proc_18_output_sync_blk[0]);
    assign proc_18_data_FIFO_blk[1] = 1'b0;
    assign proc_18_data_PIPO_blk[1] = 1'b0;
    assign proc_18_start_FIFO_blk[1] = 1'b0;
    assign proc_18_TLF_FIFO_blk[1] = 1'b0;
    assign proc_18_input_sync_blk[1] = 1'b0;
    assign proc_18_output_sync_blk[1] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_18[1] = dl_detect_out ? proc_dep_vld_vec_18_reg[1] : (proc_18_data_FIFO_blk[1] | proc_18_data_PIPO_blk[1] | proc_18_start_FIFO_blk[1] | proc_18_TLF_FIFO_blk[1] | proc_18_input_sync_blk[1] | proc_18_output_sync_blk[1]);
    assign proc_18_data_FIFO_blk[2] = 1'b0;
    assign proc_18_data_PIPO_blk[2] = 1'b0;
    assign proc_18_start_FIFO_blk[2] = 1'b0;
    assign proc_18_TLF_FIFO_blk[2] = 1'b0;
    assign proc_18_input_sync_blk[2] = 1'b0;
    assign proc_18_output_sync_blk[2] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_18[2] = dl_detect_out ? proc_dep_vld_vec_18_reg[2] : (proc_18_data_FIFO_blk[2] | proc_18_data_PIPO_blk[2] | proc_18_start_FIFO_blk[2] | proc_18_TLF_FIFO_blk[2] | proc_18_input_sync_blk[2] | proc_18_output_sync_blk[2]);
    assign proc_18_data_FIFO_blk[3] = 1'b0;
    assign proc_18_data_PIPO_blk[3] = 1'b0;
    assign proc_18_start_FIFO_blk[3] = 1'b0;
    assign proc_18_TLF_FIFO_blk[3] = 1'b0;
    assign proc_18_input_sync_blk[3] = 1'b0;
    assign proc_18_output_sync_blk[3] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_18[3] = dl_detect_out ? proc_dep_vld_vec_18_reg[3] : (proc_18_data_FIFO_blk[3] | proc_18_data_PIPO_blk[3] | proc_18_start_FIFO_blk[3] | proc_18_TLF_FIFO_blk[3] | proc_18_input_sync_blk[3] | proc_18_output_sync_blk[3]);
    assign proc_18_data_FIFO_blk[4] = 1'b0;
    assign proc_18_data_PIPO_blk[4] = 1'b0;
    assign proc_18_start_FIFO_blk[4] = 1'b0;
    assign proc_18_TLF_FIFO_blk[4] = 1'b0;
    assign proc_18_input_sync_blk[4] = 1'b0;
    assign proc_18_output_sync_blk[4] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_18[4] = dl_detect_out ? proc_dep_vld_vec_18_reg[4] : (proc_18_data_FIFO_blk[4] | proc_18_data_PIPO_blk[4] | proc_18_start_FIFO_blk[4] | proc_18_TLF_FIFO_blk[4] | proc_18_input_sync_blk[4] | proc_18_output_sync_blk[4]);
    assign proc_18_data_FIFO_blk[5] = 1'b0;
    assign proc_18_data_PIPO_blk[5] = 1'b0;
    assign proc_18_start_FIFO_blk[5] = 1'b0;
    assign proc_18_TLF_FIFO_blk[5] = 1'b0;
    assign proc_18_input_sync_blk[5] = 1'b0;
    assign proc_18_output_sync_blk[5] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_18[5] = dl_detect_out ? proc_dep_vld_vec_18_reg[5] : (proc_18_data_FIFO_blk[5] | proc_18_data_PIPO_blk[5] | proc_18_start_FIFO_blk[5] | proc_18_TLF_FIFO_blk[5] | proc_18_input_sync_blk[5] | proc_18_output_sync_blk[5]);
    assign proc_18_data_FIFO_blk[6] = 1'b0;
    assign proc_18_data_PIPO_blk[6] = 1'b0;
    assign proc_18_start_FIFO_blk[6] = 1'b0;
    assign proc_18_TLF_FIFO_blk[6] = 1'b0;
    assign proc_18_input_sync_blk[6] = 1'b0;
    assign proc_18_output_sync_blk[6] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_18[6] = dl_detect_out ? proc_dep_vld_vec_18_reg[6] : (proc_18_data_FIFO_blk[6] | proc_18_data_PIPO_blk[6] | proc_18_start_FIFO_blk[6] | proc_18_TLF_FIFO_blk[6] | proc_18_input_sync_blk[6] | proc_18_output_sync_blk[6]);
    assign proc_18_data_FIFO_blk[7] = 1'b0;
    assign proc_18_data_PIPO_blk[7] = 1'b0;
    assign proc_18_start_FIFO_blk[7] = 1'b0;
    assign proc_18_TLF_FIFO_blk[7] = 1'b0;
    assign proc_18_input_sync_blk[7] = 1'b0;
    assign proc_18_output_sync_blk[7] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_18[7] = dl_detect_out ? proc_dep_vld_vec_18_reg[7] : (proc_18_data_FIFO_blk[7] | proc_18_data_PIPO_blk[7] | proc_18_start_FIFO_blk[7] | proc_18_TLF_FIFO_blk[7] | proc_18_input_sync_blk[7] | proc_18_output_sync_blk[7]);
    assign proc_18_data_FIFO_blk[8] = 1'b0;
    assign proc_18_data_PIPO_blk[8] = 1'b0;
    assign proc_18_start_FIFO_blk[8] = 1'b0;
    assign proc_18_TLF_FIFO_blk[8] = 1'b0;
    assign proc_18_input_sync_blk[8] = 1'b0;
    assign proc_18_output_sync_blk[8] = 1'b0 | (ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_18[8] = dl_detect_out ? proc_dep_vld_vec_18_reg[8] : (proc_18_data_FIFO_blk[8] | proc_18_data_PIPO_blk[8] | proc_18_start_FIFO_blk[8] | proc_18_TLF_FIFO_blk[8] | proc_18_input_sync_blk[8] | proc_18_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_18_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_18_reg <= proc_dep_vld_vec_18;
        end
    end
    assign in_chan_dep_vld_vec_18[0] = dep_chan_vld_1_18;
    assign in_chan_dep_data_vec_18[26 : 0] = dep_chan_data_1_18;
    assign token_in_vec_18[0] = token_1_18;
    assign in_chan_dep_vld_vec_18[1] = dep_chan_vld_2_18;
    assign in_chan_dep_data_vec_18[53 : 27] = dep_chan_data_2_18;
    assign token_in_vec_18[1] = token_2_18;
    assign in_chan_dep_vld_vec_18[2] = dep_chan_vld_3_18;
    assign in_chan_dep_data_vec_18[80 : 54] = dep_chan_data_3_18;
    assign token_in_vec_18[2] = token_3_18;
    assign in_chan_dep_vld_vec_18[3] = dep_chan_vld_6_18;
    assign in_chan_dep_data_vec_18[107 : 81] = dep_chan_data_6_18;
    assign token_in_vec_18[3] = token_6_18;
    assign in_chan_dep_vld_vec_18[4] = dep_chan_vld_9_18;
    assign in_chan_dep_data_vec_18[134 : 108] = dep_chan_data_9_18;
    assign token_in_vec_18[4] = token_9_18;
    assign in_chan_dep_vld_vec_18[5] = dep_chan_vld_12_18;
    assign in_chan_dep_data_vec_18[161 : 135] = dep_chan_data_12_18;
    assign token_in_vec_18[5] = token_12_18;
    assign in_chan_dep_vld_vec_18[6] = dep_chan_vld_15_18;
    assign in_chan_dep_data_vec_18[188 : 162] = dep_chan_data_15_18;
    assign token_in_vec_18[6] = token_15_18;
    assign in_chan_dep_vld_vec_18[7] = dep_chan_vld_21_18;
    assign in_chan_dep_data_vec_18[215 : 189] = dep_chan_data_21_18;
    assign token_in_vec_18[7] = token_21_18;
    assign in_chan_dep_vld_vec_18[8] = dep_chan_vld_24_18;
    assign in_chan_dep_data_vec_18[242 : 216] = dep_chan_data_24_18;
    assign token_in_vec_18[8] = token_24_18;
    assign dep_chan_vld_18_2 = out_chan_dep_vld_vec_18[0];
    assign dep_chan_data_18_2 = out_chan_dep_data_18;
    assign token_18_2 = token_out_vec_18[0];
    assign dep_chan_vld_18_1 = out_chan_dep_vld_vec_18[1];
    assign dep_chan_data_18_1 = out_chan_dep_data_18;
    assign token_18_1 = token_out_vec_18[1];
    assign dep_chan_vld_18_3 = out_chan_dep_vld_vec_18[2];
    assign dep_chan_data_18_3 = out_chan_dep_data_18;
    assign token_18_3 = token_out_vec_18[2];
    assign dep_chan_vld_18_6 = out_chan_dep_vld_vec_18[3];
    assign dep_chan_data_18_6 = out_chan_dep_data_18;
    assign token_18_6 = token_out_vec_18[3];
    assign dep_chan_vld_18_9 = out_chan_dep_vld_vec_18[4];
    assign dep_chan_data_18_9 = out_chan_dep_data_18;
    assign token_18_9 = token_out_vec_18[4];
    assign dep_chan_vld_18_12 = out_chan_dep_vld_vec_18[5];
    assign dep_chan_data_18_12 = out_chan_dep_data_18;
    assign token_18_12 = token_out_vec_18[5];
    assign dep_chan_vld_18_15 = out_chan_dep_vld_vec_18[6];
    assign dep_chan_data_18_15 = out_chan_dep_data_18;
    assign token_18_15 = token_out_vec_18[6];
    assign dep_chan_vld_18_21 = out_chan_dep_vld_vec_18[7];
    assign dep_chan_data_18_21 = out_chan_dep_data_18;
    assign token_18_21 = token_out_vec_18[7];
    assign dep_chan_vld_18_24 = out_chan_dep_vld_vec_18[8];
    assign dep_chan_data_18_24 = out_chan_dep_data_18;
    assign token_18_24 = token_out_vec_18[8];

    // Process: grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 19, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_19 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_19),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_19),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_19),
        .token_in_vec(token_in_vec_19),
        .dl_detect_in(dl_detect_out),
        .origin(origin[19]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_19),
        .out_chan_dep_data(out_chan_dep_data_19),
        .token_out_vec(token_out_vec_19),
        .dl_detect_out(dl_in_vec[19]));

    assign proc_19_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n);
    assign proc_19_data_PIPO_blk[0] = 1'b0;
    assign proc_19_start_FIFO_blk[0] = 1'b0;
    assign proc_19_TLF_FIFO_blk[0] = 1'b0;
    assign proc_19_input_sync_blk[0] = 1'b0;
    assign proc_19_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_19[0] = dl_detect_out ? proc_dep_vld_vec_19_reg[0] : (proc_19_data_FIFO_blk[0] | proc_19_data_PIPO_blk[0] | proc_19_start_FIFO_blk[0] | proc_19_TLF_FIFO_blk[0] | proc_19_input_sync_blk[0] | proc_19_output_sync_blk[0]);
    assign proc_19_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_19_data_PIPO_blk[1] = 1'b0;
    assign proc_19_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_full_n & grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_start & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_read);
    assign proc_19_TLF_FIFO_blk[1] = 1'b0;
    assign proc_19_input_sync_blk[1] = 1'b0;
    assign proc_19_output_sync_blk[1] = 1'b0 | (ap_done_reg_20 & grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done);
    assign proc_dep_vld_vec_19[1] = dl_detect_out ? proc_dep_vld_vec_19_reg[1] : (proc_19_data_FIFO_blk[1] | proc_19_data_PIPO_blk[1] | proc_19_start_FIFO_blk[1] | proc_19_TLF_FIFO_blk[1] | proc_19_input_sync_blk[1] | proc_19_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_19_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_19_reg <= proc_dep_vld_vec_19;
        end
    end
    assign in_chan_dep_vld_vec_19[0] = dep_chan_vld_2_19;
    assign in_chan_dep_data_vec_19[26 : 0] = dep_chan_data_2_19;
    assign token_in_vec_19[0] = token_2_19;
    assign in_chan_dep_vld_vec_19[1] = dep_chan_vld_20_19;
    assign in_chan_dep_data_vec_19[53 : 27] = dep_chan_data_20_19;
    assign token_in_vec_19[1] = token_20_19;
    assign dep_chan_vld_19_2 = out_chan_dep_vld_vec_19[0];
    assign dep_chan_data_19_2 = out_chan_dep_data_19;
    assign token_19_2 = token_out_vec_19[0];
    assign dep_chan_vld_19_20 = out_chan_dep_vld_vec_19[1];
    assign dep_chan_data_19_20 = out_chan_dep_data_19;
    assign token_19_20 = token_out_vec_19[1];

    // Process: grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 20, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_20 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_20),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_20),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_20),
        .token_in_vec(token_in_vec_20),
        .dl_detect_in(dl_detect_out),
        .origin(origin[20]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_20),
        .out_chan_dep_data(out_chan_dep_data_20),
        .token_out_vec(token_out_vec_20),
        .dl_detect_out(dl_in_vec[20]));

    assign proc_20_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n);
    assign proc_20_data_PIPO_blk[0] = 1'b0;
    assign proc_20_start_FIFO_blk[0] = 1'b0;
    assign proc_20_TLF_FIFO_blk[0] = 1'b0;
    assign proc_20_input_sync_blk[0] = 1'b0;
    assign proc_20_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_20[0] = dl_detect_out ? proc_dep_vld_vec_20_reg[0] : (proc_20_data_FIFO_blk[0] | proc_20_data_PIPO_blk[0] | proc_20_start_FIFO_blk[0] | proc_20_TLF_FIFO_blk[0] | proc_20_input_sync_blk[0] | proc_20_output_sync_blk[0]);
    assign proc_20_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.frame_cmd_blk_n);
    assign proc_20_data_PIPO_blk[1] = 1'b0;
    assign proc_20_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_idle & ~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_write);
    assign proc_20_TLF_FIFO_blk[1] = 1'b0;
    assign proc_20_input_sync_blk[1] = 1'b0;
    assign proc_20_output_sync_blk[1] = 1'b0 | (ap_done_reg_21 & grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done);
    assign proc_dep_vld_vec_20[1] = dl_detect_out ? proc_dep_vld_vec_20_reg[1] : (proc_20_data_FIFO_blk[1] | proc_20_data_PIPO_blk[1] | proc_20_start_FIFO_blk[1] | proc_20_TLF_FIFO_blk[1] | proc_20_input_sync_blk[1] | proc_20_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_20_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_20_reg <= proc_dep_vld_vec_20;
        end
    end
    assign in_chan_dep_vld_vec_20[0] = dep_chan_vld_2_20;
    assign in_chan_dep_data_vec_20[26 : 0] = dep_chan_data_2_20;
    assign token_in_vec_20[0] = token_2_20;
    assign in_chan_dep_vld_vec_20[1] = dep_chan_vld_19_20;
    assign in_chan_dep_data_vec_20[53 : 27] = dep_chan_data_19_20;
    assign token_in_vec_20[1] = token_19_20;
    assign dep_chan_vld_20_2 = out_chan_dep_vld_vec_20[0];
    assign dep_chan_data_20_2 = out_chan_dep_data_20;
    assign token_20_2 = token_out_vec_20[0];
    assign dep_chan_vld_20_19 = out_chan_dep_vld_vec_20[1];
    assign dep_chan_data_20_19 = out_chan_dep_data_20;
    assign token_20_19 = token_out_vec_20[1];

    // Process: grp_fft_manager_fu_258.fft_7_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 21, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_21 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_21),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_21),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_21),
        .token_in_vec(token_in_vec_21),
        .dl_detect_in(dl_detect_out),
        .origin(origin[21]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_21),
        .out_chan_dep_data(out_chan_dep_data_21),
        .token_out_vec(token_out_vec_21),
        .dl_detect_out(dl_in_vec[21]));

    assign proc_21_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn2_blk_n);
    assign proc_21_data_PIPO_blk[0] = 1'b0;
    assign proc_21_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_7_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_write);
    assign proc_21_TLF_FIFO_blk[0] = 1'b0;
    assign proc_21_input_sync_blk[0] = 1'b0;
    assign proc_21_output_sync_blk[0] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_21[0] = dl_detect_out ? proc_dep_vld_vec_21_reg[0] : (proc_21_data_FIFO_blk[0] | proc_21_data_PIPO_blk[0] | proc_21_start_FIFO_blk[0] | proc_21_TLF_FIFO_blk[0] | proc_21_input_sync_blk[0] | proc_21_output_sync_blk[0]);
    assign proc_21_data_FIFO_blk[1] = 1'b0;
    assign proc_21_data_PIPO_blk[1] = 1'b0;
    assign proc_21_start_FIFO_blk[1] = 1'b0;
    assign proc_21_TLF_FIFO_blk[1] = 1'b0;
    assign proc_21_input_sync_blk[1] = 1'b0;
    assign proc_21_output_sync_blk[1] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_21[1] = dl_detect_out ? proc_dep_vld_vec_21_reg[1] : (proc_21_data_FIFO_blk[1] | proc_21_data_PIPO_blk[1] | proc_21_start_FIFO_blk[1] | proc_21_TLF_FIFO_blk[1] | proc_21_input_sync_blk[1] | proc_21_output_sync_blk[1]);
    assign proc_21_data_FIFO_blk[2] = 1'b0;
    assign proc_21_data_PIPO_blk[2] = 1'b0;
    assign proc_21_start_FIFO_blk[2] = 1'b0;
    assign proc_21_TLF_FIFO_blk[2] = 1'b0;
    assign proc_21_input_sync_blk[2] = 1'b0;
    assign proc_21_output_sync_blk[2] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_21[2] = dl_detect_out ? proc_dep_vld_vec_21_reg[2] : (proc_21_data_FIFO_blk[2] | proc_21_data_PIPO_blk[2] | proc_21_start_FIFO_blk[2] | proc_21_TLF_FIFO_blk[2] | proc_21_input_sync_blk[2] | proc_21_output_sync_blk[2]);
    assign proc_21_data_FIFO_blk[3] = 1'b0;
    assign proc_21_data_PIPO_blk[3] = 1'b0;
    assign proc_21_start_FIFO_blk[3] = 1'b0;
    assign proc_21_TLF_FIFO_blk[3] = 1'b0;
    assign proc_21_input_sync_blk[3] = 1'b0;
    assign proc_21_output_sync_blk[3] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_21[3] = dl_detect_out ? proc_dep_vld_vec_21_reg[3] : (proc_21_data_FIFO_blk[3] | proc_21_data_PIPO_blk[3] | proc_21_start_FIFO_blk[3] | proc_21_TLF_FIFO_blk[3] | proc_21_input_sync_blk[3] | proc_21_output_sync_blk[3]);
    assign proc_21_data_FIFO_blk[4] = 1'b0;
    assign proc_21_data_PIPO_blk[4] = 1'b0;
    assign proc_21_start_FIFO_blk[4] = 1'b0;
    assign proc_21_TLF_FIFO_blk[4] = 1'b0;
    assign proc_21_input_sync_blk[4] = 1'b0;
    assign proc_21_output_sync_blk[4] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_21[4] = dl_detect_out ? proc_dep_vld_vec_21_reg[4] : (proc_21_data_FIFO_blk[4] | proc_21_data_PIPO_blk[4] | proc_21_start_FIFO_blk[4] | proc_21_TLF_FIFO_blk[4] | proc_21_input_sync_blk[4] | proc_21_output_sync_blk[4]);
    assign proc_21_data_FIFO_blk[5] = 1'b0;
    assign proc_21_data_PIPO_blk[5] = 1'b0;
    assign proc_21_start_FIFO_blk[5] = 1'b0;
    assign proc_21_TLF_FIFO_blk[5] = 1'b0;
    assign proc_21_input_sync_blk[5] = 1'b0;
    assign proc_21_output_sync_blk[5] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_21[5] = dl_detect_out ? proc_dep_vld_vec_21_reg[5] : (proc_21_data_FIFO_blk[5] | proc_21_data_PIPO_blk[5] | proc_21_start_FIFO_blk[5] | proc_21_TLF_FIFO_blk[5] | proc_21_input_sync_blk[5] | proc_21_output_sync_blk[5]);
    assign proc_21_data_FIFO_blk[6] = 1'b0;
    assign proc_21_data_PIPO_blk[6] = 1'b0;
    assign proc_21_start_FIFO_blk[6] = 1'b0;
    assign proc_21_TLF_FIFO_blk[6] = 1'b0;
    assign proc_21_input_sync_blk[6] = 1'b0;
    assign proc_21_output_sync_blk[6] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_21[6] = dl_detect_out ? proc_dep_vld_vec_21_reg[6] : (proc_21_data_FIFO_blk[6] | proc_21_data_PIPO_blk[6] | proc_21_start_FIFO_blk[6] | proc_21_TLF_FIFO_blk[6] | proc_21_input_sync_blk[6] | proc_21_output_sync_blk[6]);
    assign proc_21_data_FIFO_blk[7] = 1'b0;
    assign proc_21_data_PIPO_blk[7] = 1'b0;
    assign proc_21_start_FIFO_blk[7] = 1'b0;
    assign proc_21_TLF_FIFO_blk[7] = 1'b0;
    assign proc_21_input_sync_blk[7] = 1'b0;
    assign proc_21_output_sync_blk[7] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_21[7] = dl_detect_out ? proc_dep_vld_vec_21_reg[7] : (proc_21_data_FIFO_blk[7] | proc_21_data_PIPO_blk[7] | proc_21_start_FIFO_blk[7] | proc_21_TLF_FIFO_blk[7] | proc_21_input_sync_blk[7] | proc_21_output_sync_blk[7]);
    assign proc_21_data_FIFO_blk[8] = 1'b0;
    assign proc_21_data_PIPO_blk[8] = 1'b0;
    assign proc_21_start_FIFO_blk[8] = 1'b0;
    assign proc_21_TLF_FIFO_blk[8] = 1'b0;
    assign proc_21_input_sync_blk[8] = 1'b0;
    assign proc_21_output_sync_blk[8] = 1'b0 | (ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done);
    assign proc_dep_vld_vec_21[8] = dl_detect_out ? proc_dep_vld_vec_21_reg[8] : (proc_21_data_FIFO_blk[8] | proc_21_data_PIPO_blk[8] | proc_21_start_FIFO_blk[8] | proc_21_TLF_FIFO_blk[8] | proc_21_input_sync_blk[8] | proc_21_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_21_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_21_reg <= proc_dep_vld_vec_21;
        end
    end
    assign in_chan_dep_vld_vec_21[0] = dep_chan_vld_1_21;
    assign in_chan_dep_data_vec_21[26 : 0] = dep_chan_data_1_21;
    assign token_in_vec_21[0] = token_1_21;
    assign in_chan_dep_vld_vec_21[1] = dep_chan_vld_2_21;
    assign in_chan_dep_data_vec_21[53 : 27] = dep_chan_data_2_21;
    assign token_in_vec_21[1] = token_2_21;
    assign in_chan_dep_vld_vec_21[2] = dep_chan_vld_3_21;
    assign in_chan_dep_data_vec_21[80 : 54] = dep_chan_data_3_21;
    assign token_in_vec_21[2] = token_3_21;
    assign in_chan_dep_vld_vec_21[3] = dep_chan_vld_6_21;
    assign in_chan_dep_data_vec_21[107 : 81] = dep_chan_data_6_21;
    assign token_in_vec_21[3] = token_6_21;
    assign in_chan_dep_vld_vec_21[4] = dep_chan_vld_9_21;
    assign in_chan_dep_data_vec_21[134 : 108] = dep_chan_data_9_21;
    assign token_in_vec_21[4] = token_9_21;
    assign in_chan_dep_vld_vec_21[5] = dep_chan_vld_12_21;
    assign in_chan_dep_data_vec_21[161 : 135] = dep_chan_data_12_21;
    assign token_in_vec_21[5] = token_12_21;
    assign in_chan_dep_vld_vec_21[6] = dep_chan_vld_15_21;
    assign in_chan_dep_data_vec_21[188 : 162] = dep_chan_data_15_21;
    assign token_in_vec_21[6] = token_15_21;
    assign in_chan_dep_vld_vec_21[7] = dep_chan_vld_18_21;
    assign in_chan_dep_data_vec_21[215 : 189] = dep_chan_data_18_21;
    assign token_in_vec_21[7] = token_18_21;
    assign in_chan_dep_vld_vec_21[8] = dep_chan_vld_24_21;
    assign in_chan_dep_data_vec_21[242 : 216] = dep_chan_data_24_21;
    assign token_in_vec_21[8] = token_24_21;
    assign dep_chan_vld_21_2 = out_chan_dep_vld_vec_21[0];
    assign dep_chan_data_21_2 = out_chan_dep_data_21;
    assign token_21_2 = token_out_vec_21[0];
    assign dep_chan_vld_21_1 = out_chan_dep_vld_vec_21[1];
    assign dep_chan_data_21_1 = out_chan_dep_data_21;
    assign token_21_1 = token_out_vec_21[1];
    assign dep_chan_vld_21_3 = out_chan_dep_vld_vec_21[2];
    assign dep_chan_data_21_3 = out_chan_dep_data_21;
    assign token_21_3 = token_out_vec_21[2];
    assign dep_chan_vld_21_6 = out_chan_dep_vld_vec_21[3];
    assign dep_chan_data_21_6 = out_chan_dep_data_21;
    assign token_21_6 = token_out_vec_21[3];
    assign dep_chan_vld_21_9 = out_chan_dep_vld_vec_21[4];
    assign dep_chan_data_21_9 = out_chan_dep_data_21;
    assign token_21_9 = token_out_vec_21[4];
    assign dep_chan_vld_21_12 = out_chan_dep_vld_vec_21[5];
    assign dep_chan_data_21_12 = out_chan_dep_data_21;
    assign token_21_12 = token_out_vec_21[5];
    assign dep_chan_vld_21_15 = out_chan_dep_vld_vec_21[6];
    assign dep_chan_data_21_15 = out_chan_dep_data_21;
    assign token_21_15 = token_out_vec_21[6];
    assign dep_chan_vld_21_18 = out_chan_dep_vld_vec_21[7];
    assign dep_chan_data_21_18 = out_chan_dep_data_21;
    assign token_21_18 = token_out_vec_21[7];
    assign dep_chan_vld_21_24 = out_chan_dep_vld_vec_21[8];
    assign dep_chan_data_21_24 = out_chan_dep_data_21;
    assign token_21_24 = token_out_vec_21[8];

    // Process: grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 22, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_22 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_22),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_22),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_22),
        .token_in_vec(token_in_vec_22),
        .dl_detect_in(dl_detect_out),
        .origin(origin[22]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_22),
        .out_chan_dep_data(out_chan_dep_data_22),
        .token_out_vec(token_out_vec_22),
        .dl_detect_out(dl_in_vec[22]));

    assign proc_22_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n);
    assign proc_22_data_PIPO_blk[0] = 1'b0;
    assign proc_22_start_FIFO_blk[0] = 1'b0;
    assign proc_22_TLF_FIFO_blk[0] = 1'b0;
    assign proc_22_input_sync_blk[0] = 1'b0;
    assign proc_22_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_22[0] = dl_detect_out ? proc_dep_vld_vec_22_reg[0] : (proc_22_data_FIFO_blk[0] | proc_22_data_PIPO_blk[0] | proc_22_start_FIFO_blk[0] | proc_22_TLF_FIFO_blk[0] | proc_22_input_sync_blk[0] | proc_22_output_sync_blk[0]);
    assign proc_22_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_22_data_PIPO_blk[1] = 1'b0;
    assign proc_22_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_full_n & grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_start & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_read);
    assign proc_22_TLF_FIFO_blk[1] = 1'b0;
    assign proc_22_input_sync_blk[1] = 1'b0;
    assign proc_22_output_sync_blk[1] = 1'b0 | (ap_done_reg_22 & grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done);
    assign proc_dep_vld_vec_22[1] = dl_detect_out ? proc_dep_vld_vec_22_reg[1] : (proc_22_data_FIFO_blk[1] | proc_22_data_PIPO_blk[1] | proc_22_start_FIFO_blk[1] | proc_22_TLF_FIFO_blk[1] | proc_22_input_sync_blk[1] | proc_22_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_22_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_22_reg <= proc_dep_vld_vec_22;
        end
    end
    assign in_chan_dep_vld_vec_22[0] = dep_chan_vld_2_22;
    assign in_chan_dep_data_vec_22[26 : 0] = dep_chan_data_2_22;
    assign token_in_vec_22[0] = token_2_22;
    assign in_chan_dep_vld_vec_22[1] = dep_chan_vld_23_22;
    assign in_chan_dep_data_vec_22[53 : 27] = dep_chan_data_23_22;
    assign token_in_vec_22[1] = token_23_22;
    assign dep_chan_vld_22_2 = out_chan_dep_vld_vec_22[0];
    assign dep_chan_data_22_2 = out_chan_dep_data_22;
    assign token_22_2 = token_out_vec_22[0];
    assign dep_chan_vld_22_23 = out_chan_dep_vld_vec_22[1];
    assign dep_chan_data_22_23 = out_chan_dep_data_22;
    assign token_22_23 = token_out_vec_22[1];

    // Process: grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 23, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_23 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_23),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_23),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_23),
        .token_in_vec(token_in_vec_23),
        .dl_detect_in(dl_detect_out),
        .origin(origin[23]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_23),
        .out_chan_dep_data(out_chan_dep_data_23),
        .token_out_vec(token_out_vec_23),
        .dl_detect_out(dl_in_vec[23]));

    assign proc_23_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n);
    assign proc_23_data_PIPO_blk[0] = 1'b0;
    assign proc_23_start_FIFO_blk[0] = 1'b0;
    assign proc_23_TLF_FIFO_blk[0] = 1'b0;
    assign proc_23_input_sync_blk[0] = 1'b0;
    assign proc_23_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_23[0] = dl_detect_out ? proc_dep_vld_vec_23_reg[0] : (proc_23_data_FIFO_blk[0] | proc_23_data_PIPO_blk[0] | proc_23_start_FIFO_blk[0] | proc_23_TLF_FIFO_blk[0] | proc_23_input_sync_blk[0] | proc_23_output_sync_blk[0]);
    assign proc_23_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.frame_cmd_blk_n);
    assign proc_23_data_PIPO_blk[1] = 1'b0;
    assign proc_23_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_idle & ~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_write);
    assign proc_23_TLF_FIFO_blk[1] = 1'b0;
    assign proc_23_input_sync_blk[1] = 1'b0;
    assign proc_23_output_sync_blk[1] = 1'b0 | (ap_done_reg_23 & grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done);
    assign proc_dep_vld_vec_23[1] = dl_detect_out ? proc_dep_vld_vec_23_reg[1] : (proc_23_data_FIFO_blk[1] | proc_23_data_PIPO_blk[1] | proc_23_start_FIFO_blk[1] | proc_23_TLF_FIFO_blk[1] | proc_23_input_sync_blk[1] | proc_23_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_23_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_23_reg <= proc_dep_vld_vec_23;
        end
    end
    assign in_chan_dep_vld_vec_23[0] = dep_chan_vld_2_23;
    assign in_chan_dep_data_vec_23[26 : 0] = dep_chan_data_2_23;
    assign token_in_vec_23[0] = token_2_23;
    assign in_chan_dep_vld_vec_23[1] = dep_chan_vld_22_23;
    assign in_chan_dep_data_vec_23[53 : 27] = dep_chan_data_22_23;
    assign token_in_vec_23[1] = token_22_23;
    assign dep_chan_vld_23_2 = out_chan_dep_vld_vec_23[0];
    assign dep_chan_data_23_2 = out_chan_dep_data_23;
    assign token_23_2 = token_out_vec_23[0];
    assign dep_chan_vld_23_22 = out_chan_dep_vld_vec_23[1];
    assign dep_chan_data_23_22 = out_chan_dep_data_23;
    assign token_23_22 = token_out_vec_23[1];

    // Process: grp_fft_manager_fu_258.fft_8_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 24, 9, 9) angle_fft_kernel_hls_deadlock_detect_unit_24 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_24),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_24),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_24),
        .token_in_vec(token_in_vec_24),
        .dl_detect_in(dl_detect_out),
        .origin(origin[24]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_24),
        .out_chan_dep_data(out_chan_dep_data_24),
        .token_out_vec(token_out_vec_24),
        .dl_detect_out(dl_in_vec[24]));

    assign proc_24_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn3_blk_n);
    assign proc_24_data_PIPO_blk[0] = 1'b0;
    assign proc_24_start_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_8_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_write);
    assign proc_24_TLF_FIFO_blk[0] = 1'b0;
    assign proc_24_input_sync_blk[0] = 1'b0;
    assign proc_24_output_sync_blk[0] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done);
    assign proc_dep_vld_vec_24[0] = dl_detect_out ? proc_dep_vld_vec_24_reg[0] : (proc_24_data_FIFO_blk[0] | proc_24_data_PIPO_blk[0] | proc_24_start_FIFO_blk[0] | proc_24_TLF_FIFO_blk[0] | proc_24_input_sync_blk[0] | proc_24_output_sync_blk[0]);
    assign proc_24_data_FIFO_blk[1] = 1'b0;
    assign proc_24_data_PIPO_blk[1] = 1'b0;
    assign proc_24_start_FIFO_blk[1] = 1'b0;
    assign proc_24_TLF_FIFO_blk[1] = 1'b0;
    assign proc_24_input_sync_blk[1] = 1'b0;
    assign proc_24_output_sync_blk[1] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done);
    assign proc_dep_vld_vec_24[1] = dl_detect_out ? proc_dep_vld_vec_24_reg[1] : (proc_24_data_FIFO_blk[1] | proc_24_data_PIPO_blk[1] | proc_24_start_FIFO_blk[1] | proc_24_TLF_FIFO_blk[1] | proc_24_input_sync_blk[1] | proc_24_output_sync_blk[1]);
    assign proc_24_data_FIFO_blk[2] = 1'b0;
    assign proc_24_data_PIPO_blk[2] = 1'b0;
    assign proc_24_start_FIFO_blk[2] = 1'b0;
    assign proc_24_TLF_FIFO_blk[2] = 1'b0;
    assign proc_24_input_sync_blk[2] = 1'b0;
    assign proc_24_output_sync_blk[2] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done);
    assign proc_dep_vld_vec_24[2] = dl_detect_out ? proc_dep_vld_vec_24_reg[2] : (proc_24_data_FIFO_blk[2] | proc_24_data_PIPO_blk[2] | proc_24_start_FIFO_blk[2] | proc_24_TLF_FIFO_blk[2] | proc_24_input_sync_blk[2] | proc_24_output_sync_blk[2]);
    assign proc_24_data_FIFO_blk[3] = 1'b0;
    assign proc_24_data_PIPO_blk[3] = 1'b0;
    assign proc_24_start_FIFO_blk[3] = 1'b0;
    assign proc_24_TLF_FIFO_blk[3] = 1'b0;
    assign proc_24_input_sync_blk[3] = 1'b0;
    assign proc_24_output_sync_blk[3] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done);
    assign proc_dep_vld_vec_24[3] = dl_detect_out ? proc_dep_vld_vec_24_reg[3] : (proc_24_data_FIFO_blk[3] | proc_24_data_PIPO_blk[3] | proc_24_start_FIFO_blk[3] | proc_24_TLF_FIFO_blk[3] | proc_24_input_sync_blk[3] | proc_24_output_sync_blk[3]);
    assign proc_24_data_FIFO_blk[4] = 1'b0;
    assign proc_24_data_PIPO_blk[4] = 1'b0;
    assign proc_24_start_FIFO_blk[4] = 1'b0;
    assign proc_24_TLF_FIFO_blk[4] = 1'b0;
    assign proc_24_input_sync_blk[4] = 1'b0;
    assign proc_24_output_sync_blk[4] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done);
    assign proc_dep_vld_vec_24[4] = dl_detect_out ? proc_dep_vld_vec_24_reg[4] : (proc_24_data_FIFO_blk[4] | proc_24_data_PIPO_blk[4] | proc_24_start_FIFO_blk[4] | proc_24_TLF_FIFO_blk[4] | proc_24_input_sync_blk[4] | proc_24_output_sync_blk[4]);
    assign proc_24_data_FIFO_blk[5] = 1'b0;
    assign proc_24_data_PIPO_blk[5] = 1'b0;
    assign proc_24_start_FIFO_blk[5] = 1'b0;
    assign proc_24_TLF_FIFO_blk[5] = 1'b0;
    assign proc_24_input_sync_blk[5] = 1'b0;
    assign proc_24_output_sync_blk[5] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done);
    assign proc_dep_vld_vec_24[5] = dl_detect_out ? proc_dep_vld_vec_24_reg[5] : (proc_24_data_FIFO_blk[5] | proc_24_data_PIPO_blk[5] | proc_24_start_FIFO_blk[5] | proc_24_TLF_FIFO_blk[5] | proc_24_input_sync_blk[5] | proc_24_output_sync_blk[5]);
    assign proc_24_data_FIFO_blk[6] = 1'b0;
    assign proc_24_data_PIPO_blk[6] = 1'b0;
    assign proc_24_start_FIFO_blk[6] = 1'b0;
    assign proc_24_TLF_FIFO_blk[6] = 1'b0;
    assign proc_24_input_sync_blk[6] = 1'b0;
    assign proc_24_output_sync_blk[6] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done);
    assign proc_dep_vld_vec_24[6] = dl_detect_out ? proc_dep_vld_vec_24_reg[6] : (proc_24_data_FIFO_blk[6] | proc_24_data_PIPO_blk[6] | proc_24_start_FIFO_blk[6] | proc_24_TLF_FIFO_blk[6] | proc_24_input_sync_blk[6] | proc_24_output_sync_blk[6]);
    assign proc_24_data_FIFO_blk[7] = 1'b0;
    assign proc_24_data_PIPO_blk[7] = 1'b0;
    assign proc_24_start_FIFO_blk[7] = 1'b0;
    assign proc_24_TLF_FIFO_blk[7] = 1'b0;
    assign proc_24_input_sync_blk[7] = 1'b0;
    assign proc_24_output_sync_blk[7] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done);
    assign proc_dep_vld_vec_24[7] = dl_detect_out ? proc_dep_vld_vec_24_reg[7] : (proc_24_data_FIFO_blk[7] | proc_24_data_PIPO_blk[7] | proc_24_start_FIFO_blk[7] | proc_24_TLF_FIFO_blk[7] | proc_24_input_sync_blk[7] | proc_24_output_sync_blk[7]);
    assign proc_24_data_FIFO_blk[8] = 1'b0;
    assign proc_24_data_PIPO_blk[8] = 1'b0;
    assign proc_24_start_FIFO_blk[8] = 1'b0;
    assign proc_24_TLF_FIFO_blk[8] = 1'b0;
    assign proc_24_input_sync_blk[8] = 1'b0;
    assign proc_24_output_sync_blk[8] = 1'b0 | (ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done);
    assign proc_dep_vld_vec_24[8] = dl_detect_out ? proc_dep_vld_vec_24_reg[8] : (proc_24_data_FIFO_blk[8] | proc_24_data_PIPO_blk[8] | proc_24_start_FIFO_blk[8] | proc_24_TLF_FIFO_blk[8] | proc_24_input_sync_blk[8] | proc_24_output_sync_blk[8]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_24_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_24_reg <= proc_dep_vld_vec_24;
        end
    end
    assign in_chan_dep_vld_vec_24[0] = dep_chan_vld_1_24;
    assign in_chan_dep_data_vec_24[26 : 0] = dep_chan_data_1_24;
    assign token_in_vec_24[0] = token_1_24;
    assign in_chan_dep_vld_vec_24[1] = dep_chan_vld_2_24;
    assign in_chan_dep_data_vec_24[53 : 27] = dep_chan_data_2_24;
    assign token_in_vec_24[1] = token_2_24;
    assign in_chan_dep_vld_vec_24[2] = dep_chan_vld_3_24;
    assign in_chan_dep_data_vec_24[80 : 54] = dep_chan_data_3_24;
    assign token_in_vec_24[2] = token_3_24;
    assign in_chan_dep_vld_vec_24[3] = dep_chan_vld_6_24;
    assign in_chan_dep_data_vec_24[107 : 81] = dep_chan_data_6_24;
    assign token_in_vec_24[3] = token_6_24;
    assign in_chan_dep_vld_vec_24[4] = dep_chan_vld_9_24;
    assign in_chan_dep_data_vec_24[134 : 108] = dep_chan_data_9_24;
    assign token_in_vec_24[4] = token_9_24;
    assign in_chan_dep_vld_vec_24[5] = dep_chan_vld_12_24;
    assign in_chan_dep_data_vec_24[161 : 135] = dep_chan_data_12_24;
    assign token_in_vec_24[5] = token_12_24;
    assign in_chan_dep_vld_vec_24[6] = dep_chan_vld_15_24;
    assign in_chan_dep_data_vec_24[188 : 162] = dep_chan_data_15_24;
    assign token_in_vec_24[6] = token_15_24;
    assign in_chan_dep_vld_vec_24[7] = dep_chan_vld_18_24;
    assign in_chan_dep_data_vec_24[215 : 189] = dep_chan_data_18_24;
    assign token_in_vec_24[7] = token_18_24;
    assign in_chan_dep_vld_vec_24[8] = dep_chan_vld_21_24;
    assign in_chan_dep_data_vec_24[242 : 216] = dep_chan_data_21_24;
    assign token_in_vec_24[8] = token_21_24;
    assign dep_chan_vld_24_2 = out_chan_dep_vld_vec_24[0];
    assign dep_chan_data_24_2 = out_chan_dep_data_24;
    assign token_24_2 = token_out_vec_24[0];
    assign dep_chan_vld_24_1 = out_chan_dep_vld_vec_24[1];
    assign dep_chan_data_24_1 = out_chan_dep_data_24;
    assign token_24_1 = token_out_vec_24[1];
    assign dep_chan_vld_24_3 = out_chan_dep_vld_vec_24[2];
    assign dep_chan_data_24_3 = out_chan_dep_data_24;
    assign token_24_3 = token_out_vec_24[2];
    assign dep_chan_vld_24_6 = out_chan_dep_vld_vec_24[3];
    assign dep_chan_data_24_6 = out_chan_dep_data_24;
    assign token_24_6 = token_out_vec_24[3];
    assign dep_chan_vld_24_9 = out_chan_dep_vld_vec_24[4];
    assign dep_chan_data_24_9 = out_chan_dep_data_24;
    assign token_24_9 = token_out_vec_24[4];
    assign dep_chan_vld_24_12 = out_chan_dep_vld_vec_24[5];
    assign dep_chan_data_24_12 = out_chan_dep_data_24;
    assign token_24_12 = token_out_vec_24[5];
    assign dep_chan_vld_24_15 = out_chan_dep_vld_vec_24[6];
    assign dep_chan_data_24_15 = out_chan_dep_data_24;
    assign token_24_15 = token_out_vec_24[6];
    assign dep_chan_vld_24_18 = out_chan_dep_vld_vec_24[7];
    assign dep_chan_data_24_18 = out_chan_dep_data_24;
    assign token_24_18 = token_out_vec_24[7];
    assign dep_chan_vld_24_21 = out_chan_dep_vld_vec_24[8];
    assign dep_chan_data_24_21 = out_chan_dep_data_24;
    assign token_24_21 = token_out_vec_24[8];

    // Process: grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 25, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_25 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_25),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_25),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_25),
        .token_in_vec(token_in_vec_25),
        .dl_detect_in(dl_detect_out),
        .origin(origin[25]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_25),
        .out_chan_dep_data(out_chan_dep_data_25),
        .token_out_vec(token_out_vec_25),
        .dl_detect_out(dl_in_vec[25]));

    assign proc_25_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n);
    assign proc_25_data_PIPO_blk[0] = 1'b0;
    assign proc_25_start_FIFO_blk[0] = 1'b0;
    assign proc_25_TLF_FIFO_blk[0] = 1'b0;
    assign proc_25_input_sync_blk[0] = 1'b0;
    assign proc_25_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_25[0] = dl_detect_out ? proc_dep_vld_vec_25_reg[0] : (proc_25_data_FIFO_blk[0] | proc_25_data_PIPO_blk[0] | proc_25_start_FIFO_blk[0] | proc_25_TLF_FIFO_blk[0] | proc_25_input_sync_blk[0] | proc_25_output_sync_blk[0]);
    assign proc_25_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n);
    assign proc_25_data_PIPO_blk[1] = 1'b0;
    assign proc_25_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_full_n & grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_start & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.real_start & (trans_in_cnt_9 == trans_out_cnt_9) & ~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_read);
    assign proc_25_TLF_FIFO_blk[1] = 1'b0;
    assign proc_25_input_sync_blk[1] = 1'b0;
    assign proc_25_output_sync_blk[1] = 1'b0 | (ap_done_reg_24 & grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done);
    assign proc_dep_vld_vec_25[1] = dl_detect_out ? proc_dep_vld_vec_25_reg[1] : (proc_25_data_FIFO_blk[1] | proc_25_data_PIPO_blk[1] | proc_25_start_FIFO_blk[1] | proc_25_TLF_FIFO_blk[1] | proc_25_input_sync_blk[1] | proc_25_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_25_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_25_reg <= proc_dep_vld_vec_25;
        end
    end
    assign in_chan_dep_vld_vec_25[0] = dep_chan_vld_2_25;
    assign in_chan_dep_data_vec_25[26 : 0] = dep_chan_data_2_25;
    assign token_in_vec_25[0] = token_2_25;
    assign in_chan_dep_vld_vec_25[1] = dep_chan_vld_26_25;
    assign in_chan_dep_data_vec_25[53 : 27] = dep_chan_data_26_25;
    assign token_in_vec_25[1] = token_26_25;
    assign dep_chan_vld_25_2 = out_chan_dep_vld_vec_25[0];
    assign dep_chan_data_25_2 = out_chan_dep_data_25;
    assign token_25_2 = token_out_vec_25[0];
    assign dep_chan_vld_25_26 = out_chan_dep_vld_vec_25[1];
    assign dep_chan_data_25_26 = out_chan_dep_data_25;
    assign token_25_26 = token_out_vec_25[1];

    // Process: grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0
    angle_fft_kernel_hls_deadlock_detect_unit #(27, 26, 2, 2) angle_fft_kernel_hls_deadlock_detect_unit_26 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_26),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_26),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_26),
        .token_in_vec(token_in_vec_26),
        .dl_detect_in(dl_detect_out),
        .origin(origin[26]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_26),
        .out_chan_dep_data(out_chan_dep_data_26),
        .token_out_vec(token_out_vec_26),
        .dl_detect_out(dl_in_vec[26]));

    assign proc_26_data_FIFO_blk[0] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n);
    assign proc_26_data_PIPO_blk[0] = 1'b0;
    assign proc_26_start_FIFO_blk[0] = 1'b0;
    assign proc_26_TLF_FIFO_blk[0] = 1'b0;
    assign proc_26_input_sync_blk[0] = 1'b0;
    assign proc_26_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_26[0] = dl_detect_out ? proc_dep_vld_vec_26_reg[0] : (proc_26_data_FIFO_blk[0] | proc_26_data_PIPO_blk[0] | proc_26_start_FIFO_blk[0] | proc_26_TLF_FIFO_blk[0] | proc_26_input_sync_blk[0] | proc_26_output_sync_blk[0]);
    assign proc_26_data_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.frame_cmd_blk_n);
    assign proc_26_data_PIPO_blk[1] = 1'b0;
    assign proc_26_start_FIFO_blk[1] = 1'b0 | (~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_idle & ~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_write);
    assign proc_26_TLF_FIFO_blk[1] = 1'b0;
    assign proc_26_input_sync_blk[1] = 1'b0;
    assign proc_26_output_sync_blk[1] = 1'b0 | (ap_done_reg_25 & grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done);
    assign proc_dep_vld_vec_26[1] = dl_detect_out ? proc_dep_vld_vec_26_reg[1] : (proc_26_data_FIFO_blk[1] | proc_26_data_PIPO_blk[1] | proc_26_start_FIFO_blk[1] | proc_26_TLF_FIFO_blk[1] | proc_26_input_sync_blk[1] | proc_26_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_26_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_26_reg <= proc_dep_vld_vec_26;
        end
    end
    assign in_chan_dep_vld_vec_26[0] = dep_chan_vld_2_26;
    assign in_chan_dep_data_vec_26[26 : 0] = dep_chan_data_2_26;
    assign token_in_vec_26[0] = token_2_26;
    assign in_chan_dep_vld_vec_26[1] = dep_chan_vld_25_26;
    assign in_chan_dep_data_vec_26[53 : 27] = dep_chan_data_25_26;
    assign token_in_vec_26[1] = token_25_26;
    assign dep_chan_vld_26_2 = out_chan_dep_vld_vec_26[0];
    assign dep_chan_data_26_2 = out_chan_dep_data_26;
    assign token_26_2 = token_out_vec_26[0];
    assign dep_chan_vld_26_25 = out_chan_dep_vld_vec_26[1];
    assign dep_chan_data_26_25 = out_chan_dep_data_26;
    assign token_26_25 = token_out_vec_26[1];


`include "angle_fft_kernel_hls_deadlock_report_unit.vh"
