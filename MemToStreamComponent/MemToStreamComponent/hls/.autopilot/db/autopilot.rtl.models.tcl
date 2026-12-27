set SynModuleInfo {
  {SRCNAME mem_to_stream_kernel MODELNAME mem_to_stream_kernel RTLNAME mem_to_stream_kernel IS_TOP 1
    SUBMODULES {
      {MODELNAME mem_to_stream_kernel_gmem_m_axi RTLNAME mem_to_stream_kernel_gmem_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME mem_to_stream_kernel_control_s_axi RTLNAME mem_to_stream_kernel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME mem_to_stream_kernel_regslice_both RTLNAME mem_to_stream_kernel_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
      {MODELNAME mem_to_stream_kernel_flow_control_loop_pipe RTLNAME mem_to_stream_kernel_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME mem_to_stream_kernel_flow_control_loop_pipe_U}
    }
  }
}
