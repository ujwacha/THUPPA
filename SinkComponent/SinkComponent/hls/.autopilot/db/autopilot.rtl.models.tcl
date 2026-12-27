set SynModuleInfo {
  {SRCNAME sink_kernel MODELNAME sink_kernel RTLNAME sink_kernel IS_TOP 1
    SUBMODULES {
      {MODELNAME sink_kernel_control_s_axi RTLNAME sink_kernel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME sink_kernel_regslice_both RTLNAME sink_kernel_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
      {MODELNAME sink_kernel_flow_control_loop_pipe RTLNAME sink_kernel_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME sink_kernel_flow_control_loop_pipe_U}
    }
  }
}
