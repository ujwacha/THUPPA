# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w32_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {pair_angle_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w32_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {pair_corr_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w32_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {pair_amp_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w64_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {cost_angle_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w64_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {cost_corr_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_fifo_w64_d16_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {cost_amp_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_start_for_angle_cost_processor_U0 BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {start_for_angle_cost_processor_U0_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_start_for_correlation_cost_processor_U0 BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {start_for_correlation_cost_processor_U0_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_start_for_amplitude_cost_processor_U0 BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {start_for_amplitude_cost_processor_U0_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_start_for_storeback_U0 BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {start_for_storeback_U0_U}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 269 \
    name up_powers_corr_0 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_corr_0 \
    op interface \
    ports { up_powers_corr_0_address0 { O 9 vector } up_powers_corr_0_ce0 { O 1 bit } up_powers_corr_0_d0 { O 32 vector } up_powers_corr_0_q0 { I 32 vector } up_powers_corr_0_we0 { O 1 bit } up_powers_corr_0_address1 { O 9 vector } up_powers_corr_0_ce1 { O 1 bit } up_powers_corr_0_d1 { O 32 vector } up_powers_corr_0_q1 { I 32 vector } up_powers_corr_0_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 270 \
    name up_powers_corr_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_corr_1 \
    op interface \
    ports { up_powers_corr_1_address0 { O 9 vector } up_powers_corr_1_ce0 { O 1 bit } up_powers_corr_1_d0 { O 32 vector } up_powers_corr_1_q0 { I 32 vector } up_powers_corr_1_we0 { O 1 bit } up_powers_corr_1_address1 { O 9 vector } up_powers_corr_1_ce1 { O 1 bit } up_powers_corr_1_d1 { O 32 vector } up_powers_corr_1_q1 { I 32 vector } up_powers_corr_1_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 271 \
    name up_powers_corr_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_corr_2 \
    op interface \
    ports { up_powers_corr_2_address0 { O 9 vector } up_powers_corr_2_ce0 { O 1 bit } up_powers_corr_2_d0 { O 32 vector } up_powers_corr_2_q0 { I 32 vector } up_powers_corr_2_we0 { O 1 bit } up_powers_corr_2_address1 { O 9 vector } up_powers_corr_2_ce1 { O 1 bit } up_powers_corr_2_d1 { O 32 vector } up_powers_corr_2_q1 { I 32 vector } up_powers_corr_2_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 272 \
    name up_powers_corr_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_corr_3 \
    op interface \
    ports { up_powers_corr_3_address0 { O 9 vector } up_powers_corr_3_ce0 { O 1 bit } up_powers_corr_3_d0 { O 32 vector } up_powers_corr_3_q0 { I 32 vector } up_powers_corr_3_we0 { O 1 bit } up_powers_corr_3_address1 { O 9 vector } up_powers_corr_3_ce1 { O 1 bit } up_powers_corr_3_d1 { O 32 vector } up_powers_corr_3_q1 { I 32 vector } up_powers_corr_3_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 273 \
    name up_powers_corr_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_corr_4 \
    op interface \
    ports { up_powers_corr_4_address0 { O 9 vector } up_powers_corr_4_ce0 { O 1 bit } up_powers_corr_4_d0 { O 32 vector } up_powers_corr_4_q0 { I 32 vector } up_powers_corr_4_we0 { O 1 bit } up_powers_corr_4_address1 { O 9 vector } up_powers_corr_4_ce1 { O 1 bit } up_powers_corr_4_d1 { O 32 vector } up_powers_corr_4_q1 { I 32 vector } up_powers_corr_4_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 274 \
    name down_powers_corr_0 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_corr_0 \
    op interface \
    ports { down_powers_corr_0_address0 { O 9 vector } down_powers_corr_0_ce0 { O 1 bit } down_powers_corr_0_d0 { O 32 vector } down_powers_corr_0_q0 { I 32 vector } down_powers_corr_0_we0 { O 1 bit } down_powers_corr_0_address1 { O 9 vector } down_powers_corr_0_ce1 { O 1 bit } down_powers_corr_0_d1 { O 32 vector } down_powers_corr_0_q1 { I 32 vector } down_powers_corr_0_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 275 \
    name down_powers_corr_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_corr_1 \
    op interface \
    ports { down_powers_corr_1_address0 { O 9 vector } down_powers_corr_1_ce0 { O 1 bit } down_powers_corr_1_d0 { O 32 vector } down_powers_corr_1_q0 { I 32 vector } down_powers_corr_1_we0 { O 1 bit } down_powers_corr_1_address1 { O 9 vector } down_powers_corr_1_ce1 { O 1 bit } down_powers_corr_1_d1 { O 32 vector } down_powers_corr_1_q1 { I 32 vector } down_powers_corr_1_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 276 \
    name down_powers_corr_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_corr_2 \
    op interface \
    ports { down_powers_corr_2_address0 { O 9 vector } down_powers_corr_2_ce0 { O 1 bit } down_powers_corr_2_d0 { O 32 vector } down_powers_corr_2_q0 { I 32 vector } down_powers_corr_2_we0 { O 1 bit } down_powers_corr_2_address1 { O 9 vector } down_powers_corr_2_ce1 { O 1 bit } down_powers_corr_2_d1 { O 32 vector } down_powers_corr_2_q1 { I 32 vector } down_powers_corr_2_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 277 \
    name down_powers_corr_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_corr_3 \
    op interface \
    ports { down_powers_corr_3_address0 { O 9 vector } down_powers_corr_3_ce0 { O 1 bit } down_powers_corr_3_d0 { O 32 vector } down_powers_corr_3_q0 { I 32 vector } down_powers_corr_3_we0 { O 1 bit } down_powers_corr_3_address1 { O 9 vector } down_powers_corr_3_ce1 { O 1 bit } down_powers_corr_3_d1 { O 32 vector } down_powers_corr_3_q1 { I 32 vector } down_powers_corr_3_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 278 \
    name down_powers_corr_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_corr_4 \
    op interface \
    ports { down_powers_corr_4_address0 { O 9 vector } down_powers_corr_4_ce0 { O 1 bit } down_powers_corr_4_d0 { O 32 vector } down_powers_corr_4_q0 { I 32 vector } down_powers_corr_4_we0 { O 1 bit } down_powers_corr_4_address1 { O 9 vector } down_powers_corr_4_ce1 { O 1 bit } down_powers_corr_4_d1 { O 32 vector } down_powers_corr_4_q1 { I 32 vector } down_powers_corr_4_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 279 \
    name up_powers_amp \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_powers_amp \
    op interface \
    ports { up_powers_amp_address0 { O 11 vector } up_powers_amp_ce0 { O 1 bit } up_powers_amp_d0 { O 32 vector } up_powers_amp_q0 { I 32 vector } up_powers_amp_we0 { O 1 bit } up_powers_amp_address1 { O 11 vector } up_powers_amp_ce1 { O 1 bit } up_powers_amp_d1 { O 32 vector } up_powers_amp_q1 { I 32 vector } up_powers_amp_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_amp'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 280 \
    name down_powers_amp \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_powers_amp \
    op interface \
    ports { down_powers_amp_address0 { O 11 vector } down_powers_amp_ce0 { O 1 bit } down_powers_amp_d0 { O 32 vector } down_powers_amp_q0 { I 32 vector } down_powers_amp_we0 { O 1 bit } down_powers_amp_address1 { O 11 vector } down_powers_amp_ce1 { O 1 bit } down_powers_amp_d1 { O 32 vector } down_powers_amp_q1 { I 32 vector } down_powers_amp_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_amp'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 281 \
    name out_u16 \
    reset_level 1 \
    sync_rst true \
    corename {} \
    metadata {  } \
    op interface \
    ports { out_u16_TDATA { O 16 vector } out_u16_TVALID { O 1 bit } out_u16_TREADY { I 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'out_u16'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 282 \
    name request_out \
    reset_level 1 \
    sync_rst true \
    corename {} \
    metadata {  } \
    op interface \
    ports { request_out_TDATA { O 64 vector } request_out_TVALID { O 1 bit } request_out_TREADY { I 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'request_out'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 283 \
    name response_in \
    reset_level 1 \
    sync_rst true \
    corename {} \
    metadata {  } \
    op interface \
    ports { response_in_TDATA { I 32 vector } response_in_TVALID { I 1 bit } response_in_TREADY { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'response_in'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 266 \
    name up_mask_pair \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_up_mask_pair \
    op interface \
    ports { up_mask_pair { I 2048 vector } up_mask_pair_ap_vld { I 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 267 \
    name down_mask_pair \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_down_mask_pair \
    op interface \
    ports { down_mask_pair { I 2048 vector } down_mask_pair_ap_vld { I 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 268 \
    name cw_mask_pair \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_cw_mask_pair \
    op interface \
    ports { cw_mask_pair { I 2048 vector } cw_mask_pair_ap_vld { I 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 284 \
    name gmem \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_gmem \
    op interface \
    ports { m_axi_gmem_0_AWVALID { O 1 bit } m_axi_gmem_0_AWREADY { I 1 bit } m_axi_gmem_0_AWADDR { O 64 vector } m_axi_gmem_0_AWID { O 1 vector } m_axi_gmem_0_AWLEN { O 32 vector } m_axi_gmem_0_AWSIZE { O 3 vector } m_axi_gmem_0_AWBURST { O 2 vector } m_axi_gmem_0_AWLOCK { O 2 vector } m_axi_gmem_0_AWCACHE { O 4 vector } m_axi_gmem_0_AWPROT { O 3 vector } m_axi_gmem_0_AWQOS { O 4 vector } m_axi_gmem_0_AWREGION { O 4 vector } m_axi_gmem_0_AWUSER { O 1 vector } m_axi_gmem_0_WVALID { O 1 bit } m_axi_gmem_0_WREADY { I 1 bit } m_axi_gmem_0_WDATA { O 32 vector } m_axi_gmem_0_WSTRB { O 4 vector } m_axi_gmem_0_WLAST { O 1 bit } m_axi_gmem_0_WID { O 1 vector } m_axi_gmem_0_WUSER { O 1 vector } m_axi_gmem_0_ARVALID { O 1 bit } m_axi_gmem_0_ARREADY { I 1 bit } m_axi_gmem_0_ARADDR { O 64 vector } m_axi_gmem_0_ARID { O 1 vector } m_axi_gmem_0_ARLEN { O 32 vector } m_axi_gmem_0_ARSIZE { O 3 vector } m_axi_gmem_0_ARBURST { O 2 vector } m_axi_gmem_0_ARLOCK { O 2 vector } m_axi_gmem_0_ARCACHE { O 4 vector } m_axi_gmem_0_ARPROT { O 3 vector } m_axi_gmem_0_ARQOS { O 4 vector } m_axi_gmem_0_ARREGION { O 4 vector } m_axi_gmem_0_ARUSER { O 1 vector } m_axi_gmem_0_RVALID { I 1 bit } m_axi_gmem_0_RREADY { O 1 bit } m_axi_gmem_0_RDATA { I 32 vector } m_axi_gmem_0_RLAST { I 1 bit } m_axi_gmem_0_RID { I 1 vector } m_axi_gmem_0_RFIFONUM { I 9 vector } m_axi_gmem_0_RUSER { I 1 vector } m_axi_gmem_0_RRESP { I 2 vector } m_axi_gmem_0_BVALID { I 1 bit } m_axi_gmem_0_BREADY { O 1 bit } m_axi_gmem_0_BRESP { I 2 vector } m_axi_gmem_0_BID { I 1 vector } m_axi_gmem_0_BUSER { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 285 \
    name mm \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mm \
    op interface \
    ports { mm { I 64 vector } mm_ap_vld { I 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


