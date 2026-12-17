# ECE 520 rover hardware build: LiDAR accelerator + drive controller.
# Run from a PowerShell window in the project folder:
#   & 'C:\Xilinx\Vivado\2023.1\bin\vivado.bat' -mode batch -source build_rover.tcl
# Output goes to build_rover\ so the working build\ demo is left untouched.
set root [file normalize [file dirname [info script]]]
set output_dir [file join $root build_rover]
set project_dir [file join $output_dir vivado]
set matching_boards [lsort -dictionary [get_board_parts -quiet *:zybo-z7-10:part0:*]]
if {[llength $matching_boards] == 0} {
    error "Install or refresh the Digilent Zybo Z7-10 board files, restart Vivado, then rerun."
}
if {[file exists [file join $project_dir lidar_rover.xpr]]} {
    error "build_rover/vivado/lidar_rover.xpr exists. Delete or rename the build_rover folder to rebuild from scratch."
}

file mkdir $output_dir
create_project lidar_rover $project_dir -part xc7z010clg400-1
set_property board_part [lindex $matching_boards end] [current_project]
set rtl [list [file join $root trig_rom_pkg.vhd] [file join $root lidar_fifo.vhd] \
    [file join $root lidar_guidance.vhd] [file join $root lidar_accel.vhd] \
    [file join $root drive_control.vhd]]
foreach source $rtl {
    if {![file isfile $source]} { error "Missing $source" }
}
add_files -norecurse $rtl
# Module references need VHDL without 2008 features.
set_property file_type VHDL [get_files $rtl]
add_files -fileset constrs_1 -norecurse [list [file join $root zybo_rover.xdc]]
set testbenches [list [file join $root lidar_accel_tb.vhd] [file join $root drive_control_tb.vhd]]
add_files -fileset sim_1 -norecurse $testbenches
set_property file_type {VHDL 2008} [get_files $testbenches]
set_property top drive_control_tb [get_filesets sim_1]
update_compile_order -fileset sources_1

create_bd_design lidar_system
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps

set_property -dict [list \
    CONFIG.PCW_USE_M_AXI_GP0 {1} \
    CONFIG.PCW_EN_CLK0_PORT {1} \
    CONFIG.PCW_EN_RST0_PORT {1} \
    CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {100.0} \
    CONFIG.PCW_UART0_PERIPHERAL_ENABLE {0} \
    CONFIG.PCW_UART1_PERIPHERAL_ENABLE {1} \
    CONFIG.PCW_UART1_UART1_IO {MIO 48 .. 49}] $ps

set reset [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 reset]
set_property -dict [list CONFIG.C_EXT_RESET_HIGH {0} CONFIG.C_AUX_RESET_HIGH {1}] $reset
set locked [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 locked]
set_property -dict [list CONFIG.CONST_WIDTH {1} CONFIG.CONST_VAL {1}] $locked
set zero [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 zero]
set_property -dict [list CONFIG.CONST_WIDTH {1} CONFIG.CONST_VAL {0}] $zero
set axi [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 axi]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {4}] $axi

# LiDAR accelerator registers (unchanged from the demo build).
set scan_io [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 scan_io]
set_property -dict [list CONFIG.C_IS_DUAL {1} CONFIG.C_GPIO_WIDTH {32} \
    CONFIG.C_ALL_OUTPUTS {1} CONFIG.C_GPIO2_WIDTH {32} CONFIG.C_ALL_INPUTS_2 {1}] $scan_io
set scan_status [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 scan_status]
set_property -dict [list CONFIG.C_GPIO_WIDTH {32} CONFIG.C_ALL_INPUTS {1}] $scan_status

# Drive registers: channel 1 command out, channel 2 encoder counts in, plus status.
set drive_io [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 drive_io]
set_property -dict [list CONFIG.C_IS_DUAL {1} CONFIG.C_GPIO_WIDTH {32} \
    CONFIG.C_ALL_OUTPUTS {1} CONFIG.C_GPIO2_WIDTH {32} CONFIG.C_ALL_INPUTS_2 {1}] $drive_io
set drive_status [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 drive_status]
set_property -dict [list CONFIG.C_GPIO_WIDTH {32} CONFIG.C_ALL_INPUTS {1}] $drive_status

create_bd_cell -type module -reference lidar_accel lidar_accel_0
create_bd_cell -type module -reference drive_control drive_control_0

connect_bd_intf_net [get_bd_intf_pins ps/M_AXI_GP0] [get_bd_intf_pins axi/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M00_AXI] [get_bd_intf_pins scan_io/S_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M01_AXI] [get_bd_intf_pins scan_status/S_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M02_AXI] [get_bd_intf_pins drive_io/S_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M03_AXI] [get_bd_intf_pins drive_status/S_AXI]

