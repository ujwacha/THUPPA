set ModuleHierarchy {[{
"Name" : "pair_processor_kernel", "RefName" : "pair_processor_kernel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2_fu_160", "RefName" : "pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_2","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","RefName" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21_fu_167", "RefName" : "pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_21","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","RefName" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22_fu_174", "RefName" : "pair_processor_kernel_Pipeline_VITIS_LOOP_14_1_VITIS_LOOP_15_22","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","RefName" : "VITIS_LOOP_14_1_VITIS_LOOP_15_2","ID" : "6","Type" : "pipeline"},]},
	{"Name" : "grp_pair_processor_kernel_Pipeline_VITIS_LOOP_103_1_fu_181", "RefName" : "pair_processor_kernel_Pipeline_VITIS_LOOP_103_1","ID" : "7","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_103_1","RefName" : "VITIS_LOOP_103_1","ID" : "8","Type" : "pipeline"},]},
	{"Name" : "grp_mask_generator_fu_203", "RefName" : "mask_generator","ID" : "9","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_45_1_fu_1125", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_45_1","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_45_1","RefName" : "VITIS_LOOP_45_1","ID" : "11","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_63_3_fu_1132", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_63_3","ID" : "12","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_63_3","RefName" : "VITIS_LOOP_63_3","ID" : "13","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_77_4_fu_1141", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_77_4","ID" : "14","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_77_4","RefName" : "VITIS_LOOP_77_4","ID" : "15","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_95_5","RefName" : "VITIS_LOOP_95_5","ID" : "16","Type" : "no"},]},
	{"Name" : "grp_mask_generator_fu_208", "RefName" : "mask_generator","ID" : "17","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_45_1_fu_1125", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_45_1","ID" : "18","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_45_1","RefName" : "VITIS_LOOP_45_1","ID" : "19","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_63_3_fu_1132", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_63_3","ID" : "20","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_63_3","RefName" : "VITIS_LOOP_63_3","ID" : "21","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_77_4_fu_1141", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_77_4","ID" : "22","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_77_4","RefName" : "VITIS_LOOP_77_4","ID" : "23","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_95_5","RefName" : "VITIS_LOOP_95_5","ID" : "24","Type" : "no"},]},
	{"Name" : "grp_mask_generator_fu_213", "RefName" : "mask_generator","ID" : "25","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_45_1_fu_1125", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_45_1","ID" : "26","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_45_1","RefName" : "VITIS_LOOP_45_1","ID" : "27","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_63_3_fu_1132", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_63_3","ID" : "28","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_63_3","RefName" : "VITIS_LOOP_63_3","ID" : "29","Type" : "pipeline"},]},
		{"Name" : "grp_mask_generator_Pipeline_VITIS_LOOP_77_4_fu_1141", "RefName" : "mask_generator_Pipeline_VITIS_LOOP_77_4","ID" : "30","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_77_4","RefName" : "VITIS_LOOP_77_4","ID" : "31","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_95_5","RefName" : "VITIS_LOOP_95_5","ID" : "32","Type" : "no"},]},
	{"Name" : "grp_pair_pipeline_fu_218", "RefName" : "pair_pipeline","ID" : "33","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "pair_picker_U0", "RefName" : "pair_picker","ID" : "34","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_163_1","RefName" : "VITIS_LOOP_163_1","ID" : "35","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_pair_picker_Pipeline_VITIS_LOOP_174_2_fu_138", "RefName" : "pair_picker_Pipeline_VITIS_LOOP_174_2","ID" : "36","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_174_2","RefName" : "VITIS_LOOP_174_2","ID" : "37","Type" : "pipeline"},]},]},]},
		{"Name" : "anglefft_chooser_U0", "RefName" : "anglefft_chooser","ID" : "38","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_anglefft_chooser_Pipeline_VITIS_LOOP_125_1_fu_52", "RefName" : "anglefft_chooser_Pipeline_VITIS_LOOP_125_1","ID" : "39","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_125_1","RefName" : "VITIS_LOOP_125_1","ID" : "40","Type" : "pipeline"},]},]},
		{"Name" : "angle_cost_processor_U0", "RefName" : "angle_cost_processor","ID" : "41","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_128_1","RefName" : "VITIS_LOOP_128_1","ID" : "42","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_151_2","RefName" : "VITIS_LOOP_151_2","ID" : "43","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_angle_cost_processor_Pipeline_VITIS_LOOP_159_3_fu_155", "RefName" : "angle_cost_processor_Pipeline_VITIS_LOOP_159_3","ID" : "44","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_159_3","RefName" : "VITIS_LOOP_159_3","ID" : "45","Type" : "pipeline"},]},]},]},]},
		{"Name" : "correlation_cost_processor_U0", "RefName" : "correlation_cost_processor","ID" : "46","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_correlation_cost_processor_Pipeline_VITIS_LOOP_202_1_fu_63", "RefName" : "correlation_cost_processor_Pipeline_VITIS_LOOP_202_1","ID" : "47","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_202_1","RefName" : "VITIS_LOOP_202_1","ID" : "48","Type" : "pipeline"},]},]},
		{"Name" : "amplitude_cost_processor_U0", "RefName" : "amplitude_cost_processor","ID" : "49","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1_fu_47", "RefName" : "amplitude_cost_processor_Pipeline_VITIS_LOOP_238_1","ID" : "50","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_238_1","RefName" : "VITIS_LOOP_238_1","ID" : "51","Type" : "pipeline"},]},]},
		{"Name" : "storeback_U0", "RefName" : "storeback","ID" : "52","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_37_1","RefName" : "VITIS_LOOP_37_1","ID" : "53","Type" : "pipeline"},]},]},]
}]}