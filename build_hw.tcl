# Run with Vivado 2023.1 from a command shell in the project directory:
# vivado -mode batch -source build_hw.tcl
set root [file normalize [file dirname [info script]]]
set output_dir [file join $root build]
set project_dir [file join $output_dir vivado]
set matching_boards [lsort -dictionary [get_board_parts -quiet *:zybo-z7-10:part0:*]]
if {[llength $matching_boards] == 0} {
    error "Install or refresh the Digilent Zybo Z7-10 board files, restart Vivado, then rerun."
}
if {[file exists [file join $project_dir lidar_advanced.xpr]]} {
    error "build/vivado/lidar_advanced.xpr exists. Open it to continue, or rename build/vivado to start a separate build."
}

file mkdir $output_dir
create_project lidar_advanced $project_dir -part xc7z010clg400-1
set_property board_part [lindex $matching_boards end] [current_project]
set rtl [list [file join $root trig_rom_pkg.vhd] [file join $root lidar_fifo.vhd] \
    [file join $root lidar_guidance.vhd] [file join $root lidar_accel.vhd]]
add_files -norecurse $rtl
# Vivado 2023.1 module reference requires a VHDL top-level supported without VHDL 2008.
set_property file_type VHDL [get_files $rtl]
add_files -fileset constrs_1 -norecurse [list [file join $root zybo_z7_10.xdc]]
set testbench [list [file join $root lidar_accel_tb.vhd]]
add_files -fileset sim_1 -norecurse $testbench
set_property file_type {VHDL 2008} [get_files $testbench]
set_property top lidar_accel_tb [get_filesets sim_1]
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
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {2}] $axi
set scan_io [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 scan_io]
set_property -dict [list CONFIG.C_IS_DUAL {1} CONFIG.C_GPIO_WIDTH {32} \
    CONFIG.C_ALL_OUTPUTS {1} CONFIG.C_GPIO2_WIDTH {32} CONFIG.C_ALL_INPUTS_2 {1}] $scan_io
set scan_status [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 scan_status]
set_property -dict [list CONFIG.C_GPIO_WIDTH {32} CONFIG.C_ALL_INPUTS {1}] $scan_status

create_bd_cell -type module -reference lidar_accel lidar_accel_0
connect_bd_intf_net [get_bd_intf_pins ps/M_AXI_GP0] [get_bd_intf_pins axi/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M00_AXI] [get_bd_intf_pins scan_io/S_AXI]
connect_bd_intf_net [get_bd_intf_pins axi/M01_AXI] [get_bd_intf_pins scan_status/S_AXI]

connect_bd_net [get_bd_pins ps/FCLK_CLK0] [get_bd_pins {
    ps/M_AXI_GP0_ACLK reset/slowest_sync_clk axi/ACLK axi/S00_ACLK axi/M00_ACLK
    axi/M01_ACLK scan_io/s_axi_aclk scan_status/s_axi_aclk lidar_accel_0/clk
}]
connect_bd_net [get_bd_pins ps/FCLK_RESET0_N] [get_bd_pins reset/ext_reset_in]
connect_bd_net [get_bd_pins locked/dout] [get_bd_pins reset/dcm_locked]
connect_bd_net [get_bd_pins zero/dout] [get_bd_pins {reset/aux_reset_in reset/mb_debug_sys_rst}]
connect_bd_net [get_bd_pins reset/interconnect_aresetn] [get_bd_pins axi/ARESETN]
connect_bd_net [get_bd_pins reset/peripheral_aresetn] [get_bd_pins {
    axi/S00_ARESETN axi/M00_ARESETN axi/M01_ARESETN scan_io/s_axi_aresetn
    scan_status/s_axi_aresetn lidar_accel_0/reset_n
}]
connect_bd_net [get_bd_pins scan_io/gpio_io_o] [get_bd_pins lidar_accel_0/command_word]
connect_bd_net [get_bd_pins lidar_accel_0/xy_word] [get_bd_pins scan_io/gpio2_io_i]
connect_bd_net [get_bd_pins lidar_accel_0/status_word] [get_bd_pins scan_status/gpio_io_i]
create_bd_port -dir O obstacle_led
connect_bd_net [get_bd_pins lidar_accel_0/obstacle_led] [get_bd_ports obstacle_led]
create_bd_port -dir O -from 2 -to 0 guidance_leds
connect_bd_net [get_bd_pins lidar_accel_0/guidance_leds] [get_bd_ports guidance_leds]

assign_bd_address -offset 0x41200000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs scan_io/S_AXI/Reg]
assign_bd_address -offset 0x41210000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs scan_status/S_AXI/Reg]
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
    error "Implementation did not produce a bitstream. Use Vivado batch mode and inspect impl_1's log."
}
open_run impl_1
report_utilization -file [file join $output_dir utilization.rpt]
report_timing_summary -file [file join $output_dir timing.rpt]
write_hw_platform -fixed -include_bit -force -file [file join $output_dir lidar_system.xsa]
puts "Hardware handoff: [file join $output_dir lidar_system.xsa]"
