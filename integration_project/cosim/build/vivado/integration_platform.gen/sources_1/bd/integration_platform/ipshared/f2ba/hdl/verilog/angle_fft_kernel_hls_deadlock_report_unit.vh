   
    parameter PROC_NUM = 27;
    parameter ST_IDLE = 3'b000;
    parameter ST_FILTER_FAKE = 3'b001;
    parameter ST_DL_DETECTED = 3'b010;
    parameter ST_DL_REPORT = 3'b100;
   

    reg [2:0] CS_fsm;
    reg [2:0] NS_fsm;
    reg [PROC_NUM - 1:0] dl_detect_reg;
    reg [PROC_NUM - 1:0] dl_done_reg;
    reg [PROC_NUM - 1:0] origin_reg;
    reg [PROC_NUM - 1:0] dl_in_vec_reg;
    reg [31:0] dl_keep_cnt;
    reg stop_report_path;
    reg [PROC_NUM - 1:0] reported_proc;
    integer i;
    integer fp;

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            reported_proc <= 'b0;
        end
        else if (CS_fsm == ST_DL_REPORT) begin
            reported_proc <= reported_proc | dl_in_vec;
        end
        else if (CS_fsm == ST_DL_DETECTED) begin
            reported_proc <= 'b0;
        end
    end

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            stop_report_path <= 1'b0;
        end
        else if (CS_fsm == ST_DL_REPORT && (|(dl_in_vec & reported_proc))) begin
            stop_report_path <= 1'b1;
        end
        else if (CS_fsm == ST_IDLE) begin
            stop_report_path <= 1'b0;
        end
    end

    // FSM State machine
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            CS_fsm <= ST_IDLE;
        end
        else begin
            CS_fsm <= NS_fsm;
        end
    end

    always @ (CS_fsm or dl_in_vec or dl_detect_reg or dl_done_reg or dl_in_vec or origin_reg or dl_keep_cnt) begin
        case (CS_fsm)
            ST_IDLE : begin
                if (|dl_in_vec) begin
                    NS_fsm = ST_FILTER_FAKE;
                end
                else begin
                    NS_fsm = ST_IDLE;
                end
            end
            ST_FILTER_FAKE: begin
                if (dl_keep_cnt >= 32'd1000) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                else if (dl_detect_reg != (dl_detect_reg & dl_in_vec)) begin
                    NS_fsm = ST_IDLE;
                end
                else begin
                    NS_fsm = ST_FILTER_FAKE;
                end
            end
            ST_DL_DETECTED: begin
                // has unreported deadlock cycle
                if ((dl_detect_reg != dl_done_reg) && stop_report_path == 1'b0) begin
                    NS_fsm = ST_DL_REPORT;
                end
                else begin
                    NS_fsm = ST_DL_DETECTED;
                end
            end
            ST_DL_REPORT: begin
                if (|(dl_in_vec & origin_reg)) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                // avoid report deadlock ring.
                else if (|(dl_in_vec & reported_proc)) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                else begin
                    NS_fsm = ST_DL_REPORT;
                end
            end
            default: NS_fsm = ST_IDLE;
        endcase
    end

    // dl_detect_reg record the procs that first detect deadlock
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_detect_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_IDLE) begin
                dl_detect_reg <= dl_in_vec;
            end
        end
    end

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_keep_cnt <= 32'h0;
        end
        else begin
            if (CS_fsm == ST_FILTER_FAKE && (dl_detect_reg == (dl_detect_reg & dl_in_vec))) begin
                dl_keep_cnt <= dl_keep_cnt + 32'h1;
            end
            else if (CS_fsm == ST_FILTER_FAKE && (dl_detect_reg != (dl_detect_reg & dl_in_vec))) begin
                dl_keep_cnt <= 32'h0;
            end
        end
    end

    // dl_detect_out keeps in high after deadlock detected
    assign dl_detect_out = (|dl_detect_reg) && (CS_fsm == ST_DL_DETECTED || CS_fsm == ST_DL_REPORT);

    // dl_done_reg record the cycles has been reported
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_done_reg <= 'b0;
        end
        else begin
            if ((CS_fsm == ST_DL_REPORT) && (|(dl_in_vec & dl_detect_reg) == 'b1)) begin
                dl_done_reg <= dl_done_reg | dl_in_vec;
            end
        end
    end

    // clear token once a cycle is done
    assign token_clear = (CS_fsm == ST_DL_REPORT) ? ((|(dl_in_vec & origin_reg)) ? 'b1 : 'b0) : 'b0;

    // origin_reg record the current cycle start id
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            origin_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED) begin
                origin_reg <= origin;
            end
        end
    end
   
    // origin will be valid for only one cycle
    wire [PROC_NUM*PROC_NUM - 1:0] origin_tmp;
    assign origin_tmp[PROC_NUM - 1:0] = (dl_detect_reg[0] & ~dl_done_reg[0]) ? 'b1 : 'b0;
    genvar j;
    generate
    for(j = 1;j < PROC_NUM;j = j + 1) begin: F1
        assign origin_tmp[j*PROC_NUM +: PROC_NUM] = (dl_detect_reg[j] & ~dl_done_reg[j]) ? ('b1 << j) : origin_tmp[(j - 1)*PROC_NUM +: PROC_NUM];
    end
    endgenerate
    always @ (CS_fsm or origin_tmp) begin
        if (CS_fsm == ST_DL_DETECTED) begin
            origin = origin_tmp[(PROC_NUM - 1)*PROC_NUM +: PROC_NUM];
        end
        else begin
            origin = 'b0;
        end
    end

    
    // dl_in_vec_reg record the current cycle dl_in_vec
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_in_vec_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED) begin
                dl_in_vec_reg <= origin;
            end
            else if (CS_fsm == ST_DL_REPORT) begin
                dl_in_vec_reg <= dl_in_vec;
            end
        end
    end
    
    // find_df_deadlock to report the deadlock
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            find_df_deadlock <= 1'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED && ((dl_detect_reg == dl_done_reg) || (stop_report_path == 1'b1))) begin
                find_df_deadlock <= 1'b1;
            end
            else if (CS_fsm == ST_IDLE) begin
                find_df_deadlock <= 1'b0;
            end
        end
    end
    
    // get the first valid proc index in dl vector
    function integer proc_index(input [PROC_NUM - 1:0] dl_vec);
        begin
            proc_index = 0;
            for (i = 0; i < PROC_NUM; i = i + 1) begin
                if (dl_vec[i]) begin
                    proc_index = i;
                end
            end
        end
    endfunction

    // get the proc path based on dl vector
    function [664:0] proc_path(input [PROC_NUM - 1:0] dl_vec);
        integer index;
        begin
            index = proc_index(dl_vec);
            case (index)
                0 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0";
                end
                1 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0";
                end
                2 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0";
                end
                3 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0";
                end
                4 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0";
                end
                5 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0";
                end
                6 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0";
                end
                7 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0";
                end
                8 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0";
                end
                9 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0";
                end
                10 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0";
                end
                11 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0";
                end
                12 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0";
                end
                13 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0";
                end
                14 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0";
                end
                15 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0";
                end
                16 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0";
                end
                17 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0";
                end
                18 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0";
                end
                19 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0";
                end
                20 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0";
                end
                21 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0";
                end
                22 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0";
                end
                23 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0";
                end
                24 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0";
                end
                25 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0";
                end
                26 : begin
                    proc_path = "angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0";
                end
                default : begin
                    proc_path = "unknown";
                end
            endcase
        end
    endfunction

    // print the headlines of deadlock detection
    task print_dl_head;
        begin
            $display("\n//////////////////////////////////////////////////////////////////////////////");
            $display("// ERROR!!! DEADLOCK DETECTED at %0t ns! SIMULATION WILL BE STOPPED! //", $time);
            $display("//////////////////////////////////////////////////////////////////////////////");
            fp = $fopen("deadlock_db.dat", "w");
        end
    endtask

    // print the start of a cycle
    task print_cycle_start(input reg [664:0] proc_path, input integer cycle_id);
        begin
            $display("/////////////////////////");
            $display("// Dependence cycle %0d:", cycle_id);
            $display("// (1): Process: %0s", proc_path);
            $fdisplay(fp, "Dependence_Cycle_ID %0d", cycle_id);
            $fdisplay(fp, "Dependence_Process_ID 1");
            $fdisplay(fp, "Dependence_Process_path %0s", proc_path);
        end
    endtask

    // print the end of deadlock detection
    task print_dl_end(input integer num, input integer record_time);
        begin
            $display("////////////////////////////////////////////////////////////////////////");
            $display("// Totally %0d cycles detected!", num);
            $display("////////////////////////////////////////////////////////////////////////");
            $display("// ERROR!!! DEADLOCK DETECTED at %0t ns! SIMULATION WILL BE STOPPED! //", record_time);
            $display("//////////////////////////////////////////////////////////////////////////////");
            $fdisplay(fp, "Dependence_Cycle_Number %0d", num);
            $fclose(fp);
        end
    endtask

    // print one proc component in the cycle
    task print_cycle_proc_comp(input reg [664:0] proc_path, input integer cycle_comp_id);
        begin
            $display("// (%0d): Process: %0s", cycle_comp_id, proc_path);
            $fdisplay(fp, "Dependence_Process_ID %0d", cycle_comp_id);
            $fdisplay(fp, "Dependence_Process_path %0s", proc_path);
        end
    endtask

    // print one channel component in the cycle
    task print_cycle_chan_comp(input [PROC_NUM - 1:0] dl_vec1, input [PROC_NUM - 1:0] dl_vec2);
        reg [760:0] chan_path;
        integer index1;
        integer index2;
        begin
            index1 = proc_index(dl_vec1);
            index2 = proc_index(dl_vec2);
            case (index1)
                0 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.valid_up_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_up_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.valid_splitter_U0.valid_up_blk_n) | (~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_up_blk_n)) begin
                            if (~grp_fft_manager_fu_258.valid_up_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.valid_up_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready} input_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.valid_down_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_down_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.valid_splitter_U0.valid_down_blk_n) | (~grp_fft_manager_fu_258.valid_splitter_U0.grp_valid_splitter_Pipeline_VITIS_LOOP_378_1_fu_44.valid_down_blk_n)) begin
                            if (~grp_fft_manager_fu_258.valid_down_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.valid_down_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready} input_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready & grp_fft_manager_fu_258.valid_splitter_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    endcase
                end
                1 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
                    case(index2)
                    0: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_304_2_fu_132.valid_up_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_304_2_fu_132.valid_up_blk_n)) begin
                            if (~grp_fft_manager_fu_258.valid_up_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.valid_up_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_up_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready} input_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0',");
                        end
                    end
                    4: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    5: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_2_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_2_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0',");
                        end
                    end
                    7: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    8: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_3_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_3_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0',");
                        end
                    end
                    10: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    11: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_4_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_4_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0',");
                        end
                    end
                    13: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.req_up3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_fft_controller_Pipeline_VITIS_LOOP_326_3_fu_144.req_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    14: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready} input_sync} {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready) | (ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_0 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_0 & grp_fft_manager_fu_258.fft_controller_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                2 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
                    case(index2)
                    0: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_304_2_fu_132.valid_down_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_304_2_fu_132.valid_down_blk_n)) begin
                            if (~grp_fft_manager_fu_258.valid_down_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.valid_down_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_down_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready} input_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_valid_splitter_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.valid_splitter_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_5_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_5_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0',");
                        end
                    end
                    16: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    17: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_6_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_6_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0',");
                        end
                    end
                    19: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    20: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_7_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_7_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0',");
                        end
                    end
                    22: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    23: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_8_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_full_n & grp_fft_manager_fu_258.fft_controller_1_U0.ap_start & ~grp_fft_manager_fu_258.fft_controller_1_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_8_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0',");
                        end
                    end
                    25: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.req_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_fft_controller_1_Pipeline_VITIS_LOOP_326_3_fu_144.req_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    26: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.grp_controller_store_frame_Pipeline_VITIS_LOOP_251_1_fu_59.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_controller_1_U0.grp_controller_store_frame_fu_167.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel '' info is :
