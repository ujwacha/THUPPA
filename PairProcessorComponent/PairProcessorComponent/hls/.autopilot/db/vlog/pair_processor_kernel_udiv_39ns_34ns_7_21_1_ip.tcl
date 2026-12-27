create_ip -name div_gen -version 5.1 -vendor xilinx.com -library ip -module_name pair_processor_kernel_udiv_39ns_34ns_7_21_1_ip
set_property -dict [list CONFIG.dividend_and_quotient_width 39 \
                          CONFIG.divisor_width 34 \
                          CONFIG.operand_sign  {Unsigned} \
                          CONFIG.latency_configuration {Manual} \
                          CONFIG.latency 20 \
                          CONFIG.ACLKEN {true}] [get_ips pair_processor_kernel_udiv_39ns_34ns_7_21_1_ip] -quiet
generate_target {simulation synthesis} [get_files pair_processor_kernel_udiv_39ns_34ns_7_21_1_ip.xci]
