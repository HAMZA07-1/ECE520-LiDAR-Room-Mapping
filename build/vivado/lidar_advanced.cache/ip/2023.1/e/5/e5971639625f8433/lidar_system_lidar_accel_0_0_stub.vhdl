-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 04:57:21 2026
-- Host        : DESKTOP-4CN77FB running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ lidar_system_lidar_accel_0_0_stub.vhdl
-- Design      : lidar_system_lidar_accel_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    command_word : in STD_LOGIC_VECTOR ( 31 downto 0 );
    xy_word : out STD_LOGIC_VECTOR ( 31 downto 0 );
    status_word : out STD_LOGIC_VECTOR ( 31 downto 0 );
    obstacle_led : out STD_LOGIC;
    guidance_leds : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,reset_n,command_word[31:0],xy_word[31:0],status_word[31:0],obstacle_led,guidance_leds[2:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "lidar_accel,Vivado 2023.1";
begin
end;
