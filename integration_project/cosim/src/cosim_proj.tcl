# =============================================================================
# THUPPA integration_platform VSS co-simulation project script
#
# Import the pre-built VSS archive into a standalone Vivado simulation project
# (first run only), generate the RTL wrapper for the VSS block design, attach
# the SystemVerilog testbench and AXI BFMs, and run XSIM.
#
# On later runs the existing project is reopened and reused, so switching
# between smoke mode and full-frame mode does not rebuild the imported design.
# Delete build/ (or run "make clean") to force a fresh VSS import.
#
# Optional environment variables (the Makefile exports these):
#   COSIM_VSS_FILE            path to integration_platform.vss
#   COSIM_PART                target part (default xcve2802-vsvh1760-2MP-e-S)
#   COSIM_FULL                "0" = smoke (default), non-zero = pass plusarg FULL
#   COSIM_INPUT_HEX           path to mem_input.hex (made absolute for XSIM)
#   COSIM_OUT_DIR             directory for pair_out.hex, angle_out.hex,
#                             timings.txt (made absolute for XSIM)
#   COSIM_MAX_CYCLES          full-mode timeout in 300 MHz cycles
#   COSIM_XSIM_EXTRA_OPTIONS  optional extra raw xsim options
# =============================================================================

namespace eval _tcl {
  proc get_script_folder {} {
    set script_path [file normalize [info script]]
    return [file dirname $script_path]
  }
}

proc env_or_default {name default} {
  if {[info exists ::env($name)] && $::env($name) ne ""} {
    return $::env($name)
  }
  return $default
}

set script_folder [_tcl::get_script_folder]
set src_dir       $script_folder
set cosim_dir     [file dirname $src_dir]
set build_dir     [file normalize [file join $cosim_dir build]]
set proj_dir      [file normalize [file join $build_dir vivado]]
set proj_name     "integration_platform"
set proj_file     [file join $proj_dir "${proj_name}.xpr"]
set bd_file       [file join $proj_dir "${proj_name}.srcs" sources_1 bd $proj_name "${proj_name}.bd"]
set wrapper_file  [file join $proj_dir "${proj_name}.gen" sources_1 bd $proj_name hdl "${proj_name}_wrapper.v"]

set default_vss [file normalize [file join $cosim_dir .. build hw hw_link integration_platform_vss integration_platform.vss]]
set vss_file    [file normalize [env_or_default COSIM_VSS_FILE $default_vss]]
set part        [env_or_default COSIM_PART "xcve2802-vsvh1760-2MP-e-S"]
set nocattrs_file [file normalize [env_or_default COSIM_NOCATTRS_FILE [file join $cosim_dir data nocattrs.dat]]]

if {![file exists $vss_file]} {
  puts "ERROR: VSS archive not found: $vss_file"
  puts "ERROR: Build the VSS first or set COSIM_VSS_FILE."
  exit 1
}

# The noc_nsu_sim model opens "nocattrs.dat" relative to the XSIM run
# directory at time 0. The VSS archive exported by Vitis does not contain this
# NoC side file, so provide it from data/ and add it to sim_1 as a simulation
# data file. Vivado's launch_simulation exports sim_1 data files into the run
# directory *after* any run-directory regeneration (for example, the first-run
# IP simulation-model selection), so it survives that delete/recreate step.
if {![file exists $nocattrs_file]} {
  puts "ERROR: NoC side file not found: $nocattrs_file"
  puts "ERROR: Set COSIM_NOCATTRS_FILE or restore data/nocattrs.dat."
  exit 1
}
set nocattrs_sim_file $nocattrs_file
if {[file tail $nocattrs_file] ne "nocattrs.dat"} {
  # XSIM opens the literal name nocattrs.dat; stage overrides under that name.
  file mkdir $build_dir
  set nocattrs_sim_file [file join $build_dir nocattrs.dat]
  file copy -force $nocattrs_file $nocattrs_sim_file
}

# -----------------------------------------------------------------------------
# Build the simulation project once, or reopen the existing project.
# -----------------------------------------------------------------------------
if {![file exists $proj_file]} {
  puts "INFO: Creating Vivado simulation project $proj_name in $proj_dir"
  file mkdir $proj_dir
  create_project -f $proj_name $proj_dir -part $part

  puts "INFO: Importing VSS archive $vss_file"
  vitis::import_vss $vss_file

  puts "INFO: Opening and validating VSS block design"
  open_bd_design $bd_file
  validate_bd_design
  save_bd_design
  current_bd_design [get_bd_designs $proj_name]

  puts "INFO: Generating RTL wrapper for the VSS block design"
  make_wrapper -files [get_files $bd_file] -top
  if {![file exists $wrapper_file]} {
    puts "ERROR: Wrapper was not generated at expected path: $wrapper_file"
    exit 1
  }
  add_files -norecurse $wrapper_file
  update_compile_order -fileset sources_1
} else {
  puts "INFO: Reusing existing Vivado simulation project $proj_file"
  open_project $proj_file
}

