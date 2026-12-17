# In a Vivado 2023.1 command shell:
# vivado -mode batch -source run_rtl_sim.tcl

proc run_sim_tool {program args} {
    set command [auto_execok $program]
    if {[llength $command] == 0 && [info exists ::env(XILINX_VIVADO)]} {
        set command [auto_execok [file join $::env(XILINX_VIVADO) bin $program]]
    }
    if {[llength $command] == 0} {
        error "Cannot find $program. Use a Vivado command shell with the simulator installed."
    }
    puts "Running $program"
    flush stdout
    exec {*}$command {*}$args >@ stdout 2>@ stderr
}

set source_dir [file dirname [file normalize [info script]]]
set sources [list \
    [file join $source_dir trig_rom_pkg.vhd] \
    [file join $source_dir lidar_fifo.vhd] \
    [file join $source_dir lidar_guidance.vhd] \
    [file join $source_dir lidar_accel.vhd] \
    [file join $source_dir lidar_accel_tb.vhd]]
set run_dir [file join $source_dir build rtl_sim "run-[clock milliseconds]-[pid]"]
file mkdir $run_dir
puts "RTL simulation output directory $run_dir"

set starting_dir [pwd]
cd $run_dir
set failed [catch {
    set wave_commands [open capture_waveforms.tcl w]
    puts $wave_commands {log_wave -r /
run all
quit}
    close $wave_commands

    run_sim_tool xvhdl -2008 -work work {*}$sources
    run_sim_tool xelab -debug typical work.lidar_accel_tb -s lidar_accel_sim
    run_sim_tool xsim lidar_accel_sim -tclbatch capture_waveforms.tcl \
        -onerror quit -onfinish quit -log simulation.log -wdb lidar_accel_tb.wdb

    set transcript [open simulation.log r]
    set log_text [read $transcript]
    close $transcript
    set pass_message {PASS: coordinate pipeline, FIFO, command handshake and steering guidance}
    if {![string match "*$pass_message*" $log_text]} {
        error "The testbench did not reach its final PASS. Check [file join $run_dir simulation.log]."
    }
    if {![file isfile lidar_accel_tb.wdb] || [file size lidar_accel_tb.wdb] == 0} {
        error "The testbench passed but XSim did not save a waveform database."
    }
} problem options]
cd $starting_dir
if {$failed} {
    return -options $options $problem
}
puts "RTL testbench passed"
puts "Simulation log  [file join $run_dir simulation.log]"
puts "Waveforms       [file join $run_dir lidar_accel_tb.wdb]"
