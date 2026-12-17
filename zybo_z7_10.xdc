# Onboard user LEDs on the Digilent Zybo Z7-10.
set_property -dict {PACKAGE_PIN M14 IOSTANDARD LVCMOS33} [get_ports obstacle_led]
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[0]}]
set_property -dict {PACKAGE_PIN G14 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[1]}]
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVCMOS33} [get_ports {guidance_leds[2]}]