connect_bd_net [get_bd_pins ps/FCLK_CLK0] [get_bd_pins {
    ps/M_AXI_GP0_ACLK reset/slowest_sync_clk axi/ACLK axi/S00_ACLK axi/M00_ACLK
    axi/M01_ACLK axi/M02_ACLK axi/M03_ACLK scan_io/s_axi_aclk scan_status/s_axi_aclk
    drive_io/s_axi_aclk drive_status/s_axi_aclk lidar_accel_0/clk drive_control_0/clk
}]
connect_bd_net [get_bd_pins ps/FCLK_RESET0_N] [get_bd_pins reset/ext_reset_in]
connect_bd_net [get_bd_pins locked/dout] [get_bd_pins reset/dcm_locked]
connect_bd_net [get_bd_pins zero/dout] [get_bd_pins {reset/aux_reset_in reset/mb_debug_sys_rst}]
connect_bd_net [get_bd_pins reset/interconnect_aresetn] [get_bd_pins axi/ARESETN]
connect_bd_net [get_bd_pins reset/peripheral_aresetn] [get_bd_pins {
    axi/S00_ARESETN axi/M00_ARESETN axi/M01_ARESETN axi/M02_ARESETN axi/M03_ARESETN
    scan_io/s_axi_aresetn scan_status/s_axi_aresetn drive_io/s_axi_aresetn
    drive_status/s_axi_aresetn lidar_accel_0/reset_n drive_control_0/reset_n
}]

connect_bd_net [get_bd_pins scan_io/gpio_io_o] [get_bd_pins lidar_accel_0/command_word]
connect_bd_net [get_bd_pins lidar_accel_0/xy_word] [get_bd_pins scan_io/gpio2_io_i]
connect_bd_net [get_bd_pins lidar_accel_0/status_word] [get_bd_pins scan_status/gpio_io_i]
connect_bd_net [get_bd_pins drive_io/gpio_io_o] [get_bd_pins drive_control_0/drive_word]
connect_bd_net [get_bd_pins drive_control_0/counts_word] [get_bd_pins drive_io/gpio2_io_i]
connect_bd_net [get_bd_pins drive_control_0/status_word] [get_bd_pins drive_status/gpio_io_i]

# The FPGA steering decision feeds both the LEDs and the drive controller's auto mode.
create_bd_port -dir O obstacle_led
connect_bd_net [get_bd_pins lidar_accel_0/obstacle_led] [get_bd_ports obstacle_led]
create_bd_port -dir O -from 2 -to 0 guidance_leds
connect_bd_net [get_bd_pins lidar_accel_0/guidance_leds] \
    [get_bd_ports guidance_leds] [get_bd_pins drive_control_0/guidance]

create_bd_port -dir O -from 1 -to 0 motor_pwm
create_bd_port -dir O -from 1 -to 0 motor_dir
create_bd_port -dir I -from 1 -to 0 enc_a
create_bd_port -dir I -from 1 -to 0 enc_b
connect_bd_net [get_bd_pins drive_control_0/motor_pwm] [get_bd_ports motor_pwm]
connect_bd_net [get_bd_pins drive_control_0/motor_dir] [get_bd_ports motor_dir]
connect_bd_net [get_bd_ports enc_a] [get_bd_pins drive_control_0/enc_a]
connect_bd_net [get_bd_ports enc_b] [get_bd_pins drive_control_0/enc_b]

assign_bd_address -offset 0x41200000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs scan_io/S_AXI/Reg]
assign_bd_address -offset 0x41210000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs scan_status/S_AXI/Reg]
assign_bd_address -offset 0x41220000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs drive_io/S_AXI/Reg]
assign_bd_address -offset 0x41230000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs drive_status/S_AXI/Reg]
regenerate_bd_layout
validate_bd_design
save_bd_design

set bd [get_files -all lidar_system.bd]
generate_target all $bd
add_files -norecurse [make_wrapper -files $bd -top]
set_property top lidar_system_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {
    error "Synthesis did not complete. Inspect synth_1's log."
}

launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
set impl [get_runs impl_1]
set bitfile [file join [get_property DIRECTORY $impl] lidar_system_wrapper.bit]
if {![file exists $bitfile]} {
    error "Implementation did not produce a bitstream. Inspect impl_1's log."
}
open_run impl_1
report_utilization -file [file join $output_dir utilization.rpt]
report_timing_summary -file [file join $output_dir timing.rpt]
write_hw_platform -fixed -include_bit -force -file [file join $output_dir lidar_rover.xsa]
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "Worst setup slack: $wns ns"
puts "Reports: [file join $output_dir utilization.rpt] and [file join $output_dir timing.rpt]"
puts "Hardware handoff: [file join $output_dir lidar_rover.xsa]"