// blk sig is {{angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready} input_sync} {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((grp_fft_manager_fu_258.ap_sync_fft_controller_1_U0_ap_ready & grp_fft_manager_fu_258.fft_controller_1_U0.ap_idle & ~grp_fft_manager_fu_258.ap_sync_fft_controller_U0_ap_ready) | (ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by input sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_1 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_1 & grp_fft_manager_fu_258.fft_controller_1_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    endcase
                end
                3 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_238_12_fu_512.out_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n) | (~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_238_12_fu_512.out_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0',");
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_2 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_2 & grp_fft_manager_fu_258.fft_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                4 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.req_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    5: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.grp_fft_tx_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_10 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done} output_sync}
                        if ((ap_done_reg_10 & grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_full_n & grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_start & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0',");
                        end
                    end
                    endcase
                end
                5 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_rx_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.grp_fft_rx_Pipeline_VITIS_LOOP_140_3_fu_457.out_up0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    4: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.fft_rx_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_11 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done} output_sync}
                        if ((ap_done_reg_11 & grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.fft_tx_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_U0.fft_rx_U0.ap_idle & ~grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.start_for_fft_rx_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0.fft_tx_U0',");
                        end
                    end
                    endcase
                end
                6 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_238_12_fu_512.out_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n) | (~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_238_12_fu_512.out_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_2_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_2_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_2_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_2_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0',");
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_3 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_3 & grp_fft_manager_fu_258.fft_2_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                7 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.req_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    8: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.grp_fft_tx_9_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_12 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done} output_sync}
                        if ((ap_done_reg_12 & grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_full_n & grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_start & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0',");
                        end
                    end
                    endcase
                end
                8 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.grp_fft_rx_10_Pipeline_VITIS_LOOP_140_3_fu_457.out_up1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    7: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_13 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done} output_sync}
                        if ((ap_done_reg_13 & grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_2_U0.fft_rx_10_U0.ap_idle & ~grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.start_for_fft_rx_10_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0.fft_tx_9_U0',");
                        end
                    end
                    endcase
                end
                9 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_238_12_fu_512.out_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n) | (~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_238_12_fu_512.out_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_3_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_3_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_3_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0',");
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_4 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_4 & grp_fft_manager_fu_258.fft_3_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                10 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.req_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    11: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.grp_fft_tx_11_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_14 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done} output_sync}
                        if ((ap_done_reg_14 & grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_full_n & grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_start & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0',");
                        end
                    end
                    endcase
                end
                11 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.grp_fft_rx_12_Pipeline_VITIS_LOOP_140_3_fu_457.out_up2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    10: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_15 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done} output_sync}
                        if ((ap_done_reg_15 & grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_3_U0.fft_rx_12_U0.ap_idle & ~grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.start_for_fft_rx_12_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0.fft_tx_11_U0',");
                        end
                    end
                    endcase
                end
                12 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_238_12_fu_512.out_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n) | (~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_238_12_fu_512.out_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_4_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_4_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_4_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_4_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0',");
                        end
                    end
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & grp_fft_manager_fu_258.fft_4_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                13 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.req_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    14: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.grp_fft_tx_13_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_16 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done} output_sync}
                        if ((ap_done_reg_16 & grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_full_n & grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_start & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0',");
                        end
                    end
                    endcase
                end
                14 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0'
                    case(index2)
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.grp_fft_rx_14_Pipeline_VITIS_LOOP_140_3_fu_457.out_up3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_up3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_up3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_up3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    13: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_17 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done} output_sync}
                        if ((ap_done_reg_17 & grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_4_U0.fft_rx_14_U0.ap_idle & ~grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.start_for_fft_rx_14_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0.fft_tx_13_U0',");
                        end
                    end
                    endcase
                end
                15 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n) | (~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_5_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_5_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_5_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_5_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0',");
                        end
                    end
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_6 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_6 & grp_fft_manager_fu_258.fft_5_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                16 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    17: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.grp_fft_tx_15_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_18 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done} output_sync}
                        if ((ap_done_reg_18 & grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_full_n & grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_start & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0',");
                        end
                    end
                    endcase
                end
                17 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.grp_fft_rx_16_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn0_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn0_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn0_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn0_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    16: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_19 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done} output_sync}
                        if ((ap_done_reg_19 & grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_5_U0.fft_rx_16_U0.ap_idle & ~grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.start_for_fft_rx_16_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0.fft_tx_15_U0',");
                        end
                    end
                    endcase
                end
                18 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n) | (~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_6_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_6_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_6_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_6_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0',");
                        end
                    end
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & grp_fft_manager_fu_258.fft_6_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                19 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    20: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.grp_fft_tx_17_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_20 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done} output_sync}
                        if ((ap_done_reg_20 & grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_full_n & grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_start & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0',");
                        end
                    end
                    endcase
                end
                20 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.grp_fft_rx_18_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn1_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    19: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_21 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done} output_sync}
                        if ((ap_done_reg_21 & grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_6_U0.fft_rx_18_U0.ap_idle & ~grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.start_for_fft_rx_18_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0.fft_tx_17_U0',");
                        end
                    end
                    endcase
                end
                21 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n) | (~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_7_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_7_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_7_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_7_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0',");
                        end
                    end
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    24: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & grp_fft_manager_fu_258.fft_7_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'");
                        end
                    end
                    endcase
                end
                22 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    23: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.grp_fft_tx_19_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_22 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done} output_sync}
                        if ((ap_done_reg_22 & grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_full_n & grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_start & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0',");
                        end
                    end
                    endcase
                end
                23 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.grp_fft_rx_20_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn2_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    22: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_23 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done} output_sync}
                        if ((ap_done_reg_23 & grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_7_U0.fft_rx_20_U0.ap_idle & ~grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.start_for_fft_rx_20_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0.fft_tx_19_U0',");
                        end
                    end
                    endcase
                end
                24 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n) | (~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_238_12_fu_512.out_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_8_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_8_U0.ap_idle & ~grp_fft_manager_fu_258.start_for_fft_8_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.start_for_fft_8_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0',");
                        end
                    end
                    1: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_controller_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_controller_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_U0'");
                        end
                    end
                    3: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_U0'");
                        end
                    end
                    6: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_2_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_2_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_2_U0'");
                        end
                    end
                    9: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_3_U0'");
                        end
                    end
                    12: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_4_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_4_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_4_U0'");
                        end
                    end
                    15: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_5_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_5_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_5_U0'");
                        end
                    end
                    18: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_6_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_6_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_6_U0'");
                        end
                    end
                    21: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_7_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & grp_fft_manager_fu_258.fft_8_U0.ap_done & ~grp_fft_manager_fu_258.fft_7_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_7_U0'");
                        end
                    end
                    endcase
                end
                25 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.req_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.req_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.req_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.req_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    26: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.frame_cmd_blk_n data_FIFO} {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.frame_cmd_blk_n) | (~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.grp_fft_tx_21_Pipeline_VITIS_LOOP_39_1_fu_36.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_24 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done} output_sync}
                        if ((ap_done_reg_24 & grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_full_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_start & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.real_start & (trans_in_cnt_9 == trans_out_cnt_9) & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_read} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_full_n & grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_start & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.real_start & (trans_in_cnt_9 == trans_out_cnt_9) & ~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0',");
                        end
                    end
                    endcase
                end
                26 : begin // for proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0'
                    case(index2)
                    2: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.grp_fft_rx_22_Pipeline_VITIS_LOOP_140_3_fu_457.out_dn3_blk_n)) begin
                            if (~grp_fft_manager_fu_258.out_dn3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.out_dn3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_controller_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.out_dn3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    25: begin //  for dep proc 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' info is :
// blk sig is {~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.frame_cmd_blk_n data_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.frame_cmd_blk_n)) begin
                            if (~grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U' read by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'");
                                $fdisplay(fp, "Dependence_Channel_path angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.frame_cmd_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel '' info is :
// blk sig is {{ap_done_reg_25 & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done} output_sync}
                        if ((ap_done_reg_25 & grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_done & ~grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0'");
                        end
// for dep channel 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U' info is :
// blk sig is {{~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_empty_n & angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_idle & ~angle_fft_kernel_angle_fft_kernel_inst.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_write} start_FIFO}
                        if ((~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_empty_n & grp_fft_manager_fu_258.fft_8_U0.fft_rx_22_U0.ap_idle & ~grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.start_for_fft_rx_22_U0_U' written by process 'angle_fft_kernel_angle_fft_kernel.grp_fft_manager_fu_258.fft_8_U0.fft_tx_21_U0',");
                        end
                    end
                    endcase
                end
            endcase
        end
    endtask

    // report
    initial begin : report_deadlock
        integer cycle_id;
        integer cycle_comp_id;
        integer record_time;
        wait (dl_reset == 1);
        cycle_id = 1;
        record_time = 0;
        while (1) begin
            @ (negedge dl_clock);
            case (CS_fsm)
                ST_DL_DETECTED: begin
                    cycle_comp_id = 2;
                    if (dl_detect_reg != dl_done_reg && stop_report_path == 1'b0) begin
                        if (dl_done_reg == 'b0) begin
                            print_dl_head;
                            record_time = $time;
                        end
                        print_cycle_start(proc_path(origin), cycle_id);
                        cycle_id = cycle_id + 1;
                    end
                    else begin
                        print_dl_end((cycle_id - 1),record_time);
                        @(negedge dl_clock);
                        @(negedge dl_clock);
                        $finish;
                    end
                end
                ST_DL_REPORT: begin
                    if ((|(dl_in_vec)) & ~(|(dl_in_vec & origin_reg)) & ~(|(reported_proc & dl_in_vec))) begin
                        print_cycle_chan_comp(dl_in_vec_reg, dl_in_vec);
                        print_cycle_proc_comp(proc_path(dl_in_vec), cycle_comp_id);
                        cycle_comp_id = cycle_comp_id + 1;
                    end
                    else begin
                        print_cycle_chan_comp(dl_in_vec_reg, dl_in_vec);
                    end
                end
            endcase
        end
    end
 
