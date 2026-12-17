# Run with Vitis Classic 2023.1 XSCT after the Vivado build creates the XSA.
# This starts the firmware in volatile memory through the Zybo's USB JTAG link.
set finish_root [file dirname [file normalize [info script]]]
set finish_build [file join $finish_root build]
set finish_project [file join $finish_build vivado]
set finish_xsa [file join $finish_build lidar_system.xsa]
set finish_bitstream [file join $finish_project lidar_advanced.runs impl_1 lidar_system_wrapper.bit]
foreach artifact [list $finish_xsa $finish_bitstream] {
    if {![file isfile $artifact] || [file size $artifact] == 0} {
        error "Missing $artifact. Complete the Vivado hardware build first."
    }
}

set finish_init_scripts {}
foreach generated_folder {lidar_advanced.gen lidar_advanced.srcs} {
    set bd_ip [file join $finish_project $generated_folder sources_1 bd lidar_system ip]
    set finish_init_scripts [glob -nocomplain -types f -directory $bd_ip */ps7_init.tcl]
    if {[llength $finish_init_scripts] > 0} {
        break
    }
}
if {[llength $finish_init_scripts] != 1} {
    error "Expected one generated ps7_init.tcl for lidar_system. Use the Vitis Launch on Hardware action if the generated files are in a different layout."
}
set finish_init [lindex $finish_init_scripts 0]

set finish_app [file join $finish_build vitis lidar_app]
set finish_firmware [glob -nocomplain -types f -directory $finish_app */lidar_app.elf]
if {[llength $finish_firmware] == 0} {
    source [file join $finish_root build_sw.tcl]
    set finish_firmware [glob -nocomplain -types f -directory $finish_app */lidar_app.elf]
}
if {[llength $finish_firmware] != 1 || [file size [lindex $finish_firmware 0]] == 0} {
    error "Expected one built lidar_app.elf under $finish_app."
}
set finish_elf [lindex $finish_firmware 0]
if {[file mtime $finish_elf] < [file mtime [file join $finish_root main.c]]} {
    # main.c changed (for example the rover update): rebuild the demo app from it.
    puts "main.c is newer than lidar_app.elf. Rebuilding lidar_app."
    setws [file join $finish_build vitis]
    file copy -force [file join $finish_root main.c] [file join $finish_app src main.c]
    app build -name lidar_app
    set finish_elf [lindex [glob -types f -directory $finish_app */lidar_app.elf] 0]
}
if {[file mtime $finish_elf] < [file mtime $finish_xsa]} {
    error "The ELF predates its hardware handoff. Rebuild lidar_app in Vitis before loading it."
}

puts "Connecting to the local USB JTAG server for your Zybo Z7-10."
connect
# Check both targets before sending a reset or a bitstream.
targets -set -filter {name =~ "xc7z010*"}
targets -set -filter {name =~ "*Cortex-A9*#0"}
rst -system
after 1000
targets -set -filter {name =~ "xc7z010*"}
fpga $finish_bitstream
targets -set -filter {name =~ "*Cortex-A9*#0"}
loadhw $finish_xsa
source $finish_init
ps7_init
ps7_post_config
dow $finish_elf
con
puts "Zybo programmed and lidar_app started. Run the Python board self-test next."
