# Simulate the drive controller in XSim. From the project folder:
#   & 'C:\Xilinx\Vivado\2023.1\bin\vivado.bat' -mode batch -source run_rover_sim.tcl
proc run_sim_tool {program args} {
    set command [auto_execok $program]
    if {[llength $command] == 0 && [info exists ::env(XILINX_VIVADO)]} {
        set command [auto_execok [file join $::env(XILINX_VIVADO) bin $program]]
    }
    if {[llength $command] == 0} {
        error "Cannot find $program. Use the Vivado batch command shown at the top of this file."
    }
    puts "Running $program"
    flush stdout
    exec {*}$command {*}$args >@ stdout 2>@ stderr
}

set source_dir [file dirname [file normalize [info script]]]
set sources [list [file join $source_dir drive_control.vhd] [file join $source_dir drive_control_tb.vhd]]
set run_dir [file join $source_dir build_rover rtl_sim "run-[clock milliseconds]-[pid]"]
file mkdir $run_dir
puts "Drive simulation output directory $run_dir"

set starting_dir [pwd]
cd $run_dir
set failed [catch {
    set wave_commands [open capture_waveforms.tcl w]
    puts $wave_commands {log_wave -r /
run all
quit}
    close $wave_commands

    run_sim_tool xvhdl -2008 -work work {*}$sources
    run_sim_tool xelab -debug typical work.drive_control_tb -s drive_control_sim
    run_sim_tool xsim drive_control_sim -tclbatch capture_waveforms.tcl \
        -onerror quit -onfinish quit -log simulation.log -wdb drive_control_tb.wdb

    set transcript [open simulation.log r]
    set log_text [read $transcript]
    close $transcript
    set pass_message {PASS: drive PWM, ramp, reversal, watchdog, auto guidance and encoders}
    if {![string match "*$pass_message*" $log_text]} {
        error "The drive testbench did not reach its final PASS. Check [file join $run_dir simulation.log]."
    }
} problem options]
cd $starting_dir
if {$failed} {
    return -options $options $problem
}
puts "Drive testbench passed"
puts "Simulation log  [file join $run_dir simulation.log]"
puts "Waveforms       [file join $run_dir drive_control_tb.wdb]"
