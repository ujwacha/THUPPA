# This script segment is generated automatically by AutoPilot

set name pair_processor_kernel_mul_11ns_13ns_23_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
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
    id 17 \
    name up_powers_amp \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_amp \
    op interface \
    ports { up_powers_amp_address0 { O 11 vector } up_powers_amp_ce0 { O 1 bit } up_powers_amp_we0 { O 1 bit } up_powers_amp_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_amp'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 18 \
    name down_powers_amp \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_amp \
    op interface \
    ports { down_powers_amp_address0 { O 11 vector } down_powers_amp_ce0 { O 1 bit } down_powers_amp_we0 { O 1 bit } down_powers_amp_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_amp'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 19 \
    name down_powers_corr_4 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_corr_4 \
    op interface \
    ports { down_powers_corr_4_address0 { O 9 vector } down_powers_corr_4_ce0 { O 1 bit } down_powers_corr_4_we0 { O 1 bit } down_powers_corr_4_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 20 \
    name down_powers_corr_3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_corr_3 \
    op interface \
    ports { down_powers_corr_3_address0 { O 9 vector } down_powers_corr_3_ce0 { O 1 bit } down_powers_corr_3_we0 { O 1 bit } down_powers_corr_3_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 21 \
    name down_powers_corr_2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_corr_2 \
    op interface \
    ports { down_powers_corr_2_address0 { O 9 vector } down_powers_corr_2_ce0 { O 1 bit } down_powers_corr_2_we0 { O 1 bit } down_powers_corr_2_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 22 \
    name down_powers_corr_1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_corr_1 \
    op interface \
    ports { down_powers_corr_1_address0 { O 9 vector } down_powers_corr_1_ce0 { O 1 bit } down_powers_corr_1_we0 { O 1 bit } down_powers_corr_1_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 23 \
    name down_powers_corr \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers_corr \
    op interface \
    ports { down_powers_corr_address0 { O 9 vector } down_powers_corr_ce0 { O 1 bit } down_powers_corr_we0 { O 1 bit } down_powers_corr_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers_corr'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 24 \
    name up_powers_corr_4 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_corr_4 \
    op interface \
    ports { up_powers_corr_4_address0 { O 9 vector } up_powers_corr_4_ce0 { O 1 bit } up_powers_corr_4_we0 { O 1 bit } up_powers_corr_4_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 25 \
    name up_powers_corr_3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_corr_3 \
    op interface \
    ports { up_powers_corr_3_address0 { O 9 vector } up_powers_corr_3_ce0 { O 1 bit } up_powers_corr_3_we0 { O 1 bit } up_powers_corr_3_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 26 \
    name up_powers_corr_2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_corr_2 \
    op interface \
    ports { up_powers_corr_2_address0 { O 9 vector } up_powers_corr_2_ce0 { O 1 bit } up_powers_corr_2_we0 { O 1 bit } up_powers_corr_2_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 27 \
    name up_powers_corr_1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_corr_1 \
    op interface \
    ports { up_powers_corr_1_address0 { O 9 vector } up_powers_corr_1_ce0 { O 1 bit } up_powers_corr_1_we0 { O 1 bit } up_powers_corr_1_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 28 \
    name up_powers_corr \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers_corr \
    op interface \
    ports { up_powers_corr_address0 { O 9 vector } up_powers_corr_ce0 { O 1 bit } up_powers_corr_we0 { O 1 bit } up_powers_corr_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers_corr'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 29 \
    name up_acc \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename up_acc \
    op interface \
    ports { up_acc_address0 { O 11 vector } up_acc_ce0 { O 1 bit } up_acc_q0 { I 64 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_acc'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 30 \
    name down_acc \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename down_acc \
    op interface \
    ports { down_acc_address0 { O 11 vector } down_acc_ce0 { O 1 bit } down_acc_q0 { I 64 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_acc'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 31 \
    name up_powers \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename up_powers \
    op interface \
    ports { up_powers_address0 { O 11 vector } up_powers_ce0 { O 1 bit } up_powers_we0 { O 1 bit } up_powers_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'up_powers'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 32 \
    name cw_acc \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename cw_acc \
    op interface \
    ports { cw_acc_address0 { O 11 vector } cw_acc_ce0 { O 1 bit } cw_acc_q0 { I 64 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cw_acc'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 33 \
    name cw_powers \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename cw_powers \
    op interface \
    ports { cw_powers_address0 { O 11 vector } cw_powers_ce0 { O 1 bit } cw_powers_we0 { O 1 bit } cw_powers_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'cw_powers'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 34 \
    name down_powers \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename down_powers \
    op interface \
    ports { down_powers_address0 { O 11 vector } down_powers_ce0 { O 1 bit } down_powers_we0 { O 1 bit } down_powers_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'down_powers'"
}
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
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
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


# flow_control definition:
set InstName pair_processor_kernel_flow_control_loop_pipe_sequential_init_U
set CompName pair_processor_kernel_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix pair_processor_kernel_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