# -----------------------------------------------------------------------------
# Attach SystemVerilog sources to sim_1. Existing files are detected by their
# basename among the current sim_1 SystemVerilog sources, so re-runs are
# idempotent while newly added src/*.sv files are picked up automatically.
# -----------------------------------------------------------------------------
set sim_sv_tails {}
foreach existing_file [get_files -quiet -of_objects [get_filesets sim_1] *.sv] {
  lappend sim_sv_tails [file tail $existing_file]
}
foreach sv_file [lsort [glob -nocomplain -directory $src_dir *.sv]] {
  if {[lsearch -exact $sim_sv_tails [file tail $sv_file]] < 0} {
    puts "INFO: Adding $sv_file to sim_1"
    add_files -fileset sim_1 -norecurse $sv_file
  }
}
# Attach nocattrs.dat to sim_1 as a simulation data file so launch_simulation
# exports it into the XSIM run directory on every launch.
set nocattrs_sim_objs [get_files -all -quiet -of_objects [get_filesets sim_1] -filter "FILE_TYPE == \"Data Files\"" nocattrs.dat]
if {[llength $nocattrs_sim_objs] == 0} {
  puts "INFO: Adding $nocattrs_sim_file to sim_1"
  add_files -fileset sim_1 -norecurse $nocattrs_sim_file
  set nocattrs_sim_objs [get_files -all -quiet -of_objects [get_filesets sim_1] nocattrs.dat]
} elseif {[file normalize [lindex $nocattrs_sim_objs 0]] ne [file normalize $nocattrs_sim_file]} {
  puts "INFO: Replacing sim_1 nocattrs.dat with $nocattrs_sim_file"
  remove_files -fileset sim_1 $nocattrs_sim_objs
  add_files -fileset sim_1 -norecurse $nocattrs_sim_file
  set nocattrs_sim_objs [get_files -all -quiet -of_objects [get_filesets sim_1] nocattrs.dat]
}
if {[llength $nocattrs_sim_objs] == 0} {
  puts "ERROR: Failed to attach nocattrs.dat to sim_1"
  exit 1
}
set_property USED_IN simulation $nocattrs_sim_objs

set_property top tb_top [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

# -----------------------------------------------------------------------------
# Resolve plusarg values. XSIM runs inside the simulation run directory, so
# every file path handed to the testbench must be absolute.
# -----------------------------------------------------------------------------
set full_mode  [env_or_default COSIM_FULL "0"]
set input_hex  [env_or_default COSIM_INPUT_HEX [file join $cosim_dir data mem_input.hex]]
set out_dir    [env_or_default COSIM_OUT_DIR   [file join $cosim_dir out]]
set max_cycles [env_or_default COSIM_MAX_CYCLES "20000000"]

if {[file pathtype $input_hex] ne "absolute"} {
  set input_hex [file normalize [file join [pwd] $input_hex]]
}
if {[file pathtype $out_dir] ne "absolute"} {
  set out_dir [file normalize [file join [pwd] $out_dir]]
}
file mkdir $out_dir

if {$full_mode ne "0"} {
  set mode_str "FULL"
} else {
  set mode_str "SMOKE"
}

set xsim_opts {}
if {$full_mode ne "0"} {
  lappend xsim_opts -testplusarg FULL
}
lappend xsim_opts \
  -testplusarg "COSIM_INPUT_HEX=$input_hex" \
  -testplusarg "COSIM_OUT_DIR=$out_dir" \
  -testplusarg "COSIM_MAX_CYCLES=$max_cycles"

set extra_opts [env_or_default COSIM_XSIM_EXTRA_OPTIONS ""]
if {$extra_opts ne ""} {
  foreach opt $extra_opts {
    lappend xsim_opts $opt
  }
}

# -----------------------------------------------------------------------------
# Configure and launch XSIM. Runtime 0us keeps the simulator open for the
# "run all" command below; the testbench calls $finish when it completes.
# -----------------------------------------------------------------------------
set sim_fs [get_filesets sim_1]
set_property target_simulator XSim [current_project]
set_property -name {xsim.simulate.runtime} -value {0us} -objects $sim_fs
set_property -name {xsim.simulate.xsim.more_options} -value $xsim_opts -objects $sim_fs

puts "INFO: Simulation mode: $mode_str"
puts "INFO: XSIM more_options: $xsim_opts"
if {$full_mode ne "0"} {
  puts "INFO: COSIM_INPUT_HEX  = $input_hex"
  puts "INFO: COSIM_OUT_DIR    = $out_dir"
  puts "INFO: COSIM_MAX_CYCLES = $max_cycles"
}

launch_simulation
run all
puts "INFO: Co-simulation finished."
