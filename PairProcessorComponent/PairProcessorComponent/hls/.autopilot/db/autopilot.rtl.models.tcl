set SynModuleInfo {
  {SRCNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2 MODELNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2 RTLNAME pair_processor_kernel_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2
    SUBMODULES {
      {MODELNAME pair_processor_kernel_mul_16s_16s_32_1_1 RTLNAME pair_processor_kernel_mul_16s_16s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_mac_muladd_16s_16s_32s_32_4_1 RTLNAME pair_processor_kernel_mac_muladd_16s_16s_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME pair_processor_kernel_flow_control_loop_pipe_sequential_init RTLNAME pair_processor_kernel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME pair_processor_kernel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21 MODELNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21 RTLNAME pair_processor_kernel_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21}
  {SRCNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22 MODELNAME pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22 RTLNAME pair_processor_kernel_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22}
  {SRCNAME pair_processor_kernel_Pipeline_VITIS_LOOP_103_1 MODELNAME pair_processor_kernel_Pipeline_VITIS_LOOP_103_1 RTLNAME pair_processor_kernel_pair_processor_kernel_Pipeline_VITIS_LOOP_103_1
    SUBMODULES {
      {MODELNAME pair_processor_kernel_mul_11ns_13ns_23_1_1 RTLNAME pair_processor_kernel_mul_11ns_13ns_23_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME mask_generator_Pipeline_VITIS_LOOP_45_1 MODELNAME mask_generator_Pipeline_VITIS_LOOP_45_1 RTLNAME pair_processor_kernel_mask_generator_Pipeline_VITIS_LOOP_45_1}
  {SRCNAME mask_generator_Pipeline_VITIS_LOOP_63_3 MODELNAME mask_generator_Pipeline_VITIS_LOOP_63_3 RTLNAME pair_processor_kernel_mask_generator_Pipeline_VITIS_LOOP_63_3
    SUBMODULES {
      {MODELNAME pair_processor_kernel_udiv_39ns_34ns_7_21_1 RTLNAME pair_processor_kernel_udiv_39ns_34ns_7_21_1 BINDTYPE op TYPE udiv IMPL vivado_divider LATENCY 20 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME mask_generator_Pipeline_VITIS_LOOP_77_4 MODELNAME mask_generator_Pipeline_VITIS_LOOP_77_4 RTLNAME pair_processor_kernel_mask_generator_Pipeline_VITIS_LOOP_77_4}
  {SRCNAME mask_generator MODELNAME mask_generator RTLNAME pair_processor_kernel_mask_generator
    SUBMODULES {
      {MODELNAME pair_processor_kernel_mul_64ns_34ns_98_2_1 RTLNAME pair_processor_kernel_mul_64ns_34ns_98_2_1 BINDTYPE op TYPE mul IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_mul_98ns_100ns_170_5_1 RTLNAME pair_processor_kernel_mul_98ns_100ns_170_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_bitset_2048ns_2048ns_11ns_1s_2048_1_1 RTLNAME pair_processor_kernel_bitset_2048ns_2048ns_11ns_1s_2048_1_1 BINDTYPE op TYPE bitset IMPL auto}
      {MODELNAME pair_processor_kernel_mask_generator_counts_RAM_AUTO_1R1W RTLNAME pair_processor_kernel_mask_generator_counts_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pair_picker_Pipeline_VITIS_LOOP_174_2 MODELNAME pair_picker_Pipeline_VITIS_LOOP_174_2 RTLNAME pair_processor_kernel_pair_picker_Pipeline_VITIS_LOOP_174_2
    SUBMODULES {
      {MODELNAME pair_processor_kernel_bitselect_1ns_2048ns_11ns_1_1_1 RTLNAME pair_processor_kernel_bitselect_1ns_2048ns_11ns_1_1_1 BINDTYPE op TYPE bitselect IMPL auto}
    }
  }
  {SRCNAME pair_picker MODELNAME pair_picker RTLNAME pair_processor_kernel_pair_picker
    SUBMODULES {
      {MODELNAME pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_0_ROM_AUTO_1R RTLNAME pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_1_ROM_AUTO_1R RTLNAME pair_processor_kernel_pair_picker_p_ZL25kDopplerDiagonalFirstCell_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME anglefft_chooser_Pipeline_VITIS_LOOP_125_1 MODELNAME anglefft_chooser_Pipeline_VITIS_LOOP_125_1 RTLNAME pair_processor_kernel_anglefft_chooser_Pipeline_VITIS_LOOP_125_1}
  {SRCNAME anglefft_chooser MODELNAME anglefft_chooser RTLNAME pair_processor_kernel_anglefft_chooser}
  {SRCNAME angle_cost_processor_Pipeline_VITIS_LOOP_159_3 MODELNAME angle_cost_processor_Pipeline_VITIS_LOOP_159_3 RTLNAME pair_processor_kernel_angle_cost_processor_Pipeline_VITIS_LOOP_159_3
    SUBMODULES {
      {MODELNAME pair_processor_kernel_fmul_32ns_32ns_32_1_primitive_dsp_1 RTLNAME pair_processor_kernel_fmul_32ns_32ns_32_1_primitive_dsp_1 BINDTYPE op TYPE fmul IMPL primitivedsp LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_fdiv_32ns_32ns_32_11_no_dsp_1 RTLNAME pair_processor_kernel_fdiv_32ns_32ns_32_11_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 10 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_uitofp_32s_32_3_no_dsp_1 RTLNAME pair_processor_kernel_uitofp_32s_32_3_no_dsp_1 BINDTYPE op TYPE uitofp IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME pair_processor_kernel_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_fsqrt_32ns_32ns_32_15_no_dsp_1 RTLNAME pair_processor_kernel_fsqrt_32ns_32ns_32_15_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 14 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_fmadd_32ns_32ns_32ns_32ns_32_2_primitive_dsp_1 RTLNAME pair_processor_kernel_fmadd_32ns_32ns_32ns_32ns_32_2_primitive_dsp_1 BINDTYPE op TYPE fmadd IMPL primitivedsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_bitselect_1ns_128ns_7ns_1_1_1 RTLNAME pair_processor_kernel_bitselect_1ns_128ns_7ns_1_1_1 BINDTYPE op TYPE bitselect IMPL auto}
    }
  }
  {SRCNAME angle_cost_processor MODELNAME angle_cost_processor RTLNAME pair_processor_kernel_angle_cost_processor
    SUBMODULES {
      {MODELNAME pair_processor_kernel_fsub_32ns_32ns_32_1_primitive_dsp_1 RTLNAME pair_processor_kernel_fsub_32ns_32ns_32_1_primitive_dsp_1 BINDTYPE op TYPE fsub IMPL primitivedsp LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME correlation_cost_processor_Pipeline_VITIS_LOOP_202_1 MODELNAME correlation_cost_processor_Pipeline_VITIS_LOOP_202_1 RTLNAME pair_processor_kernel_correlation_cost_processor_Pipeline_VITIS_LOOP_202_1
    SUBMODULES {
      {MODELNAME pair_processor_kernel_uitofp_32ns_32_3_no_dsp_1 RTLNAME pair_processor_kernel_uitofp_32ns_32_3_no_dsp_1 BINDTYPE op TYPE uitofp IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_mul_32ns_34ns_65_2_1 RTLNAME pair_processor_kernel_mul_32ns_34ns_65_2_1 BINDTYPE op TYPE mul IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_urem_16ns_4ns_3_8_1 RTLNAME pair_processor_kernel_urem_16ns_4ns_3_8_1 BINDTYPE op TYPE urem IMPL vivado_divider LATENCY 7 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_mul_16ns_18ns_33_1_1 RTLNAME pair_processor_kernel_mul_16ns_18ns_33_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_mul_17ns_19ns_35_1_1 RTLNAME pair_processor_kernel_mul_17ns_19ns_35_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_sparsemux_11_3_32_1_1 RTLNAME pair_processor_kernel_sparsemux_11_3_32_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME correlation_cost_processor MODELNAME correlation_cost_processor RTLNAME pair_processor_kernel_correlation_cost_processor}
  {SRCNAME amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1 MODELNAME amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1 RTLNAME pair_processor_kernel_amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1
    SUBMODULES {
      {MODELNAME pair_processor_kernel_fadd_32ns_32ns_32_1_primitive_dsp_1 RTLNAME pair_processor_kernel_fadd_32ns_32ns_32_1_primitive_dsp_1 BINDTYPE op TYPE fadd IMPL primitivedsp LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME amplitude_cost_processor MODELNAME amplitude_cost_processor RTLNAME pair_processor_kernel_amplitude_cost_processor}
  {SRCNAME storeback MODELNAME storeback RTLNAME pair_processor_kernel_storeback
    SUBMODULES {
      {MODELNAME pair_processor_kernel_fptrunc_64ns_32_1_no_dsp_1 RTLNAME pair_processor_kernel_fptrunc_64ns_32_1_no_dsp_1 BINDTYPE op TYPE fptrunc IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_fpext_32ns_64_1_no_dsp_1 RTLNAME pair_processor_kernel_fpext_32ns_64_1_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_dadd_64ns_64ns_64_5_no_dsp_1 RTLNAME pair_processor_kernel_dadd_64ns_64ns_64_5_no_dsp_1 BINDTYPE op TYPE dadd IMPL fabric LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_dmul_64ns_64ns_64_4_med_dsp_1 RTLNAME pair_processor_kernel_dmul_64ns_64ns_64_4_med_dsp_1 BINDTYPE op TYPE dmul IMPL meddsp LATENCY 3 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pair_pipeline MODELNAME pair_pipeline RTLNAME pair_processor_kernel_pair_pipeline
    SUBMODULES {
      {MODELNAME pair_processor_kernel_fifo_w32_d16_S RTLNAME pair_processor_kernel_fifo_w32_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME pair_angle_U}
      {MODELNAME pair_processor_kernel_fifo_w32_d16_S RTLNAME pair_processor_kernel_fifo_w32_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME pair_corr_U}
      {MODELNAME pair_processor_kernel_fifo_w32_d16_S RTLNAME pair_processor_kernel_fifo_w32_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME pair_amp_U}
      {MODELNAME pair_processor_kernel_fifo_w64_d16_S RTLNAME pair_processor_kernel_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME cost_angle_U}
      {MODELNAME pair_processor_kernel_fifo_w64_d16_S RTLNAME pair_processor_kernel_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME cost_corr_U}
      {MODELNAME pair_processor_kernel_fifo_w64_d16_S RTLNAME pair_processor_kernel_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME cost_amp_U}
      {MODELNAME pair_processor_kernel_start_for_angle_cost_processor_U0 RTLNAME pair_processor_kernel_start_for_angle_cost_processor_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_angle_cost_processor_U0_U}
      {MODELNAME pair_processor_kernel_start_for_correlation_cost_processor_U0 RTLNAME pair_processor_kernel_start_for_correlation_cost_processor_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_correlation_cost_processor_U0_U}
      {MODELNAME pair_processor_kernel_start_for_amplitude_cost_processor_U0 RTLNAME pair_processor_kernel_start_for_amplitude_cost_processor_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_amplitude_cost_processor_U0_U}
      {MODELNAME pair_processor_kernel_start_for_storeback_U0 RTLNAME pair_processor_kernel_start_for_storeback_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_storeback_U0_U}
    }
  }
  {SRCNAME pair_processor_kernel MODELNAME pair_processor_kernel RTLNAME pair_processor_kernel IS_TOP 1
    SUBMODULES {
      {MODELNAME pair_processor_kernel_up_acc_RAM_AUTO_1R1W RTLNAME pair_processor_kernel_up_acc_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_up_powers_RAM_AUTO_1R1W RTLNAME pair_processor_kernel_up_powers_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_up_powers_corr_RAM_AUTO_1R1W RTLNAME pair_processor_kernel_up_powers_corr_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME pair_processor_kernel_gmem_m_axi RTLNAME pair_processor_kernel_gmem_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME pair_processor_kernel_control_s_axi RTLNAME pair_processor_kernel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME pair_processor_kernel_regslice_both RTLNAME pair_processor_kernel_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
}
