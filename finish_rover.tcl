# Build the rover ARM app and load the rover bitstream + app over USB JTAG.
# Run with Vitis Classic 2023.1 XSCT from the project folder:
#   & 'C:\Xilinx\Vitis\2023.1\bin\xsct.bat' .\finish_rover.tcl
# Rerun it after every power cycle of the Zybo, and after editing main.c.
set rover_root [file dirname [file normalize [info script]]]
set rover_build [file join $rover_root build_rover]
set rover_project [file join $rover_build vivado]
set rover_xsa [file join $rover_build lidar_rover.xsa]
set rover_bit [file join $rover_project lidar_rover.runs impl_1 lidar_system_wrapper.bit]
foreach artifact [list $rover_xsa $rover_bit] {
    if {![file isfile $artifact] || [file size $artifact] == 0} {
        error "Missing $artifact. Run build_rover.tcl in Vivado first."
    }
}

set rover_init {}
foreach generated_folder {lidar_rover.gen lidar_rover.srcs} {
    set bd_ip [file join $rover_project $generated_folder sources_1 bd lidar_system ip]
    set rover_init [glob -nocomplain -types f -directory $bd_ip */ps7_init.tcl]
    if {[llength $rover_init] > 0} { break }
}
if {[llength $rover_init] != 1} {
    error "Expected one generated ps7_init.tcl under $rover_project."
}

# A new hardware handoff needs a fresh Vitis platform, so the workspace is
# recreated whenever the XSA changes.
set workspace [file join $rover_build vitis]
set stamp_file [file join $workspace xsa_stamp.txt]
set xsa_stamp [file mtime $rover_xsa]
set stamp_ok 0
if {[file isfile $stamp_file]} {
    set handle [open $stamp_file r]
    set stamp_ok [expr {[string trim [read $handle]] eq $xsa_stamp}]
    close $handle
}
if {!$stamp_ok && [file exists $workspace]} {
    puts "Hardware changed. Recreating the Vitis workspace."
    file delete -force $workspace
}
setws $workspace
set app_src [file join $workspace rover_app src]
if {![file isdirectory $app_src]} {
    app create -name rover_app -hw $rover_xsa -proc ps7_cortexa9_0 \
        -os standalone -lang C -template {Empty Application(C)}
    set handle [open $stamp_file w]
    puts $handle $xsa_stamp
    close $handle
}
file copy -force [file join $rover_root main.c] [file join $app_src main.c]
app build -name rover_app
set rover_elf [glob -nocomplain -types f -directory [file join $workspace rover_app] */rover_app.elf]
if {[llength $rover_elf] != 1 || [file size [lindex $rover_elf 0]] == 0} {
    error "Vitis did not produce rover_app.elf. Check the build output above."
}
set rover_elf [lindex $rover_elf 0]
puts "ARM executable $rover_elf"

puts "Connecting to the Zybo Z7-10 over USB JTAG."
connect
targets -set -filter {name =~ "xc7z010*"}
targets -set -filter {name =~ "*Cortex-A9*#0"}
rst -system
after 1000
targets -set -filter {name =~ "xc7z010*"}
fpga $rover_bit
targets -set -filter {name =~ "*Cortex-A9*#0"}
loadhw $rover_xsa
source [lindex $rover_init 0]
ps7_init
ps7_post_config
dow $rover_elf
con
puts "Zybo programmed and rover_app started. Motors stay off until the PC arms them."
