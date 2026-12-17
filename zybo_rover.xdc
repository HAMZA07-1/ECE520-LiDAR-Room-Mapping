# ECE 520 rover constraints for the Digilent Zybo Z7-10.
# Pin numbers from Digilent's Zybo-Z7-Master.xdc.

# Onboard LEDs: LD0 obstacle, LD1 forward, LD2 left, LD3 right.
set_property -dict {PACKAGE_PIN M14 IOSTANDARD LVCMOS33} [get_ports obstacle_led]
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[0]}]
set_property -dict {PACKAGE_PIN G14 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[1]}]
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[2]}]

# Pmod JE (top row) -> Cytron MDD10A control header.
#   JE1 PWM1 (left)   JE2 DIR1 (left)   JE3 PWM2 (right)   JE4 DIR2 (right)
#   JE5 GND -> Cytron GND.  Do NOT connect JE6 (3.3 V) to anything on the Cytron.
set_property -dict {PACKAGE_PIN V12 IOSTANDARD LVCMOS33 DRIVE 8} [get_ports {motor_pwm[0]}]
set_property -dict {PACKAGE_PIN W16 IOSTANDARD LVCMOS33 DRIVE 8} [get_ports {motor_dir[0]}]
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33 DRIVE 8} [get_ports {motor_pwm[1]}]
set_property -dict {PACKAGE_PIN H15 IOSTANDARD LVCMOS33 DRIVE 8} [get_ports {motor_dir[1]}]

# Pmod JC (top row) <- wheel encoders, 3.3 V signals only.
#   JC1 left A   JC2 left B   JC3 right A   JC4 right B   JC5 GND   JC6 3.3 V to encoder VCC
# Internal pull-ups make open-collector Hall outputs work without external resistors.
set_property -dict {PACKAGE_PIN V15 IOSTANDARD LVCMOS33 PULLUP true} [get_ports {enc_a[0]}]
set_property -dict {PACKAGE_PIN W15 IOSTANDARD LVCMOS33 PULLUP true} [get_ports {enc_b[0]}]
set_property -dict {PACKAGE_PIN T11 IOSTANDARD LVCMOS33 PULLUP true} [get_ports {enc_a[1]}]
set_property -dict {PACKAGE_PIN T10 IOSTANDARD LVCMOS33 PULLUP true} [get_ports {enc_b[1]}]

# Encoder inputs are asynchronous; drive_control re-synchronizes them with two flip-flops.
set_false_path -from [get_ports {enc_a[*] enc_b[*]}]
set_false_path -to [get_ports {motor_pwm[*] motor_dir[*] obstacle_led guidance_leds[*]}]
