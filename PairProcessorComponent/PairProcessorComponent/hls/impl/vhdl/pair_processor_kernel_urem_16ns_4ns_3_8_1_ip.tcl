create_ip -name div_gen -version 5.1 -vendor xilinx.com -library ip -module_name pair_processor_kernel_urem_16ns_4ns_3_8_1_ip
set_property -dict [list CONFIG.dividend_and_quotient_width 16 \
                          CONFIG.divisor_width 4 \
                          CONFIG.operand_sign  {Unsigned} \
                          CONFIG.latency_configuration {Manual} \
                          CONFIG.latency 7 \
                          CONFIG.ACLKEN {true}] [get_ips pair_processor_kernel_urem_16ns_4ns_3_8_1_ip] -quiet
generate_target {simulation synthesis} [get_files pair_processor_kernel_urem_16ns_4ns_3_8_1_ip.xci]
