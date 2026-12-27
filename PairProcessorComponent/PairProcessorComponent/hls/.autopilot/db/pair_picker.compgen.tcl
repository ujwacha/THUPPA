# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_0_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_1_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 68 \
    name up_mask \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_up_mask \
    op interface \
    ports { up_mask { I 2048 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 69 \
    name down_mask \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_down_mask \
    op interface \
    ports { down_mask { I 2048 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 70 \
    name cw_mask \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_cw_mask \
    op interface \
    ports { cw_mask { I 2048 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 71 \
    name pair_angle \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_pair_angle \
    op interface \
    ports { pair_angle_din { O 32 vector } pair_angle_full_n { I 1 bit } pair_angle_write { O 1 bit } pair_angle_num_data_valid { I 32 vector } pair_angle_fifo_cap { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 72 \
    name pair_corr \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_pair_corr \
    op interface \
    ports { pair_corr_din { O 32 vector } pair_corr_full_n { I 1 bit } pair_corr_write { O 1 bit } pair_corr_num_data_valid { I 32 vector } pair_corr_fifo_cap { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 73 \
    name pair_amp \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_pair_amp \
    op interface \
    ports { pair_amp_din { O 32 vector } pair_amp_full_n { I 1 bit } pair_amp_write { O 1 bit } pair_amp_num_data_valid { I 32 vector } pair_amp_fifo_cap { I 32 vector } } \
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


