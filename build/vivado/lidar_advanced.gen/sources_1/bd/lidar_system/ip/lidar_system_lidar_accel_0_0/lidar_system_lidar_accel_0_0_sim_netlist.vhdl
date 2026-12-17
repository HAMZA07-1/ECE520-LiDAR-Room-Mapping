-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 04:57:22 2026
-- Host        : DESKTOP-4CN77FB running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Admin/ECE520_LiDAR/build/vivado/lidar_advanced.gen/sources_1/bd/lidar_system/ip/lidar_system_lidar_accel_0_0/lidar_system_lidar_accel_0_0_sim_netlist.vhdl
-- Design      : lidar_system_lidar_accel_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity lidar_system_lidar_accel_0_0_lidar_fifo is
  port (
    sample_word : out STD_LOGIC_VECTOR ( 24 downto 0 );
    used : out STD_LOGIC_VECTOR ( 4 downto 0 );
    pending : out STD_LOGIC;
    \reason_reg[1]\ : out STD_LOGIC;
    scan_complete : out STD_LOGIC;
    \meta0_reg[sector][0]\ : out STD_LOGIC;
    angle01 : out STD_LOGIC;
    \meta0_reg[sector][1]\ : out STD_LOGIC;
    scan_active_reg : out STD_LOGIC_VECTOR ( 1 downto 0 );
    in_available : out STD_LOGIC;
    input_peak : out STD_LOGIC;
    command_error_reg : out STD_LOGIC;
    reset_n_0 : out STD_LOGIC;
    obstacle_led_reg : out STD_LOGIC;
    clk : in STD_LOGIC;
    command_word : in STD_LOGIC_VECTOR ( 28 downto 0 );
    \count_reg[4]_0\ : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    \reason_reg[1]_0\ : in STD_LOGIC;
    O38 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \reason_reg[1]_1\ : in STD_LOGIC;
    status_word : in STD_LOGIC_VECTOR ( 3 downto 0 );
    D : in STD_LOGIC_VECTOR ( 1 downto 0 );
    angle0 : in STD_LOGIC;
    in_read : in STD_LOGIC;
    command_error114_out : in STD_LOGIC;
    \status_word[30]\ : in STD_LOGIC;
    stage2_valid : in STD_LOGIC;
    stage0_valid : in STD_LOGIC;
    stage1_valid : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 4 downto 0 );
    command_error_reg_0 : in STD_LOGIC;
    command_error_reg_1 : in STD_LOGIC;
    command_error_reg_2 : in STD_LOGIC;
    obstacle_led_reg_0 : in STD_LOGIC;
    obstacle_led : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \count_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of lidar_system_lidar_accel_0_0_lidar_fifo : entity is "lidar_fifo";
end lidar_system_lidar_accel_0_0_lidar_fifo;

architecture STRUCTURE of lidar_system_lidar_accel_0_0_lidar_fifo is
  signal \^angle01\ : STD_LOGIC;
  signal command_error_i_3_n_0 : STD_LOGIC;
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[1]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_1_n_0\ : STD_LOGIC;
  signal \count[3]_i_1_n_0\ : STD_LOGIC;
  signal \count[4]_i_2_n_0\ : STD_LOGIC;
  signal \count[4]_i_3_n_0\ : STD_LOGIC;
  signal \count[4]_i_4_n_0\ : STD_LOGIC;
  signal \count[4]_i_6_n_0\ : STD_LOGIC;
  signal \count[4]_i_7_n_0\ : STD_LOGIC;
  signal do_read : STD_LOGIC;
  signal do_write : STD_LOGIC;
  signal \^in_available\ : STD_LOGIC;
  signal in_write : STD_LOGIC;
  signal \input_peak[4]_i_5_n_0\ : STD_LOGIC;
  signal memory_reg_0_15_0_5_i_1_n_0 : STD_LOGIC;
  signal \meta0[in_range]_i_2_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_3_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_4_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_5_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_6_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_7_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_8_n_0\ : STD_LOGIC;
  signal \meta0[in_range]_i_9_n_0\ : STD_LOGIC;
  signal \meta0[sector]\ : STD_LOGIC;
  signal \meta0[sector][1]_i_3_n_0\ : STD_LOGIC;
  signal \meta0[sector][1]_i_5_n_0\ : STD_LOGIC;
  signal \meta0[sector][1]_i_6_n_0\ : STD_LOGIC;
  signal \meta0[sector][1]_i_7_n_0\ : STD_LOGIC;
  signal \meta0[sector][1]_i_8_n_0\ : STD_LOGIC;
  signal \meta0[sector][1]_i_9_n_0\ : STD_LOGIC;
  signal obstacle_led_i_3_n_0 : STD_LOGIC;
  signal \^pending\ : STD_LOGIC;
  signal pointer : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \rd_pointer[0]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_3_n_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_5_n_0\ : STD_LOGIC;
  signal \rd_pointer[1]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[2]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[0]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[1]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[2]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[3]\ : STD_LOGIC;
  signal \^sample_word\ : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal scan_active_i_2_n_0 : STD_LOGIC;
  signal \^scan_active_reg\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^scan_complete\ : STD_LOGIC;
  signal sector_for1 : STD_LOGIC;
  signal \^used\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \wr_pointer[0]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[1]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[2]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_3_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_4_n_0\ : STD_LOGIC;
  signal NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_24_24_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \count[4]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[4]_i_6\ : label is "soft_lutpair2";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_0_5 : label is "";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of memory_reg_0_15_0_5 : label is 400;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of memory_reg_0_15_0_5 : label is "memory_reg_0_15_0_5";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of memory_reg_0_15_0_5 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of memory_reg_0_15_0_5 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of memory_reg_0_15_0_5 : label is 15;
  attribute ram_offset : integer;
  attribute ram_offset of memory_reg_0_15_0_5 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of memory_reg_0_15_0_5 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of memory_reg_0_15_0_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_12_17 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_12_17 : label is 400;
  attribute RTL_RAM_NAME of memory_reg_0_15_12_17 : label is "memory_reg_0_15_12_17";
  attribute RTL_RAM_TYPE of memory_reg_0_15_12_17 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_12_17 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_12_17 : label is 15;
  attribute ram_offset of memory_reg_0_15_12_17 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_12_17 : label is 12;
  attribute ram_slice_end of memory_reg_0_15_12_17 : label is 17;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_18_23 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_18_23 : label is 400;
  attribute RTL_RAM_NAME of memory_reg_0_15_18_23 : label is "memory_reg_0_15_18_23";
  attribute RTL_RAM_TYPE of memory_reg_0_15_18_23 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_18_23 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_18_23 : label is 15;
  attribute ram_offset of memory_reg_0_15_18_23 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_18_23 : label is 18;
  attribute ram_slice_end of memory_reg_0_15_18_23 : label is 23;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_24_24 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_24_24 : label is 400;
  attribute RTL_RAM_NAME of memory_reg_0_15_24_24 : label is "inst/input_fifo/memory_reg_0_15_24_24";
  attribute RTL_RAM_TYPE of memory_reg_0_15_24_24 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_24_24 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_24_24 : label is 15;
  attribute ram_offset of memory_reg_0_15_24_24 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_24_24 : label is 24;
  attribute ram_slice_end of memory_reg_0_15_24_24 : label is 24;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_6_11 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_6_11 : label is 400;
  attribute RTL_RAM_NAME of memory_reg_0_15_6_11 : label is "memory_reg_0_15_6_11";
  attribute RTL_RAM_TYPE of memory_reg_0_15_6_11 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_6_11 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_6_11 : label is 15;
  attribute ram_offset of memory_reg_0_15_6_11 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_6_11 : label is 6;
  attribute ram_slice_end of memory_reg_0_15_6_11 : label is 11;
  attribute SOFT_HLUTNM of \meta0[sector][1]_i_5\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \meta0[sector][1]_i_7\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rd_pointer[0]_i_5\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rd_pointer[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rd_pointer[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rd_pointer[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of scan_active_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \status_word[28]_INST_0_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \status_word[30]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \wr_pointer[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \wr_pointer[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \wr_pointer[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \wr_pointer[3]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \xy_word[31]_i_5\ : label is "soft_lutpair5";
begin
  angle01 <= \^angle01\;
  in_available <= \^in_available\;
  pending <= \^pending\;
  sample_word(24 downto 0) <= \^sample_word\(24 downto 0);
  scan_active_reg(1 downto 0) <= \^scan_active_reg\(1 downto 0);
  scan_complete <= \^scan_complete\;
  used(4 downto 0) <= \^used\(4 downto 0);
command_error_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA8FFFFFFA80000"
    )
        port map (
      I0 => command_error_reg_0,
      I1 => command_error_i_3_n_0,
      I2 => command_error_reg_1,
      I3 => command_error_reg_2,
      I4 => \^pending\,
      I5 => status_word(1),
      O => command_error_reg
    );
command_error_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4733470047334733"
    )
        port map (
      I0 => \^scan_complete\,
      I1 => command_word(26),
      I2 => command_error114_out,
      I3 => command_word(25),
      I4 => \^used\(4),
      I5 => \status_word[30]\,
      O => command_error_i_3_n_0
    );
\count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^used\(0),
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0F00F0F0F0EF0"
    )
        port map (
      I0 => \^used\(3),
      I1 => \^used\(2),
      I2 => \^used\(1),
      I3 => in_read,
      I4 => \wr_pointer[3]_i_4_n_0\,
      I5 => \^used\(0),
      O => \count[1]_i_1_n_0\
    );
\count[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC03FF00FF0003EC"
    )
        port map (
      I0 => \^used\(3),
      I1 => \wr_pointer[3]_i_4_n_0\,
      I2 => in_read,
      I3 => \^used\(2),
      I4 => \^used\(1),
      I5 => \^used\(0),
      O => \count[2]_i_1_n_0\
    );
\count[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E1F0F0F0F0F0F01A"
    )
        port map (
      I0 => \wr_pointer[3]_i_4_n_0\,
      I1 => in_read,
      I2 => \^used\(3),
      I3 => \^used\(0),
      I4 => \^used\(2),
      I5 => \^used\(1),
      O => \count[3]_i_1_n_0\
    );
\count[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C0CF60CF60CF60C"
    )
        port map (
      I0 => \count[4]_i_4_n_0\,
      I1 => in_write,
      I2 => \^used\(4),
      I3 => \status_word[30]\,
      I4 => \count_reg[0]_0\(0),
      I5 => stage2_valid,
      O => \count[4]_i_2_n_0\
    );
\count[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF0080008033B3"
    )
        port map (
      I0 => \count[4]_i_6_n_0\,
      I1 => in_write,
      I2 => \^used\(0),
      I3 => \count[4]_i_7_n_0\,
      I4 => \^used\(4),
      I5 => \count[4]_i_4_n_0\,
      O => \count[4]_i_3_n_0\
    );
\count[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^used\(0),
      I1 => \^used\(1),
      I2 => \^used\(2),
      I3 => \^used\(3),
      O => \count[4]_i_4_n_0\
    );
\count[4]_i_5__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01000000"
    )
        port map (
      I0 => command_word(26),
      I1 => command_word(25),
      I2 => command_word(27),
      I3 => \^pending\,
      I4 => \status_word[30]\,
      O => in_write
    );
\count[4]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A222"
    )
        port map (
      I0 => \^used\(3),
      I1 => \status_word[30]\,
      I2 => \count_reg[0]_0\(0),
      I3 => stage2_valid,
      O => \count[4]_i_6_n_0\
    );
\count[4]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^used\(1),
      I1 => \^used\(2),
      O => \count[4]_i_7_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_2_n_0\,
      D => \count[0]_i_1_n_0\,
      Q => \^used\(0),
      R => \count_reg[4]_0\
    );
\count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_2_n_0\,
      D => \count[1]_i_1_n_0\,
      Q => \^used\(1),
      R => \count_reg[4]_0\
    );
\count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_2_n_0\,
      D => \count[2]_i_1_n_0\,
      Q => \^used\(2),
      R => \count_reg[4]_0\
    );
\count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_2_n_0\,
      D => \count[3]_i_1_n_0\,
      Q => \^used\(3),
      R => \count_reg[4]_0\
    );
\count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_2_n_0\,
      D => \count[4]_i_3_n_0\,
      Q => \^used\(4),
      R => \count_reg[4]_0\
    );
\input_peak[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80A80000AAAA80A8"
    )
        port map (
      I0 => \status_word[30]\,
      I1 => \input_peak[4]_i_5_n_0\,
      I2 => \^used\(3),
      I3 => Q(3),
      I4 => \^used\(4),
      I5 => Q(4),
      O => input_peak
    );
\input_peak[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"44D444D4D4DD44D4"
    )
        port map (
      I0 => Q(2),
      I1 => \^used\(2),
      I2 => \^used\(1),
      I3 => Q(1),
      I4 => \^used\(0),
      I5 => Q(0),
      O => \input_peak[4]_i_5_n_0\
    );
memory_reg_0_15_0_5: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => command_word(1 downto 0),
      DIB(1 downto 0) => command_word(3 downto 2),
      DIC(1 downto 0) => command_word(5 downto 4),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^sample_word\(1 downto 0),
      DOB(1 downto 0) => \^sample_word\(3 downto 2),
      DOC(1 downto 0) => \^sample_word\(5 downto 4),
      DOD(1 downto 0) => NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => memory_reg_0_15_0_5_i_1_n_0
    );
memory_reg_0_15_0_5_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4044444444444444"
    )
        port map (
      I0 => \wr_pointer[3]_i_4_n_0\,
      I1 => reset_n,
      I2 => command_word(26),
      I3 => command_word(25),
      I4 => \^pending\,
      I5 => command_word(27),
      O => memory_reg_0_15_0_5_i_1_n_0
    );
memory_reg_0_15_12_17: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => command_word(13 downto 12),
      DIB(1 downto 0) => command_word(15 downto 14),
      DIC(1 downto 0) => command_word(17 downto 16),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^sample_word\(13 downto 12),
      DOB(1 downto 0) => \^sample_word\(15 downto 14),
      DOC(1 downto 0) => \^sample_word\(17 downto 16),
      DOD(1 downto 0) => NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => memory_reg_0_15_0_5_i_1_n_0
    );
memory_reg_0_15_18_23: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => command_word(19 downto 18),
      DIB(1 downto 0) => command_word(21 downto 20),
      DIC(1 downto 0) => command_word(23 downto 22),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^sample_word\(19 downto 18),
      DOB(1 downto 0) => \^sample_word\(21 downto 20),
      DOC(1 downto 0) => \^sample_word\(23 downto 22),
      DOD(1 downto 0) => NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => memory_reg_0_15_0_5_i_1_n_0
    );
memory_reg_0_15_24_24: unisim.vcomponents.RAM32X1D
     port map (
      A0 => pointer(0),
      A1 => pointer(1),
      A2 => pointer(2),
      A3 => pointer(3),
      A4 => '0',
      D => command_word(24),
      DPO => \^sample_word\(24),
      DPRA0 => \rd_pointer_reg_n_0_[0]\,
      DPRA1 => \rd_pointer_reg_n_0_[1]\,
      DPRA2 => \rd_pointer_reg_n_0_[2]\,
      DPRA3 => \rd_pointer_reg_n_0_[3]\,
      DPRA4 => '0',
      SPO => NLW_memory_reg_0_15_24_24_SPO_UNCONNECTED,
      WCLK => clk,
      WE => memory_reg_0_15_0_5_i_1_n_0
    );
memory_reg_0_15_6_11: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => command_word(7 downto 6),
      DIB(1 downto 0) => command_word(9 downto 8),
      DIC(1 downto 0) => command_word(11 downto 10),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^sample_word\(7 downto 6),
      DOB(1 downto 0) => \^sample_word\(9 downto 8),
      DOC(1 downto 0) => \^sample_word\(11 downto 10),
      DOD(1 downto 0) => NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => memory_reg_0_15_0_5_i_1_n_0
    );
\meta0[in_range]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002020200020002"
    )
        port map (
      I0 => \meta0[in_range]_i_2_n_0\,
      I1 => \^sample_word\(14),
      I2 => \^sample_word\(15),
      I3 => \^sample_word\(13),
      I4 => \^sample_word\(12),
      I5 => \meta0[in_range]_i_3_n_0\,
      O => \^angle01\
    );
\meta0[in_range]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFFFF00000000"
    )
        port map (
      I0 => \^sample_word\(8),
      I1 => \^sample_word\(7),
      I2 => \meta0[in_range]_i_4_n_0\,
      I3 => \meta0[in_range]_i_5_n_0\,
      I4 => \meta0[in_range]_i_6_n_0\,
      I5 => \meta0[in_range]_i_7_n_0\,
      O => \meta0[in_range]_i_2_n_0\
    );
\meta0[in_range]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF7FFF7FFF7F7F"
    )
        port map (
      I0 => \^sample_word\(9),
      I1 => \^sample_word\(10),
      I2 => \^sample_word\(11),
      I3 => \^sample_word\(8),
      I4 => \meta0[in_range]_i_8_n_0\,
      I5 => \meta0[in_range]_i_9_n_0\,
      O => \meta0[in_range]_i_3_n_0\
    );
\meta0[in_range]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88888880"
    )
        port map (
      I0 => \^sample_word\(6),
      I1 => \^sample_word\(5),
      I2 => \^sample_word\(3),
      I3 => \^sample_word\(4),
      I4 => \^sample_word\(2),
      O => \meta0[in_range]_i_4_n_0\
    );
\meta0[in_range]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^sample_word\(12),
      I1 => \^sample_word\(11),
      I2 => \^sample_word\(10),
      I3 => \^sample_word\(9),
      O => \meta0[in_range]_i_5_n_0\
    );
\meta0[in_range]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \^sample_word\(14),
      I1 => \^sample_word\(15),
      I2 => \^sample_word\(13),
      O => \meta0[in_range]_i_6_n_0\
    );
\meta0[in_range]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"01555555FFFFFFFF"
    )
        port map (
      I0 => \^sample_word\(23),
      I1 => \^sample_word\(19),
      I2 => \^sample_word\(20),
      I3 => \^sample_word\(22),
      I4 => \^sample_word\(21),
      I5 => \^sample_word\(24),
      O => \meta0[in_range]_i_7_n_0\
    );
\meta0[in_range]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \^sample_word\(7),
      I1 => \^sample_word\(6),
      I2 => \^sample_word\(5),
      O => \meta0[in_range]_i_8_n_0\
    );
\meta0[in_range]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \^sample_word\(0),
      I1 => \^sample_word\(1),
      I2 => \^sample_word\(2),
      I3 => \^sample_word\(4),
      I4 => \^sample_word\(3),
      O => \meta0[in_range]_i_9_n_0\
    );
\meta0[sector][0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF2222E222"
    )
        port map (
      I0 => D(0),
      I1 => angle0,
      I2 => \^angle01\,
      I3 => \meta0[sector][1]_i_3_n_0\,
      I4 => sector_for1,
      I5 => \meta0[sector]\,
      O => \meta0_reg[sector][0]\
    );
\meta0[sector][1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF222222E2"
    )
        port map (
      I0 => D(1),
      I1 => angle0,
      I2 => \^angle01\,
      I3 => sector_for1,
      I4 => \meta0[sector][1]_i_3_n_0\,
      I5 => \meta0[sector]\,
      O => \meta0_reg[sector][1]\
    );
\meta0[sector][1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFAA0000AAAA1010"
    )
        port map (
      I0 => \^sample_word\(23),
      I1 => \^sample_word\(21),
      I2 => \meta0[sector][1]_i_5_n_0\,
      I3 => \meta0[sector][1]_i_6_n_0\,
      I4 => \^sample_word\(24),
      I5 => \^sample_word\(22),
      O => sector_for1
    );
\meta0[sector][1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1111111101111111"
    )
        port map (
      I0 => \^sample_word\(24),
      I1 => \^sample_word\(23),
      I2 => \^sample_word\(22),
      I3 => \^sample_word\(21),
      I4 => \^sample_word\(20),
      I5 => \meta0[sector][1]_i_7_n_0\,
      O => \meta0[sector][1]_i_3_n_0\
    );
\meta0[sector][1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010000000000000"
    )
        port map (
      I0 => sector_for1,
      I1 => \^sample_word\(24),
      I2 => in_read,
      I3 => \meta0[sector][1]_i_8_n_0\,
      I4 => \meta0[sector][1]_i_9_n_0\,
      I5 => \^angle01\,
      O => \meta0[sector]\
    );
\meta0[sector][1]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^sample_word\(16),
      I1 => \^sample_word\(17),
      I2 => \^sample_word\(18),
      I3 => \^sample_word\(20),
      I4 => \^sample_word\(19),
      O => \meta0[sector][1]_i_5_n_0\
    );
\meta0[sector][1]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEFEFEEE"
    )
        port map (
      I0 => \^sample_word\(21),
      I1 => \^sample_word\(20),
      I2 => \^sample_word\(19),
      I3 => \^sample_word\(17),
      I4 => \^sample_word\(18),
      O => \meta0[sector][1]_i_6_n_0\
    );
\meta0[sector][1]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"01FF"
    )
        port map (
      I0 => \^sample_word\(16),
      I1 => \^sample_word\(17),
      I2 => \^sample_word\(18),
      I3 => \^sample_word\(19),
      O => \meta0[sector][1]_i_7_n_0\
    );
\meta0[sector][1]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF8000"
    )
        port map (
      I0 => \^sample_word\(21),
      I1 => \^sample_word\(22),
      I2 => \^sample_word\(20),
      I3 => \^sample_word\(23),
      I4 => \meta0[sector][1]_i_3_n_0\,
      O => \meta0[sector][1]_i_8_n_0\
    );
\meta0[sector][1]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFFE"
    )
        port map (
      I0 => \^used\(4),
      I1 => \^used\(0),
      I2 => \^used\(1),
      I3 => \^used\(2),
      I4 => \^used\(3),
      I5 => \count_reg[4]_0\,
      O => \meta0[sector][1]_i_9_n_0\
    );
obstacle_led_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F2A002A00000000"
    )
        port map (
      I0 => obstacle_led,
      I1 => obstacle_led_reg_0,
      I2 => command_word(27),
      I3 => obstacle_led_i_3_n_0,
      I4 => CO(0),
      I5 => reset_n,
      O => obstacle_led_reg
    );
obstacle_led_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => command_word(25),
      I1 => command_word(26),
      I2 => \status_word[30]\,
      I3 => \^pending\,
      I4 => \^scan_active_reg\(0),
      I5 => command_word(27),
      O => obstacle_led_i_3_n_0
    );
\rd_pointer[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF0080"
    )
        port map (
      I0 => \^in_available\,
      I1 => in_read,
      I2 => \rd_pointer_reg_n_0_[3]\,
      I3 => \rd_pointer[0]_i_5_n_0\,
      I4 => \count_reg[4]_0\,
      O => \rd_pointer[0]_i_1_n_0\
    );
\rd_pointer[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000000"
    )
        port map (
      I0 => \^used\(4),
      I1 => \^used\(0),
      I2 => \^used\(1),
      I3 => \^used\(2),
      I4 => \^used\(3),
      I5 => in_read,
      O => do_read
    );
\rd_pointer[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[0]\,
      O => \rd_pointer[0]_i_3_n_0\
    );
\rd_pointer[0]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[1]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[2]\,
      O => \rd_pointer[0]_i_5_n_0\
    );
\rd_pointer[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[0]\,
      I1 => \rd_pointer_reg_n_0_[1]\,
      O => \rd_pointer[1]_i_1_n_0\
    );
\rd_pointer[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[1]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[2]\,
      O => \rd_pointer[2]_i_1_n_0\
    );
\rd_pointer[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[2]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[1]\,
      I3 => \rd_pointer_reg_n_0_[3]\,
      O => \rd_pointer[3]_i_1_n_0\
    );
\rd_pointer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[0]_i_3_n_0\,
      Q => \rd_pointer_reg_n_0_[0]\,
      R => \rd_pointer[0]_i_1_n_0\
    );
\rd_pointer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[1]_i_1_n_0\,
      Q => \rd_pointer_reg_n_0_[1]\,
      R => \rd_pointer[0]_i_1_n_0\
    );
\rd_pointer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[2]_i_1_n_0\,
      Q => \rd_pointer_reg_n_0_[2]\,
      R => \rd_pointer[0]_i_1_n_0\
    );
\rd_pointer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[3]_i_1_n_0\,
      Q => \rd_pointer_reg_n_0_[3]\,
      R => \rd_pointer[0]_i_1_n_0\
    );
\reason[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000BAFF0000BA00"
    )
        port map (
      I0 => \reason_reg[1]_0\,
      I1 => O38(0),
      I2 => \reason_reg[1]_1\,
      I3 => \^scan_complete\,
      I4 => \count_reg[4]_0\,
      I5 => status_word(0),
      O => \reason_reg[1]\
    );
\reason[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => command_word(26),
      I1 => command_word(25),
      I2 => \status_word[30]\,
      I3 => \^pending\,
      I4 => \^scan_active_reg\(0),
      I5 => command_word(27),
      O => \^scan_complete\
    );
scan_active_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => scan_active_i_2_n_0,
      I1 => reset_n,
      O => reset_n_0
    );
scan_active_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0503373305000400"
    )
        port map (
      I0 => command_word(26),
      I1 => obstacle_led_i_3_n_0,
      I2 => command_word(27),
      I3 => command_error114_out,
      I4 => obstacle_led_reg_0,
      I5 => \status_word[30]\,
      O => scan_active_i_2_n_0
    );
\status_word[28]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \^in_available\,
      I1 => stage2_valid,
      I2 => stage0_valid,
      I3 => stage1_valid,
      I4 => status_word(2),
      O => \^scan_active_reg\(0)
    );
\status_word[28]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \^used\(3),
      I1 => \^used\(2),
      I2 => \^used\(1),
      I3 => \^used\(0),
      I4 => \^used\(4),
      O => \^in_available\
    );
\status_word[30]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \status_word[30]\,
      I1 => \^used\(4),
      O => \^scan_active_reg\(1)
    );
\wr_pointer[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pointer(0),
      O => \wr_pointer[0]_i_1_n_0\
    );
\wr_pointer[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => pointer(0),
      I1 => pointer(1),
      O => \wr_pointer[1]_i_1_n_0\
    );
\wr_pointer[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => pointer(1),
      I1 => pointer(0),
      I2 => pointer(2),
      O => \wr_pointer[2]_i_1_n_0\
    );
\wr_pointer[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00008000"
    )
        port map (
      I0 => pointer(1),
      I1 => pointer(0),
      I2 => pointer(2),
      I3 => pointer(3),
      I4 => \wr_pointer[3]_i_4_n_0\,
      I5 => \count_reg[4]_0\,
      O => \wr_pointer[3]_i_1_n_0\
    );
\wr_pointer[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000001000000"
    )
        port map (
      I0 => command_word(26),
      I1 => command_word(25),
      I2 => command_word(27),
      I3 => \^pending\,
      I4 => \status_word[30]\,
      I5 => \^used\(4),
      O => do_write
    );
\wr_pointer[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => pointer(2),
      I1 => pointer(0),
      I2 => pointer(1),
      I3 => pointer(3),
      O => \wr_pointer[3]_i_3_n_0\
    );
\wr_pointer[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFBF"
    )
        port map (
      I0 => \^used\(4),
      I1 => \status_word[30]\,
      I2 => \^pending\,
      I3 => command_word(27),
      I4 => command_word(25),
      I5 => command_word(26),
      O => \wr_pointer[3]_i_4_n_0\
    );
\wr_pointer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[0]_i_1_n_0\,
      Q => pointer(0),
      R => \wr_pointer[3]_i_1_n_0\
    );
\wr_pointer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[1]_i_1_n_0\,
      Q => pointer(1),
      R => \wr_pointer[3]_i_1_n_0\
    );
\wr_pointer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[2]_i_1_n_0\,
      Q => pointer(2),
      R => \wr_pointer[3]_i_1_n_0\
    );
\wr_pointer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[3]_i_3_n_0\,
      Q => pointer(3),
      R => \wr_pointer[3]_i_1_n_0\
    );
\xy_word[31]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => command_word(28),
      I1 => status_word(3),
      I2 => reset_n,
      O => \^pending\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0\ is
  port (
    stage2_valid_reg : out STD_LOGIC;
    angle0 : out STD_LOGIC;
    used : out STD_LOGIC_VECTOR ( 0 to 0 );
    \command_word[30]\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \count_reg[4]_0\ : out STD_LOGIC;
    \command_word[29]\ : out STD_LOGIC;
    \command_word[29]_0\ : out STD_LOGIC;
    command_error114_out : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \count_reg[4]_1\ : out STD_LOGIC_VECTOR ( 4 downto 0 );
    \count_reg[4]_2\ : out STD_LOGIC_VECTOR ( 4 downto 0 );
    \command_word[30]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \count_reg[3]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    scan_active_reg : out STD_LOGIC;
    \command_word[30]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \meta2[in_range]\ : out STD_LOGIC;
    coeff1 : out STD_LOGIC;
    in_read : out STD_LOGIC;
    \command_word[0]\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    scan_active_reg_0 : out STD_LOGIC;
    \meta2_reg[sector][1]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \meta2_reg[distance_mm][15]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \command_word[30]_2\ : out STD_LOGIC;
    \meta2_reg[sector][1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \command_word[30]_3\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \meta2_reg[sector][1]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \meta2_reg[sector][0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \command_word[30]_4\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rejected_count_reg[0]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[11]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[0]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[11]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[19]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[23]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[27]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[31]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[0]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[11]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[19]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[23]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[27]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[31]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    stage0_valid_reg : out STD_LOGIC;
    stage1_valid_reg : out STD_LOGIC;
    scan_active_reg_1 : out STD_LOGIC;
    blocked_cycles_reg : in STD_LOGIC_VECTOR ( 31 downto 0 );
    pending : in STD_LOGIC;
    work_cycles_reg : in STD_LOGIC_VECTOR ( 31 downto 0 );
    rejected_count_reg : in STD_LOGIC_VECTOR ( 15 downto 0 );
    angle01 : in STD_LOGIC;
    \rejected_count_reg[0]_0\ : in STD_LOGIC;
    stage2_valid : in STD_LOGIC;
    \meta2_reg[in_range]__0\ : in STD_LOGIC;
    command_word : in STD_LOGIC_VECTOR ( 7 downto 0 );
    status_word : in STD_LOGIC_VECTOR ( 1 downto 0 );
    in_available : in STD_LOGIC;
    stage0_valid : in STD_LOGIC;
    stage1_valid : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    plusOp : in STD_LOGIC_VECTOR ( 14 downto 0 );
    \input_peak_reg[4]\ : in STD_LOGIC_VECTOR ( 4 downto 0 );
    O : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \blocked_cycles_reg[31]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[27]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[23]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[19]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[15]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \blocked_cycles_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[31]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \work_cycles_reg[31]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[27]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[23]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[19]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[15]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \work_cycles_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[15]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \rejected_count_reg[15]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rejected_count_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \threshold_mm_reg[0]\ : in STD_LOGIC;
    \threshold_mm_reg[0]_0\ : in STD_LOGIC;
    \xy_word_reg[0]\ : in STD_LOGIC;
    \xy_word_reg[0]_0\ : in STD_LOGIC;
    \xy_word_reg[1]\ : in STD_LOGIC;
    \xy_word_reg[2]\ : in STD_LOGIC;
    \xy_word_reg[3]\ : in STD_LOGIC;
    \xy_word_reg[4]\ : in STD_LOGIC;
    \xy_word_reg[5]\ : in STD_LOGIC;
    \xy_word_reg[6]\ : in STD_LOGIC;
    \xy_word_reg[7]\ : in STD_LOGIC;
    \xy_word_reg[8]\ : in STD_LOGIC;
    \xy_word_reg[9]\ : in STD_LOGIC;
    \xy_word_reg[10]\ : in STD_LOGIC;
    \xy_word_reg[11]\ : in STD_LOGIC;
    \xy_word_reg[12]\ : in STD_LOGIC;
    \xy_word_reg[13]\ : in STD_LOGIC;
    \xy_word_reg[14]\ : in STD_LOGIC;
    \xy_word_reg[15]\ : in STD_LOGIC;
    \xy_word_reg[16]\ : in STD_LOGIC;
    \xy_word_reg[17]\ : in STD_LOGIC;
    \xy_word_reg[18]\ : in STD_LOGIC;
    \xy_word_reg[19]\ : in STD_LOGIC;
    \xy_word_reg[20]\ : in STD_LOGIC;
    \xy_word_reg[21]\ : in STD_LOGIC;
    \xy_word_reg[22]\ : in STD_LOGIC;
    \xy_word_reg[23]\ : in STD_LOGIC;
    \xy_word_reg[24]\ : in STD_LOGIC;
    \xy_word_reg[25]\ : in STD_LOGIC;
    \xy_word_reg[26]\ : in STD_LOGIC;
    \xy_word_reg[27]\ : in STD_LOGIC;
    \xy_word_reg[28]\ : in STD_LOGIC;
    \xy_word_reg[29]\ : in STD_LOGIC;
    \xy_word_reg[30]\ : in STD_LOGIC;
    \xy_word_reg[31]\ : in STD_LOGIC;
    \min_distance_reg[1][0]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    P : in STD_LOGIC_VECTOR ( 15 downto 0 );
    memory_reg_0_15_12_17_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    memory_reg_0_15_30_33_i_5_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \min_distance_reg[3][15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \output_peak_reg[0]\ : in STD_LOGIC_VECTOR ( 4 downto 0 );
    input_peak : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0\ : entity is "lidar_fifo";
end \lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0\;

architecture STRUCTURE of \lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0\ is
  signal \^angle0\ : STD_LOGIC;
  signal \blocked_cycles[0]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[0]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[0]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[0]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles[0]_i_7_n_0\ : STD_LOGIC;
  signal \blocked_cycles[12]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[12]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[12]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[12]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[16]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[16]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[16]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[16]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[20]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[20]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[20]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[20]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[24]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[24]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[24]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[24]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[28]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[28]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[28]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[28]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[4]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[4]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[4]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[4]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles[8]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles[8]_i_3_n_0\ : STD_LOGIC;
  signal \blocked_cycles[8]_i_4_n_0\ : STD_LOGIC;
  signal \blocked_cycles[8]_i_5_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal command_error1 : STD_LOGIC;
  signal \^command_error114_out\ : STD_LOGIC;
  signal \^command_word[30]\ : STD_LOGIC;
  signal \count[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \count[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \count[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \count[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \count[4]_i_1_n_0\ : STD_LOGIC;
  signal \count[4]_i_2__0_n_0\ : STD_LOGIC;
  signal \count[4]_i_3__0_n_0\ : STD_LOGIC;
  signal \count[4]_i_4__0_n_0\ : STD_LOGIC;
  signal \count[4]_i_5_n_0\ : STD_LOGIC;
  signal \^count_reg[3]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal do_read : STD_LOGIC;
  signal do_write : STD_LOGIC;
  signal \input_peak[4]_i_4_n_0\ : STD_LOGIC;
  signal \last_flags[1]_i_2_n_0\ : STD_LOGIC;
  signal \last_flags[1]_i_3_n_0\ : STD_LOGIC;
  signal \memory_reg_0_15_0_5_i_1__0_n_0\ : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_10_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_11_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_12_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_13_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_14_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_15_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_16_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_17_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_18_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_19_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_20_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_21_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_22_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_5_n_1 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_5_n_2 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_5_n_3 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_6_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_6_n_1 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_6_n_2 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_6_n_3 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_7_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_8_n_0 : STD_LOGIC;
  signal memory_reg_0_15_30_33_i_9_n_0 : STD_LOGIC;
  signal \min_distance[2][15]_i_3_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_4_n_0\ : STD_LOGIC;
  signal oldest_result : STD_LOGIC_VECTOR ( 33 downto 0 );
  signal out_read : STD_LOGIC;
  signal output_peak : STD_LOGIC;
  signal \output_peak[4]_i_4_n_0\ : STD_LOGIC;
  signal output_used : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal packed1 : STD_LOGIC;
  signal packed120_out : STD_LOGIC;
  signal pointer : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \rd_pointer[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_3__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_5__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[0]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[1]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[2]\ : STD_LOGIC;
  signal \rd_pointer_reg_n_0_[3]\ : STD_LOGIC;
  signal \rejected_count[0]_i_3_n_0\ : STD_LOGIC;
  signal \rejected_count[0]_i_4_n_0\ : STD_LOGIC;
  signal \rejected_count[0]_i_5_n_0\ : STD_LOGIC;
  signal \rejected_count[0]_i_6_n_0\ : STD_LOGIC;
  signal \rejected_count[0]_i_7_n_0\ : STD_LOGIC;
  signal \rejected_count[12]_i_2_n_0\ : STD_LOGIC;
  signal \rejected_count[12]_i_3_n_0\ : STD_LOGIC;
  signal \rejected_count[12]_i_4_n_0\ : STD_LOGIC;
  signal \rejected_count[12]_i_5_n_0\ : STD_LOGIC;
  signal \rejected_count[4]_i_2_n_0\ : STD_LOGIC;
  signal \rejected_count[4]_i_3_n_0\ : STD_LOGIC;
  signal \rejected_count[4]_i_4_n_0\ : STD_LOGIC;
  signal \rejected_count[4]_i_5_n_0\ : STD_LOGIC;
  signal \rejected_count[8]_i_2_n_0\ : STD_LOGIC;
  signal \rejected_count[8]_i_3_n_0\ : STD_LOGIC;
  signal \rejected_count[8]_i_4_n_0\ : STD_LOGIC;
  signal \rejected_count[8]_i_5_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal result_word : STD_LOGIC_VECTOR ( 33 downto 0 );
  signal \threshold_mm[15]_i_3_n_0\ : STD_LOGIC;
  signal \^used\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal work_cycles : STD_LOGIC;
  signal \work_cycles[0]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[0]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[0]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles[0]_i_7_n_0\ : STD_LOGIC;
  signal \work_cycles[0]_i_8_n_0\ : STD_LOGIC;
  signal \work_cycles[12]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[12]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[12]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[12]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[16]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[16]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[16]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[16]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[20]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[20]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[20]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[20]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[24]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[24]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[24]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[24]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[28]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[28]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[28]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[28]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[4]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[4]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[4]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[4]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles[8]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles[8]_i_3_n_0\ : STD_LOGIC;
  signal \work_cycles[8]_i_4_n_0\ : STD_LOGIC;
  signal \work_cycles[8]_i_5_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \wr_pointer[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_3__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_4__0_n_0\ : STD_LOGIC;
  signal \NLW_blocked_cycles_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_24_29_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_30_33_DOC_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_30_33_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_memory_reg_0_15_30_33_i_5_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_memory_reg_0_15_30_33_i_6_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_rejected_count_reg[12]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_work_cycles_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \blocked_cycles[0]_i_1\ : label is "soft_lutpair10";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \count[4]_i_3__0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \input_peak[0]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \input_peak[1]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \input_peak[2]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \input_peak[3]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \input_peak[4]_i_2\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \last_flags[1]_i_3\ : label is "soft_lutpair8";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_0_5 : label is "";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of memory_reg_0_15_0_5 : label is 544;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of memory_reg_0_15_0_5 : label is "memory_reg_0_15_0_5";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of memory_reg_0_15_0_5 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of memory_reg_0_15_0_5 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of memory_reg_0_15_0_5 : label is 15;
  attribute ram_offset : integer;
  attribute ram_offset of memory_reg_0_15_0_5 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of memory_reg_0_15_0_5 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of memory_reg_0_15_0_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_12_17 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_12_17 : label is 544;
  attribute RTL_RAM_NAME of memory_reg_0_15_12_17 : label is "memory_reg_0_15_12_17";
  attribute RTL_RAM_TYPE of memory_reg_0_15_12_17 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_12_17 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_12_17 : label is 15;
  attribute ram_offset of memory_reg_0_15_12_17 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_12_17 : label is 12;
  attribute ram_slice_end of memory_reg_0_15_12_17 : label is 17;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_18_23 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_18_23 : label is 544;
  attribute RTL_RAM_NAME of memory_reg_0_15_18_23 : label is "memory_reg_0_15_18_23";
  attribute RTL_RAM_TYPE of memory_reg_0_15_18_23 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_18_23 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_18_23 : label is 15;
  attribute ram_offset of memory_reg_0_15_18_23 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_18_23 : label is 18;
  attribute ram_slice_end of memory_reg_0_15_18_23 : label is 23;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_24_29 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_24_29 : label is 544;
  attribute RTL_RAM_NAME of memory_reg_0_15_24_29 : label is "memory_reg_0_15_24_29";
  attribute RTL_RAM_TYPE of memory_reg_0_15_24_29 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_24_29 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_24_29 : label is 15;
  attribute ram_offset of memory_reg_0_15_24_29 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_24_29 : label is 24;
  attribute ram_slice_end of memory_reg_0_15_24_29 : label is 29;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_30_33 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_30_33 : label is 544;
  attribute RTL_RAM_NAME of memory_reg_0_15_30_33 : label is "memory_reg_0_15_30_33";
  attribute RTL_RAM_TYPE of memory_reg_0_15_30_33 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_30_33 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_30_33 : label is 15;
  attribute ram_offset of memory_reg_0_15_30_33 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_30_33 : label is 30;
  attribute ram_slice_end of memory_reg_0_15_30_33 : label is 33;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of memory_reg_0_15_30_33_i_5 : label is 11;
  attribute COMPARATOR_THRESHOLD of memory_reg_0_15_30_33_i_6 : label is 11;
  attribute METHODOLOGY_DRC_VIOS of memory_reg_0_15_6_11 : label is "";
  attribute RTL_RAM_BITS of memory_reg_0_15_6_11 : label is 544;
  attribute RTL_RAM_NAME of memory_reg_0_15_6_11 : label is "memory_reg_0_15_6_11";
  attribute RTL_RAM_TYPE of memory_reg_0_15_6_11 : label is "RAM_SDP";
  attribute ram_addr_begin of memory_reg_0_15_6_11 : label is 0;
  attribute ram_addr_end of memory_reg_0_15_6_11 : label is 15;
  attribute ram_offset of memory_reg_0_15_6_11 : label is 0;
  attribute ram_slice_begin of memory_reg_0_15_6_11 : label is 6;
  attribute ram_slice_end of memory_reg_0_15_6_11 : label is 11;
  attribute SOFT_HLUTNM of \min_distance[0][15]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \min_distance[1][15]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \min_distance[2][0]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \min_distance[2][10]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \min_distance[2][11]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \min_distance[2][12]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \min_distance[2][13]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \min_distance[2][14]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \min_distance[2][15]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \min_distance[2][15]_i_2\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \min_distance[2][15]_i_4\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \min_distance[2][1]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \min_distance[2][2]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \min_distance[2][3]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \min_distance[2][4]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \min_distance[2][5]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \min_distance[2][6]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \min_distance[2][7]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \min_distance[2][8]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \min_distance[2][9]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \min_distance[3][15]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \output_peak[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \output_peak[1]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \output_peak[2]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \output_peak[3]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \output_peak[4]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \output_peak[4]_i_2\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \rd_pointer[0]_i_4__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rd_pointer[0]_i_5__0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \rd_pointer[1]_i_1__0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \rd_pointer[2]_i_1__0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rd_pointer[3]_i_1__0\ : label is "soft_lutpair15";
  attribute ADDER_THRESHOLD of \rejected_count_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \rejected_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \rejected_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \rejected_count_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \status_word[29]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \threshold_mm[15]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \valid_count[0]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \valid_count[10]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \valid_count[11]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \valid_count[12]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \valid_count[13]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \valid_count[14]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \valid_count[15]_i_2\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \valid_count[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \valid_count[2]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \valid_count[3]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \valid_count[4]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \valid_count[5]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \valid_count[6]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \valid_count[7]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \valid_count[8]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \valid_count[9]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \work_cycles[0]_i_1\ : label is "soft_lutpair34";
  attribute ADDER_THRESHOLD of \work_cycles_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \work_cycles_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \wr_pointer[0]_i_1__0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \wr_pointer[1]_i_1__0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \wr_pointer[2]_i_1__0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \wr_pointer[3]_i_3__0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \wr_pointer[3]_i_4__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \xy_word[0]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \xy_word[16]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \xy_word[17]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \xy_word[18]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \xy_word[19]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \xy_word[1]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \xy_word[20]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \xy_word[2]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \xy_word[3]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \xy_word[4]_i_1\ : label is "soft_lutpair31";
begin
  angle0 <= \^angle0\;
  command_error114_out <= \^command_error114_out\;
  \command_word[30]\ <= \^command_word[30]\;
  \count_reg[3]_0\(0) <= \^count_reg[3]_0\(0);
  used(0) <= \^used\(0);
\angle0[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^angle0\,
      I1 => angle01,
      O => stage2_valid_reg
    );
\blocked_cycles[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F8888888"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \rejected_count_reg[0]_0\,
      I3 => stage2_valid,
      I4 => \^used\(0),
      O => scan_active_reg_0
    );
\blocked_cycles[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => blocked_cycles_reg(0),
      O => \blocked_cycles[0]_i_3_n_0\
    );
\blocked_cycles[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[7]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(3),
      O => \blocked_cycles[0]_i_4_n_0\
    );
\blocked_cycles[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[7]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(2),
      O => \blocked_cycles[0]_i_5_n_0\
    );
\blocked_cycles[0]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[7]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(1),
      O => \blocked_cycles[0]_i_6_n_0\
    );
\blocked_cycles[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"45"
    )
        port map (
      I0 => blocked_cycles_reg(0),
      I1 => \input_peak[4]_i_4_n_0\,
      I2 => pending,
      O => \blocked_cycles[0]_i_7_n_0\
    );
\blocked_cycles[12]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[19]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(15),
      O => \blocked_cycles[12]_i_2_n_0\
    );
\blocked_cycles[12]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[19]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(14),
      O => \blocked_cycles[12]_i_3_n_0\
    );
\blocked_cycles[12]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[19]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(13),
      O => \blocked_cycles[12]_i_4_n_0\
    );
\blocked_cycles[12]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[15]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(12),
      O => \blocked_cycles[12]_i_5_n_0\
    );
\blocked_cycles[16]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[23]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(19),
      O => \blocked_cycles[16]_i_2_n_0\
    );
\blocked_cycles[16]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[23]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(18),
      O => \blocked_cycles[16]_i_3_n_0\
    );
\blocked_cycles[16]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[23]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(17),
      O => \blocked_cycles[16]_i_4_n_0\
    );
\blocked_cycles[16]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[19]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(16),
      O => \blocked_cycles[16]_i_5_n_0\
    );
\blocked_cycles[20]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[27]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(23),
      O => \blocked_cycles[20]_i_2_n_0\
    );
\blocked_cycles[20]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[27]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(22),
      O => \blocked_cycles[20]_i_3_n_0\
    );
\blocked_cycles[20]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[27]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(21),
      O => \blocked_cycles[20]_i_4_n_0\
    );
\blocked_cycles[20]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[23]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(20),
      O => \blocked_cycles[20]_i_5_n_0\
    );
\blocked_cycles[24]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[31]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(27),
      O => \blocked_cycles[24]_i_2_n_0\
    );
\blocked_cycles[24]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[31]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(26),
      O => \blocked_cycles[24]_i_3_n_0\
    );
\blocked_cycles[24]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[31]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(25),
      O => \blocked_cycles[24]_i_4_n_0\
    );
\blocked_cycles[24]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[27]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(24),
      O => \blocked_cycles[24]_i_5_n_0\
    );
\blocked_cycles[28]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => O(2),
      I2 => pending,
      I3 => blocked_cycles_reg(31),
      O => \blocked_cycles[28]_i_2_n_0\
    );
\blocked_cycles[28]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => O(1),
      I2 => pending,
      I3 => blocked_cycles_reg(30),
      O => \blocked_cycles[28]_i_3_n_0\
    );
\blocked_cycles[28]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => O(0),
      I2 => pending,
      I3 => blocked_cycles_reg(29),
      O => \blocked_cycles[28]_i_4_n_0\
    );
\blocked_cycles[28]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[31]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(28),
      O => \blocked_cycles[28]_i_5_n_0\
    );
\blocked_cycles[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[11]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(7),
      O => \blocked_cycles[4]_i_2_n_0\
    );
\blocked_cycles[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[11]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(6),
      O => \blocked_cycles[4]_i_3_n_0\
    );
\blocked_cycles[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[11]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(5),
      O => \blocked_cycles[4]_i_4_n_0\
    );
\blocked_cycles[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[7]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(4),
      O => \blocked_cycles[4]_i_5_n_0\
    );
\blocked_cycles[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[15]_0\(2),
      I2 => pending,
      I3 => blocked_cycles_reg(11),
      O => \blocked_cycles[8]_i_2_n_0\
    );
\blocked_cycles[8]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[15]_0\(1),
      I2 => pending,
      I3 => blocked_cycles_reg(10),
      O => \blocked_cycles[8]_i_3_n_0\
    );
\blocked_cycles[8]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[15]_0\(0),
      I2 => pending,
      I3 => blocked_cycles_reg(9),
      O => \blocked_cycles[8]_i_4_n_0\
    );
\blocked_cycles[8]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \blocked_cycles_reg[11]_0\(3),
      I2 => pending,
      I3 => blocked_cycles_reg(8),
      O => \blocked_cycles[8]_i_5_n_0\
    );
\blocked_cycles_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \blocked_cycles_reg[0]_i_2_n_0\,
      CO(2) => \blocked_cycles_reg[0]_i_2_n_1\,
      CO(1) => \blocked_cycles_reg[0]_i_2_n_2\,
      CO(0) => \blocked_cycles_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \blocked_cycles[0]_i_3_n_0\,
      O(3 downto 0) => \blocked_cycles_reg[0]\(3 downto 0),
      S(3) => \blocked_cycles[0]_i_4_n_0\,
      S(2) => \blocked_cycles[0]_i_5_n_0\,
      S(1) => \blocked_cycles[0]_i_6_n_0\,
      S(0) => \blocked_cycles[0]_i_7_n_0\
    );
\blocked_cycles_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[8]_i_1_n_0\,
      CO(3) => \blocked_cycles_reg[12]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[12]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[12]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[15]\(3 downto 0),
      S(3) => \blocked_cycles[12]_i_2_n_0\,
      S(2) => \blocked_cycles[12]_i_3_n_0\,
      S(1) => \blocked_cycles[12]_i_4_n_0\,
      S(0) => \blocked_cycles[12]_i_5_n_0\
    );
\blocked_cycles_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[12]_i_1_n_0\,
      CO(3) => \blocked_cycles_reg[16]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[16]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[16]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[19]\(3 downto 0),
      S(3) => \blocked_cycles[16]_i_2_n_0\,
      S(2) => \blocked_cycles[16]_i_3_n_0\,
      S(1) => \blocked_cycles[16]_i_4_n_0\,
      S(0) => \blocked_cycles[16]_i_5_n_0\
    );
\blocked_cycles_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[16]_i_1_n_0\,
      CO(3) => \blocked_cycles_reg[20]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[20]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[20]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[23]\(3 downto 0),
      S(3) => \blocked_cycles[20]_i_2_n_0\,
      S(2) => \blocked_cycles[20]_i_3_n_0\,
      S(1) => \blocked_cycles[20]_i_4_n_0\,
      S(0) => \blocked_cycles[20]_i_5_n_0\
    );
\blocked_cycles_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[20]_i_1_n_0\,
      CO(3) => \blocked_cycles_reg[24]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[24]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[24]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[27]\(3 downto 0),
      S(3) => \blocked_cycles[24]_i_2_n_0\,
      S(2) => \blocked_cycles[24]_i_3_n_0\,
      S(1) => \blocked_cycles[24]_i_4_n_0\,
      S(0) => \blocked_cycles[24]_i_5_n_0\
    );
\blocked_cycles_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[24]_i_1_n_0\,
      CO(3) => \NLW_blocked_cycles_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \blocked_cycles_reg[28]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[28]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[31]\(3 downto 0),
      S(3) => \blocked_cycles[28]_i_2_n_0\,
      S(2) => \blocked_cycles[28]_i_3_n_0\,
      S(1) => \blocked_cycles[28]_i_4_n_0\,
      S(0) => \blocked_cycles[28]_i_5_n_0\
    );
\blocked_cycles_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[0]_i_2_n_0\,
      CO(3) => \blocked_cycles_reg[4]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[4]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[4]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[7]\(3 downto 0),
      S(3) => \blocked_cycles[4]_i_2_n_0\,
      S(2) => \blocked_cycles[4]_i_3_n_0\,
      S(1) => \blocked_cycles[4]_i_4_n_0\,
      S(0) => \blocked_cycles[4]_i_5_n_0\
    );
\blocked_cycles_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[4]_i_1_n_0\,
      CO(3) => \blocked_cycles_reg[8]_i_1_n_0\,
      CO(2) => \blocked_cycles_reg[8]_i_1_n_1\,
      CO(1) => \blocked_cycles_reg[8]_i_1_n_2\,
      CO(0) => \blocked_cycles_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \blocked_cycles_reg[11]\(3 downto 0),
      S(3) => \blocked_cycles[8]_i_2_n_0\,
      S(2) => \blocked_cycles[8]_i_3_n_0\,
      S(1) => \blocked_cycles[8]_i_4_n_0\,
      S(0) => \blocked_cycles[8]_i_5_n_0\
    );
command_error_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F000F7F0"
    )
        port map (
      I0 => \^count_reg[3]_0\(0),
      I1 => \rejected_count_reg[0]_0\,
      I2 => command_word(7),
      I3 => command_word(6),
      I4 => command_word(5),
      O => scan_active_reg
    );
\count[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => output_used(0),
      O => \count[0]_i_1__0_n_0\
    );
\count[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0F00F0F0F0EF0"
    )
        port map (
      I0 => output_used(3),
      I1 => output_used(2),
      I2 => output_used(1),
      I3 => out_read,
      I4 => \wr_pointer[3]_i_4__0_n_0\,
      I5 => output_used(0),
      O => \count[1]_i_1__0_n_0\
    );
\count[2]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC03FF00FF0003EC"
    )
        port map (
      I0 => output_used(3),
      I1 => \wr_pointer[3]_i_4__0_n_0\,
      I2 => out_read,
      I3 => output_used(2),
      I4 => output_used(1),
      I5 => output_used(0),
      O => \count[2]_i_1__0_n_0\
    );
\count[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E1F0F0F0F0F0F01A"
    )
        port map (
      I0 => \wr_pointer[3]_i_4__0_n_0\,
      I1 => out_read,
      I2 => output_used(3),
      I3 => output_used(0),
      I4 => output_used(2),
      I5 => output_used(1),
      O => \count[3]_i_1__0_n_0\
    );
\count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF6A00C0"
    )
        port map (
      I0 => \count[4]_i_3__0_n_0\,
      I1 => \rejected_count_reg[0]_0\,
      I2 => stage2_valid,
      I3 => \^used\(0),
      I4 => out_read,
      O => \count[4]_i_1_n_0\
    );
\count[4]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0080FFFF"
    )
        port map (
      I0 => command_word(7),
      I1 => pending,
      I2 => command_word(5),
      I3 => command_word(6),
      I4 => reset_n,
      O => \^command_word[30]\
    );
\count[4]_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAEBEBEB"
    )
        port map (
      I0 => \count[4]_i_4__0_n_0\,
      I1 => \^used\(0),
      I2 => \count[4]_i_3__0_n_0\,
      I3 => stage2_valid,
      I4 => \rejected_count_reg[0]_0\,
      O => \count[4]_i_2__0_n_0\
    );
\count[4]_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => output_used(0),
      I1 => output_used(1),
      I2 => output_used(2),
      I3 => output_used(3),
      O => \count[4]_i_3__0_n_0\
    );
\count[4]_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000020000000"
    )
        port map (
      I0 => output_used(3),
      I1 => out_read,
      I2 => stage2_valid,
      I3 => \rejected_count_reg[0]_0\,
      I4 => output_used(0),
      I5 => \count[4]_i_5_n_0\,
      O => \count[4]_i_4__0_n_0\
    );
\count[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => output_used(1),
      I1 => output_used(2),
      O => \count[4]_i_5_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_1_n_0\,
      D => \count[0]_i_1__0_n_0\,
      Q => output_used(0),
      R => \^command_word[30]\
    );
\count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_1_n_0\,
      D => \count[1]_i_1__0_n_0\,
      Q => output_used(1),
      R => \^command_word[30]\
    );
\count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_1_n_0\,
      D => \count[2]_i_1__0_n_0\,
      Q => output_used(2),
      R => \^command_word[30]\
    );
\count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_1_n_0\,
      D => \count[3]_i_1__0_n_0\,
      Q => output_used(3),
      R => \^command_word[30]\
    );
\count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[4]_i_1_n_0\,
      D => \count[4]_i_2__0_n_0\,
      Q => \^used\(0),
      R => \^command_word[30]\
    );
\input_peak[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \input_peak_reg[4]\(0),
      O => \count_reg[4]_2\(0)
    );
\input_peak[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \input_peak_reg[4]\(1),
      O => \count_reg[4]_2\(1)
    );
\input_peak[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \input_peak_reg[4]\(2),
      O => \count_reg[4]_2\(2)
    );
\input_peak[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \input_peak_reg[4]\(3),
      O => \count_reg[4]_2\(3)
    );
\input_peak[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => input_peak,
      O => \command_word[30]_4\(0)
    );
\input_peak[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \input_peak_reg[4]\(4),
      O => \count_reg[4]_2\(4)
    );
\input_peak[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => command_word(6),
      I1 => command_word(7),
      I2 => command_word(5),
      I3 => \^command_error114_out\,
      O => \input_peak[4]_i_4_n_0\
    );
\last_flags[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"888F8880"
    )
        port map (
      I0 => command_word(6),
      I1 => oldest_result(32),
      I2 => \last_flags[1]_i_2_n_0\,
      I3 => \last_flags[1]_i_3_n_0\,
      I4 => status_word(0),
      O => \command_word[29]\
    );
\last_flags[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"888F8880"
    )
        port map (
      I0 => command_word(6),
      I1 => oldest_result(33),
      I2 => \last_flags[1]_i_2_n_0\,
      I3 => \last_flags[1]_i_3_n_0\,
      I4 => status_word(1),
      O => \command_word[29]_0\
    );
\last_flags[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => \^count_reg[3]_0\(0),
      I1 => \rejected_count_reg[0]_0\,
      I2 => command_word(7),
      I3 => command_word(5),
      I4 => command_word(6),
      I5 => pending,
      O => \last_flags[1]_i_2_n_0\
    );
\last_flags[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40404000"
    )
        port map (
      I0 => command_word(6),
      I1 => command_word(5),
      I2 => pending,
      I3 => \^command_error114_out\,
      I4 => command_word(7),
      O => \last_flags[1]_i_3_n_0\
    );
memory_reg_0_15_0_5: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(1 downto 0),
      DIB(1 downto 0) => result_word(3 downto 2),
      DIC(1 downto 0) => result_word(5 downto 4),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(1 downto 0),
      DOB(1 downto 0) => oldest_result(3 downto 2),
      DOC(1 downto 0) => oldest_result(5 downto 4),
      DOD(1 downto 0) => NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
\memory_reg_0_15_0_5_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => stage2_valid,
      I2 => \^used\(0),
      I3 => \^command_word[30]\,
      O => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_0_5_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(1),
      O => result_word(1)
    );
memory_reg_0_15_0_5_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(0),
      O => result_word(0)
    );
memory_reg_0_15_0_5_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(3),
      O => result_word(3)
    );
memory_reg_0_15_0_5_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(2),
      O => result_word(2)
    );
memory_reg_0_15_0_5_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(5),
      O => result_word(5)
    );
memory_reg_0_15_0_5_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(4),
      O => result_word(4)
    );
memory_reg_0_15_12_17: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(13 downto 12),
      DIB(1 downto 0) => result_word(15 downto 14),
      DIC(1 downto 0) => result_word(17 downto 16),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(13 downto 12),
      DOB(1 downto 0) => oldest_result(15 downto 14),
      DOC(1 downto 0) => oldest_result(17 downto 16),
      DOD(1 downto 0) => NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_12_17_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(13),
      O => result_word(13)
    );
memory_reg_0_15_12_17_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(12),
      O => result_word(12)
    );
memory_reg_0_15_12_17_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(15),
      O => result_word(15)
    );
memory_reg_0_15_12_17_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(14),
      O => result_word(14)
    );
memory_reg_0_15_12_17_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(1),
      O => result_word(17)
    );
memory_reg_0_15_12_17_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(0),
      O => result_word(16)
    );
memory_reg_0_15_18_23: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(19 downto 18),
      DIB(1 downto 0) => result_word(21 downto 20),
      DIC(1 downto 0) => result_word(23 downto 22),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(19 downto 18),
      DOB(1 downto 0) => oldest_result(21 downto 20),
      DOC(1 downto 0) => oldest_result(23 downto 22),
      DOD(1 downto 0) => NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_18_23_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(3),
      O => result_word(19)
    );
memory_reg_0_15_18_23_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(2),
      O => result_word(18)
    );
memory_reg_0_15_18_23_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(5),
      O => result_word(21)
    );
memory_reg_0_15_18_23_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(4),
      O => result_word(20)
    );
memory_reg_0_15_18_23_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(7),
      O => result_word(23)
    );
memory_reg_0_15_18_23_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(6),
      O => result_word(22)
    );
memory_reg_0_15_24_29: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(25 downto 24),
      DIB(1 downto 0) => result_word(27 downto 26),
      DIC(1 downto 0) => result_word(29 downto 28),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(25 downto 24),
      DOB(1 downto 0) => oldest_result(27 downto 26),
      DOC(1 downto 0) => oldest_result(29 downto 28),
      DOD(1 downto 0) => NLW_memory_reg_0_15_24_29_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_24_29_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(9),
      O => result_word(25)
    );
memory_reg_0_15_24_29_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(8),
      O => result_word(24)
    );
memory_reg_0_15_24_29_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(11),
      O => result_word(27)
    );
memory_reg_0_15_24_29_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(10),
      O => result_word(26)
    );
memory_reg_0_15_24_29_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(13),
      O => result_word(29)
    );
memory_reg_0_15_24_29_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(12),
      O => result_word(28)
    );
memory_reg_0_15_30_33: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(31 downto 30),
      DIB(1) => result_word(33),
      DIB(0) => packed120_out,
      DIC(1 downto 0) => B"00",
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(31 downto 30),
      DOB(1 downto 0) => oldest_result(33 downto 32),
      DOC(1 downto 0) => NLW_memory_reg_0_15_30_33_DOC_UNCONNECTED(1 downto 0),
      DOD(1 downto 0) => NLW_memory_reg_0_15_30_33_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_30_33_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(15),
      O => result_word(31)
    );
memory_reg_0_15_30_33_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(8),
      I1 => \min_distance_reg[3][15]\(8),
      I2 => \min_distance_reg[3][15]\(9),
      I3 => memory_reg_0_15_30_33_i_5_0(9),
      O => memory_reg_0_15_30_33_i_10_n_0
    );
memory_reg_0_15_30_33_i_11: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(15),
      I1 => memory_reg_0_15_30_33_i_5_0(15),
      I2 => memory_reg_0_15_30_33_i_5_0(14),
      I3 => \min_distance_reg[3][15]\(14),
      O => memory_reg_0_15_30_33_i_11_n_0
    );
memory_reg_0_15_30_33_i_12: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(13),
      I1 => memory_reg_0_15_30_33_i_5_0(13),
      I2 => memory_reg_0_15_30_33_i_5_0(12),
      I3 => \min_distance_reg[3][15]\(12),
      O => memory_reg_0_15_30_33_i_12_n_0
    );
memory_reg_0_15_30_33_i_13: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(11),
      I1 => memory_reg_0_15_30_33_i_5_0(11),
      I2 => memory_reg_0_15_30_33_i_5_0(10),
      I3 => \min_distance_reg[3][15]\(10),
      O => memory_reg_0_15_30_33_i_13_n_0
    );
memory_reg_0_15_30_33_i_14: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(9),
      I1 => memory_reg_0_15_30_33_i_5_0(9),
      I2 => memory_reg_0_15_30_33_i_5_0(8),
      I3 => \min_distance_reg[3][15]\(8),
      O => memory_reg_0_15_30_33_i_14_n_0
    );
memory_reg_0_15_30_33_i_15: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(6),
      I1 => \min_distance_reg[3][15]\(6),
      I2 => \min_distance_reg[3][15]\(7),
      I3 => memory_reg_0_15_30_33_i_5_0(7),
      O => memory_reg_0_15_30_33_i_15_n_0
    );
memory_reg_0_15_30_33_i_16: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(4),
      I1 => \min_distance_reg[3][15]\(4),
      I2 => \min_distance_reg[3][15]\(5),
      I3 => memory_reg_0_15_30_33_i_5_0(5),
      O => memory_reg_0_15_30_33_i_16_n_0
    );
memory_reg_0_15_30_33_i_17: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(2),
      I1 => \min_distance_reg[3][15]\(2),
      I2 => \min_distance_reg[3][15]\(3),
      I3 => memory_reg_0_15_30_33_i_5_0(3),
      O => memory_reg_0_15_30_33_i_17_n_0
    );
memory_reg_0_15_30_33_i_18: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(0),
      I1 => \min_distance_reg[3][15]\(0),
      I2 => \min_distance_reg[3][15]\(1),
      I3 => memory_reg_0_15_30_33_i_5_0(1),
      O => memory_reg_0_15_30_33_i_18_n_0
    );
memory_reg_0_15_30_33_i_19: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(7),
      I1 => memory_reg_0_15_30_33_i_5_0(7),
      I2 => memory_reg_0_15_30_33_i_5_0(6),
      I3 => \min_distance_reg[3][15]\(6),
      O => memory_reg_0_15_30_33_i_19_n_0
    );
memory_reg_0_15_30_33_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => P(14),
      O => result_word(30)
    );
memory_reg_0_15_30_33_i_20: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(5),
      I1 => memory_reg_0_15_30_33_i_5_0(5),
      I2 => memory_reg_0_15_30_33_i_5_0(4),
      I3 => \min_distance_reg[3][15]\(4),
      O => memory_reg_0_15_30_33_i_20_n_0
    );
memory_reg_0_15_30_33_i_21: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(3),
      I1 => memory_reg_0_15_30_33_i_5_0(3),
      I2 => memory_reg_0_15_30_33_i_5_0(2),
      I3 => \min_distance_reg[3][15]\(2),
      O => memory_reg_0_15_30_33_i_21_n_0
    );
memory_reg_0_15_30_33_i_22: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \min_distance_reg[3][15]\(1),
      I1 => memory_reg_0_15_30_33_i_5_0(1),
      I2 => memory_reg_0_15_30_33_i_5_0(0),
      I3 => \min_distance_reg[3][15]\(0),
      O => memory_reg_0_15_30_33_i_22_n_0
    );
memory_reg_0_15_30_33_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => packed1,
      I1 => \meta2_reg[in_range]__0\,
      I2 => stage2_valid,
      I3 => \min_distance_reg[1][0]\(1),
      I4 => \min_distance_reg[1][0]\(0),
      O => result_word(33)
    );
memory_reg_0_15_30_33_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \meta2_reg[in_range]__0\,
      I1 => stage2_valid,
      O => packed120_out
    );
memory_reg_0_15_30_33_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => memory_reg_0_15_30_33_i_6_n_0,
      CO(3) => packed1,
      CO(2) => memory_reg_0_15_30_33_i_5_n_1,
      CO(1) => memory_reg_0_15_30_33_i_5_n_2,
      CO(0) => memory_reg_0_15_30_33_i_5_n_3,
      CYINIT => '0',
      DI(3) => memory_reg_0_15_30_33_i_7_n_0,
      DI(2) => memory_reg_0_15_30_33_i_8_n_0,
      DI(1) => memory_reg_0_15_30_33_i_9_n_0,
      DI(0) => memory_reg_0_15_30_33_i_10_n_0,
      O(3 downto 0) => NLW_memory_reg_0_15_30_33_i_5_O_UNCONNECTED(3 downto 0),
      S(3) => memory_reg_0_15_30_33_i_11_n_0,
      S(2) => memory_reg_0_15_30_33_i_12_n_0,
      S(1) => memory_reg_0_15_30_33_i_13_n_0,
      S(0) => memory_reg_0_15_30_33_i_14_n_0
    );
memory_reg_0_15_30_33_i_6: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => memory_reg_0_15_30_33_i_6_n_0,
      CO(2) => memory_reg_0_15_30_33_i_6_n_1,
      CO(1) => memory_reg_0_15_30_33_i_6_n_2,
      CO(0) => memory_reg_0_15_30_33_i_6_n_3,
      CYINIT => '1',
      DI(3) => memory_reg_0_15_30_33_i_15_n_0,
      DI(2) => memory_reg_0_15_30_33_i_16_n_0,
      DI(1) => memory_reg_0_15_30_33_i_17_n_0,
      DI(0) => memory_reg_0_15_30_33_i_18_n_0,
      O(3 downto 0) => NLW_memory_reg_0_15_30_33_i_6_O_UNCONNECTED(3 downto 0),
      S(3) => memory_reg_0_15_30_33_i_19_n_0,
      S(2) => memory_reg_0_15_30_33_i_20_n_0,
      S(1) => memory_reg_0_15_30_33_i_21_n_0,
      S(0) => memory_reg_0_15_30_33_i_22_n_0
    );
memory_reg_0_15_30_33_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(14),
      I1 => \min_distance_reg[3][15]\(14),
      I2 => \min_distance_reg[3][15]\(15),
      I3 => memory_reg_0_15_30_33_i_5_0(15),
      O => memory_reg_0_15_30_33_i_7_n_0
    );
memory_reg_0_15_30_33_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(12),
      I1 => \min_distance_reg[3][15]\(12),
      I2 => \min_distance_reg[3][15]\(13),
      I3 => memory_reg_0_15_30_33_i_5_0(13),
      O => memory_reg_0_15_30_33_i_8_n_0
    );
memory_reg_0_15_30_33_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => memory_reg_0_15_30_33_i_5_0(10),
      I1 => \min_distance_reg[3][15]\(10),
      I2 => \min_distance_reg[3][15]\(11),
      I3 => memory_reg_0_15_30_33_i_5_0(11),
      O => memory_reg_0_15_30_33_i_9_n_0
    );
memory_reg_0_15_6_11: unisim.vcomponents.RAM32M
     port map (
      ADDRA(4) => '0',
      ADDRA(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRA(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRA(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRA(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRB(4) => '0',
      ADDRB(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRB(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRB(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRB(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRC(4) => '0',
      ADDRC(3) => \rd_pointer_reg_n_0_[3]\,
      ADDRC(2) => \rd_pointer_reg_n_0_[2]\,
      ADDRC(1) => \rd_pointer_reg_n_0_[1]\,
      ADDRC(0) => \rd_pointer_reg_n_0_[0]\,
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => pointer(3 downto 0),
      DIA(1 downto 0) => result_word(7 downto 6),
      DIB(1 downto 0) => result_word(9 downto 8),
      DIC(1 downto 0) => result_word(11 downto 10),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => oldest_result(7 downto 6),
      DOB(1 downto 0) => oldest_result(9 downto 8),
      DOC(1 downto 0) => oldest_result(11 downto 10),
      DOD(1 downto 0) => NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED(1 downto 0),
      WCLK => clk,
      WE => \memory_reg_0_15_0_5_i_1__0_n_0\
    );
memory_reg_0_15_6_11_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(7),
      O => result_word(7)
    );
memory_reg_0_15_6_11_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(6),
      O => result_word(6)
    );
memory_reg_0_15_6_11_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(9),
      O => result_word(9)
    );
memory_reg_0_15_6_11_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(8),
      O => result_word(8)
    );
memory_reg_0_15_6_11_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(11),
      O => result_word(11)
    );
memory_reg_0_15_6_11_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stage2_valid,
      I1 => \meta2_reg[in_range]__0\,
      I2 => memory_reg_0_15_12_17_0(10),
      O => result_word(10)
    );
\meta0[distance_mm][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15000000"
    )
        port map (
      I0 => \^command_word[30]\,
      I1 => stage2_valid,
      I2 => \^used\(0),
      I3 => \rejected_count_reg[0]_0\,
      I4 => in_available,
      O => \^angle0\
    );
\meta1[sector][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15000000"
    )
        port map (
      I0 => \^command_word[30]\,
      I1 => stage2_valid,
      I2 => \^used\(0),
      I3 => \rejected_count_reg[0]_0\,
      I4 => stage0_valid,
      O => coeff1
    );
\meta2[sector][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15000000"
    )
        port map (
      I0 => \^command_word[30]\,
      I1 => stage2_valid,
      I2 => \^used\(0),
      I3 => \rejected_count_reg[0]_0\,
      I4 => stage1_valid,
      O => \meta2[in_range]\
    );
\min_distance[0][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"888888F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance[2][15]_i_4_n_0\,
      I3 => \min_distance_reg[1][0]\(1),
      I4 => \min_distance_reg[1][0]\(0),
      O => \meta2_reg[sector][1]_1\(0)
    );
\min_distance[1][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8F888888"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[1][0]\(1),
      I3 => \min_distance_reg[1][0]\(0),
      I4 => \min_distance[2][15]_i_4_n_0\,
      O => \meta2_reg[sector][1]\(0)
    );
\min_distance[2][0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(0),
      O => \meta2_reg[distance_mm][15]\(0)
    );
\min_distance[2][10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(10),
      O => \meta2_reg[distance_mm][15]\(10)
    );
\min_distance[2][11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(11),
      O => \meta2_reg[distance_mm][15]\(11)
    );
\min_distance[2][12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(12),
      O => \meta2_reg[distance_mm][15]\(12)
    );
\min_distance[2][13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(13),
      O => \meta2_reg[distance_mm][15]\(13)
    );
\min_distance[2][14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(14),
      O => \meta2_reg[distance_mm][15]\(14)
    );
\min_distance[2][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8F888888"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[1][0]\(0),
      I3 => \min_distance_reg[1][0]\(1),
      I4 => \min_distance[2][15]_i_4_n_0\,
      O => \meta2_reg[sector][0]\(0)
    );
\min_distance[2][15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(15),
      O => \meta2_reg[distance_mm][15]\(15)
    );
\min_distance[2][15]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => command_word(7),
      I1 => command_word(6),
      I2 => command_word(5),
      I3 => \^command_error114_out\,
      O => \min_distance[2][15]_i_3_n_0\
    );
\min_distance[2][15]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => stage2_valid,
      I1 => \^used\(0),
      I2 => \meta2_reg[in_range]__0\,
      I3 => \rejected_count_reg[0]_0\,
      I4 => CO(0),
      O => \min_distance[2][15]_i_4_n_0\
    );
\min_distance[2][1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(1),
      O => \meta2_reg[distance_mm][15]\(1)
    );
\min_distance[2][2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(2),
      O => \meta2_reg[distance_mm][15]\(2)
    );
\min_distance[2][3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(3),
      O => \meta2_reg[distance_mm][15]\(3)
    );
\min_distance[2][4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(4),
      O => \meta2_reg[distance_mm][15]\(4)
    );
\min_distance[2][5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(5),
      O => \meta2_reg[distance_mm][15]\(5)
    );
\min_distance[2][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(6),
      O => \meta2_reg[distance_mm][15]\(6)
    );
\min_distance[2][7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(7),
      O => \meta2_reg[distance_mm][15]\(7)
    );
\min_distance[2][8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(8),
      O => \meta2_reg[distance_mm][15]\(8)
    );
\min_distance[2][9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance_reg[3][15]\(9),
      O => \meta2_reg[distance_mm][15]\(9)
    );
\min_distance[3][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F8888888"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => \min_distance[2][15]_i_4_n_0\,
      I3 => \min_distance_reg[1][0]\(1),
      I4 => \min_distance_reg[1][0]\(0),
      O => \meta2_reg[sector][1]_0\(0)
    );
\output_peak[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => output_used(0),
      O => \count_reg[4]_1\(0)
    );
\output_peak[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => output_used(1),
      O => \count_reg[4]_1\(1)
    );
\output_peak[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => output_used(2),
      O => \count_reg[4]_1\(2)
    );
\output_peak[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => output_used(3),
      O => \count_reg[4]_1\(3)
    );
\output_peak[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => output_peak,
      O => \command_word[30]_3\(0)
    );
\output_peak[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => \^used\(0),
      O => \count_reg[4]_1\(4)
    );
\output_peak[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80A80000AAAA80A8"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => \output_peak[4]_i_4_n_0\,
      I2 => output_used(3),
      I3 => \output_peak_reg[0]\(3),
      I4 => \^used\(0),
      I5 => \output_peak_reg[0]\(4),
      O => output_peak
    );
\output_peak[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"44D444D4D4DD44D4"
    )
        port map (
      I0 => \output_peak_reg[0]\(2),
      I1 => output_used(2),
      I2 => output_used(1),
      I3 => \output_peak_reg[0]\(1),
      I4 => output_used(0),
      I5 => \output_peak_reg[0]\(0),
      O => \output_peak[4]_i_4_n_0\
    );
\rd_pointer[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF0080"
    )
        port map (
      I0 => \^count_reg[3]_0\(0),
      I1 => out_read,
      I2 => \rd_pointer_reg_n_0_[3]\,
      I3 => \rd_pointer[0]_i_5__0_n_0\,
      I4 => \^command_word[30]\,
      O => \rd_pointer[0]_i_1__0_n_0\
    );
\rd_pointer[0]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000000"
    )
        port map (
      I0 => \^used\(0),
      I1 => output_used(0),
      I2 => output_used(1),
      I3 => output_used(2),
      I4 => output_used(3),
      I5 => out_read,
      O => do_read
    );
\rd_pointer[0]_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[0]\,
      O => \rd_pointer[0]_i_3__0_n_0\
    );
\rd_pointer[0]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => command_word(6),
      I1 => command_word(5),
      I2 => command_word(7),
      I3 => pending,
      I4 => \rejected_count_reg[0]_0\,
      O => out_read
    );
\rd_pointer[0]_i_4__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"70"
    )
        port map (
      I0 => stage2_valid,
      I1 => \^used\(0),
      I2 => \rejected_count_reg[0]_0\,
      O => in_read
    );
\rd_pointer[0]_i_5__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[1]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[2]\,
      O => \rd_pointer[0]_i_5__0_n_0\
    );
\rd_pointer[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[0]\,
      I1 => \rd_pointer_reg_n_0_[1]\,
      O => \rd_pointer[1]_i_1__0_n_0\
    );
\rd_pointer[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[1]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[2]\,
      O => \rd_pointer[2]_i_1__0_n_0\
    );
\rd_pointer[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \rd_pointer_reg_n_0_[2]\,
      I1 => \rd_pointer_reg_n_0_[0]\,
      I2 => \rd_pointer_reg_n_0_[1]\,
      I3 => \rd_pointer_reg_n_0_[3]\,
      O => \rd_pointer[3]_i_1__0_n_0\
    );
\rd_pointer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[0]_i_3__0_n_0\,
      Q => \rd_pointer_reg_n_0_[0]\,
      R => \rd_pointer[0]_i_1__0_n_0\
    );
\rd_pointer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[1]_i_1__0_n_0\,
      Q => \rd_pointer_reg_n_0_[1]\,
      R => \rd_pointer[0]_i_1__0_n_0\
    );
\rd_pointer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[2]_i_1__0_n_0\,
      Q => \rd_pointer_reg_n_0_[2]\,
      R => \rd_pointer[0]_i_1__0_n_0\
    );
\rd_pointer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_read,
      D => \rd_pointer[3]_i_1__0_n_0\,
      Q => \rd_pointer_reg_n_0_[3]\,
      R => \rd_pointer[0]_i_1__0_n_0\
    );
\rejected_count[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF100010001000"
    )
        port map (
      I0 => \^used\(0),
      I1 => \meta2_reg[in_range]__0\,
      I2 => \rejected_count_reg[0]_0\,
      I3 => stage2_valid,
      I4 => \min_distance[2][15]_i_3_n_0\,
      I5 => pending,
      O => \count_reg[4]_0\
    );
\rejected_count[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => rejected_count_reg(0),
      O => \rejected_count[0]_i_3_n_0\
    );
\rejected_count[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[7]_0\(2),
      I2 => pending,
      I3 => rejected_count_reg(3),
      O => \rejected_count[0]_i_4_n_0\
    );
\rejected_count[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[7]_0\(1),
      I2 => pending,
      I3 => rejected_count_reg(2),
      O => \rejected_count[0]_i_5_n_0\
    );
\rejected_count[0]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[7]_0\(0),
      I2 => pending,
      I3 => rejected_count_reg(1),
      O => \rejected_count[0]_i_6_n_0\
    );
\rejected_count[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"45"
    )
        port map (
      I0 => rejected_count_reg(0),
      I1 => \input_peak[4]_i_4_n_0\,
      I2 => pending,
      O => \rejected_count[0]_i_7_n_0\
    );
\rejected_count[12]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_0\(2),
      I2 => pending,
      I3 => rejected_count_reg(15),
      O => \rejected_count[12]_i_2_n_0\
    );
\rejected_count[12]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_0\(1),
      I2 => pending,
      I3 => rejected_count_reg(14),
      O => \rejected_count[12]_i_3_n_0\
    );
\rejected_count[12]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_0\(0),
      I2 => pending,
      I3 => rejected_count_reg(13),
      O => \rejected_count[12]_i_4_n_0\
    );
\rejected_count[12]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_1\(3),
      I2 => pending,
      I3 => rejected_count_reg(12),
      O => \rejected_count[12]_i_5_n_0\
    );
\rejected_count[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[11]_0\(2),
      I2 => pending,
      I3 => rejected_count_reg(7),
      O => \rejected_count[4]_i_2_n_0\
    );
\rejected_count[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[11]_0\(1),
      I2 => pending,
      I3 => rejected_count_reg(6),
      O => \rejected_count[4]_i_3_n_0\
    );
\rejected_count[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[11]_0\(0),
      I2 => pending,
      I3 => rejected_count_reg(5),
      O => \rejected_count[4]_i_4_n_0\
    );
\rejected_count[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[7]_0\(3),
      I2 => pending,
      I3 => rejected_count_reg(4),
      O => \rejected_count[4]_i_5_n_0\
    );
\rejected_count[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_1\(2),
      I2 => pending,
      I3 => rejected_count_reg(11),
      O => \rejected_count[8]_i_2_n_0\
    );
\rejected_count[8]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_1\(1),
      I2 => pending,
      I3 => rejected_count_reg(10),
      O => \rejected_count[8]_i_3_n_0\
    );
\rejected_count[8]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[15]_1\(0),
      I2 => pending,
      I3 => rejected_count_reg(9),
      O => \rejected_count[8]_i_4_n_0\
    );
\rejected_count[8]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \rejected_count_reg[11]_0\(3),
      I2 => pending,
      I3 => rejected_count_reg(8),
      O => \rejected_count[8]_i_5_n_0\
    );
\rejected_count_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \rejected_count_reg[0]_i_2_n_0\,
      CO(2) => \rejected_count_reg[0]_i_2_n_1\,
      CO(1) => \rejected_count_reg[0]_i_2_n_2\,
      CO(0) => \rejected_count_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \rejected_count[0]_i_3_n_0\,
      O(3 downto 0) => \rejected_count_reg[0]\(3 downto 0),
      S(3) => \rejected_count[0]_i_4_n_0\,
      S(2) => \rejected_count[0]_i_5_n_0\,
      S(1) => \rejected_count[0]_i_6_n_0\,
      S(0) => \rejected_count[0]_i_7_n_0\
    );
\rejected_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[8]_i_1_n_0\,
      CO(3) => \NLW_rejected_count_reg[12]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \rejected_count_reg[12]_i_1_n_1\,
      CO(1) => \rejected_count_reg[12]_i_1_n_2\,
      CO(0) => \rejected_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \rejected_count_reg[15]\(3 downto 0),
      S(3) => \rejected_count[12]_i_2_n_0\,
      S(2) => \rejected_count[12]_i_3_n_0\,
      S(1) => \rejected_count[12]_i_4_n_0\,
      S(0) => \rejected_count[12]_i_5_n_0\
    );
\rejected_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[0]_i_2_n_0\,
      CO(3) => \rejected_count_reg[4]_i_1_n_0\,
      CO(2) => \rejected_count_reg[4]_i_1_n_1\,
      CO(1) => \rejected_count_reg[4]_i_1_n_2\,
      CO(0) => \rejected_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \rejected_count_reg[7]\(3 downto 0),
      S(3) => \rejected_count[4]_i_2_n_0\,
      S(2) => \rejected_count[4]_i_3_n_0\,
      S(1) => \rejected_count[4]_i_4_n_0\,
      S(0) => \rejected_count[4]_i_5_n_0\
    );
\rejected_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[4]_i_1_n_0\,
      CO(3) => \rejected_count_reg[8]_i_1_n_0\,
      CO(2) => \rejected_count_reg[8]_i_1_n_1\,
      CO(1) => \rejected_count_reg[8]_i_1_n_2\,
      CO(0) => \rejected_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \rejected_count_reg[11]\(3 downto 0),
      S(3) => \rejected_count[8]_i_2_n_0\,
      S(2) => \rejected_count[8]_i_3_n_0\,
      S(1) => \rejected_count[8]_i_4_n_0\,
      S(0) => \rejected_count[8]_i_5_n_0\
    );
stage0_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AEEEA222"
    )
        port map (
      I0 => stage0_valid,
      I1 => \rejected_count_reg[0]_0\,
      I2 => \^used\(0),
      I3 => stage2_valid,
      I4 => in_available,
      I5 => \^command_word[30]\,
      O => stage0_valid_reg
    );
stage1_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AEEEA222"
    )
        port map (
      I0 => stage1_valid,
      I1 => \rejected_count_reg[0]_0\,
      I2 => \^used\(0),
      I3 => stage2_valid,
      I4 => stage0_valid,
      I5 => \^command_word[30]\,
      O => stage1_valid_reg
    );
stage2_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FAD0"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => \^used\(0),
      I2 => stage2_valid,
      I3 => stage1_valid,
      I4 => \^command_word[30]\,
      O => scan_active_reg_1
    );
\status_word[29]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => output_used(3),
      I1 => output_used(2),
      I2 => output_used(1),
      I3 => output_used(0),
      I4 => \^used\(0),
      O => \^count_reg[3]_0\(0)
    );
\threshold_mm[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => command_word(7),
      I1 => pending,
      I2 => command_word(5),
      I3 => command_word(6),
      I4 => \^command_error114_out\,
      O => \command_word[30]_0\(0)
    );
\threshold_mm[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002000000020002"
    )
        port map (
      I0 => \threshold_mm[15]_i_3_n_0\,
      I1 => \threshold_mm_reg[0]\,
      I2 => command_word(4),
      I3 => command_word(3),
      I4 => \threshold_mm_reg[0]_0\,
      I5 => command_word(2),
      O => \^command_error114_out\
    );
\threshold_mm[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \^count_reg[3]_0\(0),
      I1 => stage1_valid,
      I2 => stage0_valid,
      I3 => stage2_valid,
      I4 => in_available,
      I5 => \rejected_count_reg[0]_0\,
      O => \threshold_mm[15]_i_3_n_0\
    );
\valid_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0B"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => Q(0),
      O => D(0)
    );
\valid_count[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(9),
      O => D(10)
    );
\valid_count[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(10),
      O => D(11)
    );
\valid_count[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(11),
      O => D(12)
    );
\valid_count[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(12),
      O => D(13)
    );
\valid_count[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(13),
      O => D(14)
    );
\valid_count[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF080008000800"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => \meta2_reg[in_range]__0\,
      I2 => \^used\(0),
      I3 => stage2_valid,
      I4 => \min_distance[2][15]_i_3_n_0\,
      I5 => pending,
      O => E(0)
    );
\valid_count[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(14),
      O => D(15)
    );
\valid_count[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(0),
      O => D(1)
    );
\valid_count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(1),
      O => D(2)
    );
\valid_count[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(2),
      O => D(3)
    );
\valid_count[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(3),
      O => D(4)
    );
\valid_count[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(4),
      O => D(5)
    );
\valid_count[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(5),
      O => D(6)
    );
\valid_count[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(6),
      O => D(7)
    );
\valid_count[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(7),
      O => D(8)
    );
\valid_count[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B0"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => plusOp(8),
      O => D(9)
    );
\work_cycles[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \min_distance[2][15]_i_3_n_0\,
      I1 => pending,
      I2 => work_cycles,
      O => \command_word[30]_2\
    );
\work_cycles[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"22AA22AA22AA22A0"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => \^used\(0),
      I2 => in_available,
      I3 => stage2_valid,
      I4 => stage0_valid,
      I5 => stage1_valid,
      O => work_cycles
    );
\work_cycles[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => pending,
      I2 => work_cycles_reg(0),
      O => \work_cycles[0]_i_4_n_0\
    );
\work_cycles[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[7]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(3),
      O => \work_cycles[0]_i_5_n_0\
    );
\work_cycles[0]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[7]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(2),
      O => \work_cycles[0]_i_6_n_0\
    );
\work_cycles[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[7]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(1),
      O => \work_cycles[0]_i_7_n_0\
    );
\work_cycles[0]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"45"
    )
        port map (
      I0 => work_cycles_reg(0),
      I1 => \input_peak[4]_i_4_n_0\,
      I2 => pending,
      O => \work_cycles[0]_i_8_n_0\
    );
\work_cycles[12]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[19]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(15),
      O => \work_cycles[12]_i_2_n_0\
    );
\work_cycles[12]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[19]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(14),
      O => \work_cycles[12]_i_3_n_0\
    );
\work_cycles[12]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[19]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(13),
      O => \work_cycles[12]_i_4_n_0\
    );
\work_cycles[12]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[15]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(12),
      O => \work_cycles[12]_i_5_n_0\
    );
\work_cycles[16]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[23]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(19),
      O => \work_cycles[16]_i_2_n_0\
    );
\work_cycles[16]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[23]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(18),
      O => \work_cycles[16]_i_3_n_0\
    );
\work_cycles[16]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[23]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(17),
      O => \work_cycles[16]_i_4_n_0\
    );
\work_cycles[16]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[19]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(16),
      O => \work_cycles[16]_i_5_n_0\
    );
\work_cycles[20]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[27]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(23),
      O => \work_cycles[20]_i_2_n_0\
    );
\work_cycles[20]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[27]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(22),
      O => \work_cycles[20]_i_3_n_0\
    );
\work_cycles[20]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[27]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(21),
      O => \work_cycles[20]_i_4_n_0\
    );
\work_cycles[20]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[23]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(20),
      O => \work_cycles[20]_i_5_n_0\
    );
\work_cycles[24]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_1\(2),
      I2 => pending,
      I3 => work_cycles_reg(27),
      O => \work_cycles[24]_i_2_n_0\
    );
\work_cycles[24]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_1\(1),
      I2 => pending,
      I3 => work_cycles_reg(26),
      O => \work_cycles[24]_i_3_n_0\
    );
\work_cycles[24]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_1\(0),
      I2 => pending,
      I3 => work_cycles_reg(25),
      O => \work_cycles[24]_i_4_n_0\
    );
\work_cycles[24]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[27]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(24),
      O => \work_cycles[24]_i_5_n_0\
    );
\work_cycles[28]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(31),
      O => \work_cycles[28]_i_2_n_0\
    );
\work_cycles[28]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(30),
      O => \work_cycles[28]_i_3_n_0\
    );
\work_cycles[28]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(29),
      O => \work_cycles[28]_i_4_n_0\
    );
\work_cycles[28]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[31]_1\(3),
      I2 => pending,
      I3 => work_cycles_reg(28),
      O => \work_cycles[28]_i_5_n_0\
    );
\work_cycles[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[11]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(7),
      O => \work_cycles[4]_i_2_n_0\
    );
\work_cycles[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[11]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(6),
      O => \work_cycles[4]_i_3_n_0\
    );
\work_cycles[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[11]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(5),
      O => \work_cycles[4]_i_4_n_0\
    );
\work_cycles[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[7]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(4),
      O => \work_cycles[4]_i_5_n_0\
    );
\work_cycles[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[15]_0\(2),
      I2 => pending,
      I3 => work_cycles_reg(11),
      O => \work_cycles[8]_i_2_n_0\
    );
\work_cycles[8]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[15]_0\(1),
      I2 => pending,
      I3 => work_cycles_reg(10),
      O => \work_cycles[8]_i_3_n_0\
    );
\work_cycles[8]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[15]_0\(0),
      I2 => pending,
      I3 => work_cycles_reg(9),
      O => \work_cycles[8]_i_4_n_0\
    );
\work_cycles[8]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \input_peak[4]_i_4_n_0\,
      I1 => \work_cycles_reg[11]_0\(3),
      I2 => pending,
      I3 => work_cycles_reg(8),
      O => \work_cycles[8]_i_5_n_0\
    );
\work_cycles_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \work_cycles_reg[0]_i_2_n_0\,
      CO(2) => \work_cycles_reg[0]_i_2_n_1\,
      CO(1) => \work_cycles_reg[0]_i_2_n_2\,
      CO(0) => \work_cycles_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \work_cycles[0]_i_4_n_0\,
      O(3 downto 0) => \work_cycles_reg[0]\(3 downto 0),
      S(3) => \work_cycles[0]_i_5_n_0\,
      S(2) => \work_cycles[0]_i_6_n_0\,
      S(1) => \work_cycles[0]_i_7_n_0\,
      S(0) => \work_cycles[0]_i_8_n_0\
    );
\work_cycles_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[8]_i_1_n_0\,
      CO(3) => \work_cycles_reg[12]_i_1_n_0\,
      CO(2) => \work_cycles_reg[12]_i_1_n_1\,
      CO(1) => \work_cycles_reg[12]_i_1_n_2\,
      CO(0) => \work_cycles_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[15]\(3 downto 0),
      S(3) => \work_cycles[12]_i_2_n_0\,
      S(2) => \work_cycles[12]_i_3_n_0\,
      S(1) => \work_cycles[12]_i_4_n_0\,
      S(0) => \work_cycles[12]_i_5_n_0\
    );
\work_cycles_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[12]_i_1_n_0\,
      CO(3) => \work_cycles_reg[16]_i_1_n_0\,
      CO(2) => \work_cycles_reg[16]_i_1_n_1\,
      CO(1) => \work_cycles_reg[16]_i_1_n_2\,
      CO(0) => \work_cycles_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[19]\(3 downto 0),
      S(3) => \work_cycles[16]_i_2_n_0\,
      S(2) => \work_cycles[16]_i_3_n_0\,
      S(1) => \work_cycles[16]_i_4_n_0\,
      S(0) => \work_cycles[16]_i_5_n_0\
    );
\work_cycles_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[16]_i_1_n_0\,
      CO(3) => \work_cycles_reg[20]_i_1_n_0\,
      CO(2) => \work_cycles_reg[20]_i_1_n_1\,
      CO(1) => \work_cycles_reg[20]_i_1_n_2\,
      CO(0) => \work_cycles_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[23]\(3 downto 0),
      S(3) => \work_cycles[20]_i_2_n_0\,
      S(2) => \work_cycles[20]_i_3_n_0\,
      S(1) => \work_cycles[20]_i_4_n_0\,
      S(0) => \work_cycles[20]_i_5_n_0\
    );
\work_cycles_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[20]_i_1_n_0\,
      CO(3) => \work_cycles_reg[24]_i_1_n_0\,
      CO(2) => \work_cycles_reg[24]_i_1_n_1\,
      CO(1) => \work_cycles_reg[24]_i_1_n_2\,
      CO(0) => \work_cycles_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[27]\(3 downto 0),
      S(3) => \work_cycles[24]_i_2_n_0\,
      S(2) => \work_cycles[24]_i_3_n_0\,
      S(1) => \work_cycles[24]_i_4_n_0\,
      S(0) => \work_cycles[24]_i_5_n_0\
    );
\work_cycles_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[24]_i_1_n_0\,
      CO(3) => \NLW_work_cycles_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \work_cycles_reg[28]_i_1_n_1\,
      CO(1) => \work_cycles_reg[28]_i_1_n_2\,
      CO(0) => \work_cycles_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[31]\(3 downto 0),
      S(3) => \work_cycles[28]_i_2_n_0\,
      S(2) => \work_cycles[28]_i_3_n_0\,
      S(1) => \work_cycles[28]_i_4_n_0\,
      S(0) => \work_cycles[28]_i_5_n_0\
    );
\work_cycles_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[0]_i_2_n_0\,
      CO(3) => \work_cycles_reg[4]_i_1_n_0\,
      CO(2) => \work_cycles_reg[4]_i_1_n_1\,
      CO(1) => \work_cycles_reg[4]_i_1_n_2\,
      CO(0) => \work_cycles_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[7]\(3 downto 0),
      S(3) => \work_cycles[4]_i_2_n_0\,
      S(2) => \work_cycles[4]_i_3_n_0\,
      S(1) => \work_cycles[4]_i_4_n_0\,
      S(0) => \work_cycles[4]_i_5_n_0\
    );
\work_cycles_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[4]_i_1_n_0\,
      CO(3) => \work_cycles_reg[8]_i_1_n_0\,
      CO(2) => \work_cycles_reg[8]_i_1_n_1\,
      CO(1) => \work_cycles_reg[8]_i_1_n_2\,
      CO(0) => \work_cycles_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \work_cycles_reg[11]\(3 downto 0),
      S(3) => \work_cycles[8]_i_2_n_0\,
      S(2) => \work_cycles[8]_i_3_n_0\,
      S(1) => \work_cycles[8]_i_4_n_0\,
      S(0) => \work_cycles[8]_i_5_n_0\
    );
\wr_pointer[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pointer(0),
      O => \wr_pointer[0]_i_1__0_n_0\
    );
\wr_pointer[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => pointer(0),
      I1 => pointer(1),
      O => \wr_pointer[1]_i_1__0_n_0\
    );
\wr_pointer[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => pointer(1),
      I1 => pointer(0),
      I2 => pointer(2),
      O => \wr_pointer[2]_i_1__0_n_0\
    );
\wr_pointer[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00008000"
    )
        port map (
      I0 => pointer(1),
      I1 => pointer(0),
      I2 => pointer(2),
      I3 => pointer(3),
      I4 => \wr_pointer[3]_i_4__0_n_0\,
      I5 => \^command_word[30]\,
      O => \wr_pointer[3]_i_1__0_n_0\
    );
\wr_pointer[3]_i_2__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \rejected_count_reg[0]_0\,
      I1 => stage2_valid,
      I2 => \^used\(0),
      O => do_write
    );
\wr_pointer[3]_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => pointer(2),
      I1 => pointer(0),
      I2 => pointer(1),
      I3 => pointer(3),
      O => \wr_pointer[3]_i_3__0_n_0\
    );
\wr_pointer[3]_i_4__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BF"
    )
        port map (
      I0 => \^used\(0),
      I1 => stage2_valid,
      I2 => \rejected_count_reg[0]_0\,
      O => \wr_pointer[3]_i_4__0_n_0\
    );
\wr_pointer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[0]_i_1__0_n_0\,
      Q => pointer(0),
      R => \wr_pointer[3]_i_1__0_n_0\
    );
\wr_pointer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[1]_i_1__0_n_0\,
      Q => pointer(1),
      R => \wr_pointer[3]_i_1__0_n_0\
    );
\wr_pointer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[2]_i_1__0_n_0\,
      Q => pointer(2),
      R => \wr_pointer[3]_i_1__0_n_0\
    );
\wr_pointer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => do_write,
      D => \wr_pointer[3]_i_3__0_n_0\,
      Q => pointer(3),
      R => \wr_pointer[3]_i_1__0_n_0\
    );
\xy_word[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[0]_0\,
      I1 => command_word(7),
      I2 => oldest_result(0),
      O => \command_word[0]\(0)
    );
\xy_word[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(10),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(10),
      I3 => \xy_word_reg[10]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(10)
    );
\xy_word[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(11),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(11),
      I3 => \xy_word_reg[11]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(11)
    );
\xy_word[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(12),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(12),
      I3 => \xy_word_reg[12]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(12)
    );
\xy_word[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(13),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(13),
      I3 => \xy_word_reg[13]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(13)
    );
\xy_word[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(14),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(14),
      I3 => \xy_word_reg[14]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(14)
    );
\xy_word[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(15),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(15),
      I3 => \xy_word_reg[15]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(15)
    );
\xy_word[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[16]\,
      I1 => command_word(7),
      I2 => oldest_result(16),
      O => \command_word[0]\(16)
    );
\xy_word[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[17]\,
      I1 => command_word(7),
      I2 => oldest_result(17),
      O => \command_word[0]\(17)
    );
\xy_word[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[18]\,
      I1 => command_word(7),
      I2 => oldest_result(18),
      O => \command_word[0]\(18)
    );
\xy_word[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[19]\,
      I1 => command_word(7),
      I2 => oldest_result(19),
      O => \command_word[0]\(19)
    );
\xy_word[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[1]\,
      I1 => command_word(7),
      I2 => oldest_result(1),
      O => \command_word[0]\(1)
    );
\xy_word[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[20]\,
      I1 => command_word(7),
      I2 => oldest_result(20),
      O => \command_word[0]\(20)
    );
\xy_word[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(21),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(21),
      I3 => \xy_word_reg[21]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(21)
    );
\xy_word[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(22),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(22),
      I3 => \xy_word_reg[22]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(22)
    );
\xy_word[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(23),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(23),
      I3 => \xy_word_reg[23]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(23)
    );
\xy_word[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(24),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(24),
      I3 => \xy_word_reg[24]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(24)
    );
\xy_word[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(25),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(25),
      I3 => \xy_word_reg[25]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(25)
    );
\xy_word[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(26),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(26),
      I3 => \xy_word_reg[26]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(26)
    );
\xy_word[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(27),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(27),
      I3 => \xy_word_reg[27]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(27)
    );
\xy_word[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(28),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(28),
      I3 => \xy_word_reg[28]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(28)
    );
\xy_word[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(29),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(29),
      I3 => \xy_word_reg[29]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(29)
    );
\xy_word[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[2]\,
      I1 => command_word(7),
      I2 => oldest_result(2),
      O => \command_word[0]\(2)
    );
\xy_word[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(30),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(30),
      I3 => \xy_word_reg[30]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(30)
    );
\xy_word[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00004000000040F0"
    )
        port map (
      I0 => command_word(7),
      I1 => command_error1,
      I2 => pending,
      I3 => command_word(6),
      I4 => command_word(5),
      I5 => \xy_word_reg[0]\,
      O => \command_word[30]_1\(0)
    );
\xy_word[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(31),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(31),
      I3 => \xy_word_reg[31]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(31)
    );
\xy_word[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000000"
    )
        port map (
      I0 => \^used\(0),
      I1 => output_used(0),
      I2 => output_used(1),
      I3 => output_used(2),
      I4 => output_used(3),
      I5 => \rejected_count_reg[0]_0\,
      O => command_error1
    );
\xy_word[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[3]\,
      I1 => command_word(7),
      I2 => oldest_result(3),
      O => \command_word[0]\(3)
    );
\xy_word[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \xy_word_reg[4]\,
      I1 => command_word(7),
      I2 => oldest_result(4),
      O => \command_word[0]\(4)
    );
\xy_word[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(5),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(5),
      I3 => \xy_word_reg[5]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(5)
    );
\xy_word[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(6),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(6),
      I3 => \xy_word_reg[6]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(6)
    );
\xy_word[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(7),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(7),
      I3 => \xy_word_reg[7]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(7)
    );
\xy_word[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(8),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(8),
      I3 => \xy_word_reg[8]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(8)
    );
\xy_word[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030AAAAFF00AAAA"
    )
        port map (
      I0 => oldest_result(9),
      I1 => command_word(0),
      I2 => blocked_cycles_reg(9),
      I3 => \xy_word_reg[9]\,
      I4 => command_word(7),
      I5 => command_word(1),
      O => \command_word[0]\(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity lidar_system_lidar_accel_0_0_lidar_guidance is
  port (
    status_word : out STD_LOGIC_VECTOR ( 4 downto 0 );
    O38 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \min_distance_reg[0][2]\ : out STD_LOGIC;
    \reason[1]_i_18_0\ : out STD_LOGIC;
    \reason_reg[1]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_3_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    scan_complete : in STD_LOGIC;
    \decision_reg[2]_0\ : in STD_LOGIC;
    \reason_reg[1]_i_3_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of lidar_system_lidar_accel_0_0_lidar_guidance : entity is "lidar_guidance";
end lidar_system_lidar_accel_0_0_lidar_guidance;

architecture STRUCTURE of lidar_system_lidar_accel_0_0_lidar_guidance is
  signal \^o38\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \decision1__0\ : STD_LOGIC;
  signal decision3 : STD_LOGIC;
  signal decision37_in : STD_LOGIC;
  signal \decision[0]_i_1_n_0\ : STD_LOGIC;
  signal \decision[1]_i_1_n_0\ : STD_LOGIC;
  signal \decision[1]_i_2_n_0\ : STD_LOGIC;
  signal \decision[2]_i_10_n_0\ : STD_LOGIC;
  signal \decision[2]_i_11_n_0\ : STD_LOGIC;
  signal \decision[2]_i_12_n_0\ : STD_LOGIC;
  signal \decision[2]_i_13_n_0\ : STD_LOGIC;
  signal \decision[2]_i_14_n_0\ : STD_LOGIC;
  signal \decision[2]_i_15_n_0\ : STD_LOGIC;
  signal \decision[2]_i_16_n_0\ : STD_LOGIC;
  signal \decision[2]_i_17_n_0\ : STD_LOGIC;
  signal \decision[2]_i_19_n_0\ : STD_LOGIC;
  signal \decision[2]_i_1_n_0\ : STD_LOGIC;
  signal \decision[2]_i_20_n_0\ : STD_LOGIC;
  signal \decision[2]_i_21_n_0\ : STD_LOGIC;
  signal \decision[2]_i_22_n_0\ : STD_LOGIC;
  signal \decision[2]_i_23_n_0\ : STD_LOGIC;
  signal \decision[2]_i_24_n_0\ : STD_LOGIC;
  signal \decision[2]_i_25_n_0\ : STD_LOGIC;
  signal \decision[2]_i_26_n_0\ : STD_LOGIC;
  signal \decision[2]_i_27_n_0\ : STD_LOGIC;
  signal \decision[2]_i_28_n_0\ : STD_LOGIC;
  signal \decision[2]_i_29_n_0\ : STD_LOGIC;
  signal \decision[2]_i_2_n_0\ : STD_LOGIC;
  signal \decision[2]_i_30_n_0\ : STD_LOGIC;
  signal \decision[2]_i_31_n_0\ : STD_LOGIC;
  signal \decision[2]_i_32_n_0\ : STD_LOGIC;
  signal \decision[2]_i_33_n_0\ : STD_LOGIC;
  signal \decision[2]_i_34_n_0\ : STD_LOGIC;
  signal \decision[2]_i_36_n_0\ : STD_LOGIC;
  signal \decision[2]_i_37_n_0\ : STD_LOGIC;
  signal \decision[2]_i_38_n_0\ : STD_LOGIC;
  signal \decision[2]_i_39_n_0\ : STD_LOGIC;
  signal \decision[2]_i_3_n_0\ : STD_LOGIC;
  signal \decision[2]_i_40_n_0\ : STD_LOGIC;
  signal \decision[2]_i_41_n_0\ : STD_LOGIC;
  signal \decision[2]_i_42_n_0\ : STD_LOGIC;
  signal \decision[2]_i_43_n_0\ : STD_LOGIC;
  signal \decision[2]_i_45_n_0\ : STD_LOGIC;
  signal \decision[2]_i_46_n_0\ : STD_LOGIC;
  signal \decision[2]_i_47_n_0\ : STD_LOGIC;
  signal \decision[2]_i_48_n_0\ : STD_LOGIC;
  signal \decision[2]_i_49_n_0\ : STD_LOGIC;
  signal \decision[2]_i_4_n_0\ : STD_LOGIC;
  signal \decision[2]_i_50_n_0\ : STD_LOGIC;
  signal \decision[2]_i_51_n_0\ : STD_LOGIC;
  signal \decision[2]_i_52_n_0\ : STD_LOGIC;
  signal \decision[2]_i_53_n_0\ : STD_LOGIC;
  signal \decision[2]_i_54_n_0\ : STD_LOGIC;
  signal \decision[2]_i_55_n_0\ : STD_LOGIC;
  signal \decision[2]_i_56_n_0\ : STD_LOGIC;
  signal \decision[2]_i_57_n_0\ : STD_LOGIC;
  signal \decision[2]_i_58_n_0\ : STD_LOGIC;
  signal \decision[2]_i_59_n_0\ : STD_LOGIC;
  signal \decision[2]_i_60_n_0\ : STD_LOGIC;
  signal \decision[2]_i_8_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_18_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_18_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_18_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_18_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_35_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_35_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_35_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_35_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_44_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_44_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_44_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_44_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_5_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_6_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_6_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_6_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_7_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_7_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_7_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_7_n_3\ : STD_LOGIC;
  signal \decision_reg[2]_i_9_n_0\ : STD_LOGIC;
  signal \decision_reg[2]_i_9_n_1\ : STD_LOGIC;
  signal \decision_reg[2]_i_9_n_2\ : STD_LOGIC;
  signal \decision_reg[2]_i_9_n_3\ : STD_LOGIC;
  signal \^min_distance_reg[0][2]\ : STD_LOGIC;
  signal reason0 : STD_LOGIC;
  signal \reason[0]_i_10_n_0\ : STD_LOGIC;
  signal \reason[0]_i_11_n_0\ : STD_LOGIC;
  signal \reason[0]_i_12_n_0\ : STD_LOGIC;
  signal \reason[0]_i_13_n_0\ : STD_LOGIC;
  signal \reason[0]_i_14_n_0\ : STD_LOGIC;
  signal \reason[0]_i_15_n_0\ : STD_LOGIC;
  signal \reason[0]_i_16_n_0\ : STD_LOGIC;
  signal \reason[0]_i_18_n_0\ : STD_LOGIC;
  signal \reason[0]_i_19_n_0\ : STD_LOGIC;
  signal \reason[0]_i_1_n_0\ : STD_LOGIC;
  signal \reason[0]_i_20_n_0\ : STD_LOGIC;
  signal \reason[0]_i_21_n_0\ : STD_LOGIC;
  signal \reason[0]_i_22_n_0\ : STD_LOGIC;
  signal \reason[0]_i_23_n_0\ : STD_LOGIC;
  signal \reason[0]_i_24_n_0\ : STD_LOGIC;
  signal \reason[0]_i_25_n_0\ : STD_LOGIC;
  signal \reason[0]_i_27_n_0\ : STD_LOGIC;
  signal \reason[0]_i_28_n_0\ : STD_LOGIC;
  signal \reason[0]_i_29_n_0\ : STD_LOGIC;
  signal \reason[0]_i_2_n_0\ : STD_LOGIC;
  signal \reason[0]_i_30_n_0\ : STD_LOGIC;
  signal \reason[0]_i_31_n_0\ : STD_LOGIC;
  signal \reason[0]_i_32_n_0\ : STD_LOGIC;
  signal \reason[0]_i_33_n_0\ : STD_LOGIC;
  signal \reason[0]_i_34_n_0\ : STD_LOGIC;
  signal \reason[0]_i_35_n_0\ : STD_LOGIC;
  signal \reason[0]_i_36_n_0\ : STD_LOGIC;
  signal \reason[0]_i_37_n_0\ : STD_LOGIC;
  signal \reason[0]_i_38_n_0\ : STD_LOGIC;
  signal \reason[0]_i_39_n_0\ : STD_LOGIC;
  signal \reason[0]_i_3_n_0\ : STD_LOGIC;
  signal \reason[0]_i_40_n_0\ : STD_LOGIC;
  signal \reason[0]_i_41_n_0\ : STD_LOGIC;
  signal \reason[0]_i_42_n_0\ : STD_LOGIC;
  signal \reason[0]_i_43_n_0\ : STD_LOGIC;
  signal \reason[0]_i_45_n_0\ : STD_LOGIC;
  signal \reason[0]_i_46_n_0\ : STD_LOGIC;
  signal \reason[0]_i_47_n_0\ : STD_LOGIC;
  signal \reason[0]_i_48_n_0\ : STD_LOGIC;
  signal \reason[0]_i_49_n_0\ : STD_LOGIC;
  signal \reason[0]_i_4_n_0\ : STD_LOGIC;
  signal \reason[0]_i_50_n_0\ : STD_LOGIC;
  signal \reason[0]_i_51_n_0\ : STD_LOGIC;
  signal \reason[0]_i_52_n_0\ : STD_LOGIC;
  signal \reason[0]_i_54_n_0\ : STD_LOGIC;
  signal \reason[0]_i_55_n_0\ : STD_LOGIC;
  signal \reason[0]_i_56_n_0\ : STD_LOGIC;
  signal \reason[0]_i_57_n_0\ : STD_LOGIC;
  signal \reason[0]_i_58_n_0\ : STD_LOGIC;
  signal \reason[0]_i_59_n_0\ : STD_LOGIC;
  signal \reason[0]_i_60_n_0\ : STD_LOGIC;
  signal \reason[0]_i_61_n_0\ : STD_LOGIC;
  signal \reason[0]_i_63_n_0\ : STD_LOGIC;
  signal \reason[0]_i_64_n_0\ : STD_LOGIC;
  signal \reason[0]_i_65_n_0\ : STD_LOGIC;
  signal \reason[0]_i_66_n_0\ : STD_LOGIC;
  signal \reason[0]_i_67_n_0\ : STD_LOGIC;
  signal \reason[0]_i_68_n_0\ : STD_LOGIC;
  signal \reason[0]_i_69_n_0\ : STD_LOGIC;
  signal \reason[0]_i_70_n_0\ : STD_LOGIC;
  signal \reason[0]_i_71_n_0\ : STD_LOGIC;
  signal \reason[0]_i_72_n_0\ : STD_LOGIC;
  signal \reason[0]_i_73_n_0\ : STD_LOGIC;
  signal \reason[0]_i_74_n_0\ : STD_LOGIC;
  signal \reason[0]_i_75_n_0\ : STD_LOGIC;
  signal \reason[0]_i_76_n_0\ : STD_LOGIC;
  signal \reason[0]_i_77_n_0\ : STD_LOGIC;
  signal \reason[0]_i_78_n_0\ : STD_LOGIC;
  signal \reason[0]_i_9_n_0\ : STD_LOGIC;
  signal \reason[1]_i_10_n_0\ : STD_LOGIC;
  signal \reason[1]_i_11_n_0\ : STD_LOGIC;
  signal \reason[1]_i_12_n_0\ : STD_LOGIC;
  signal \reason[1]_i_13_n_0\ : STD_LOGIC;
  signal \reason[1]_i_14_n_0\ : STD_LOGIC;
  signal \reason[1]_i_15_n_0\ : STD_LOGIC;
  signal \reason[1]_i_16_n_0\ : STD_LOGIC;
  signal \reason[1]_i_17_n_0\ : STD_LOGIC;
  signal \reason[1]_i_18_n_0\ : STD_LOGIC;
  signal \reason[1]_i_19_n_0\ : STD_LOGIC;
  signal \reason[1]_i_20_n_0\ : STD_LOGIC;
  signal \reason[1]_i_21_n_0\ : STD_LOGIC;
  signal \reason[1]_i_22_n_0\ : STD_LOGIC;
  signal \reason[1]_i_23_n_0\ : STD_LOGIC;
  signal \reason[1]_i_24_n_0\ : STD_LOGIC;
  signal \reason[1]_i_25_n_0\ : STD_LOGIC;
  signal \reason[1]_i_26_n_0\ : STD_LOGIC;
  signal \reason[1]_i_27_n_0\ : STD_LOGIC;
  signal \reason[1]_i_29_n_0\ : STD_LOGIC;
  signal \reason[1]_i_30_n_0\ : STD_LOGIC;
  signal \reason[1]_i_32_n_0\ : STD_LOGIC;
  signal \reason[1]_i_33_n_0\ : STD_LOGIC;
  signal \reason[1]_i_35_n_0\ : STD_LOGIC;
  signal \reason[1]_i_36_n_0\ : STD_LOGIC;
  signal \reason[1]_i_37_n_0\ : STD_LOGIC;
  signal \reason[1]_i_38_n_0\ : STD_LOGIC;
  signal \reason[1]_i_39_n_0\ : STD_LOGIC;
  signal \reason[1]_i_40_n_0\ : STD_LOGIC;
  signal \reason[1]_i_41_n_0\ : STD_LOGIC;
  signal \reason[1]_i_42_n_0\ : STD_LOGIC;
  signal \reason[1]_i_43_n_0\ : STD_LOGIC;
  signal \reason[1]_i_44_n_0\ : STD_LOGIC;
  signal \reason[1]_i_46_n_0\ : STD_LOGIC;
  signal \reason[1]_i_47_n_0\ : STD_LOGIC;
  signal \reason[1]_i_48_n_0\ : STD_LOGIC;
  signal \reason[1]_i_49_n_0\ : STD_LOGIC;
  signal \reason[1]_i_50_n_0\ : STD_LOGIC;
  signal \reason[1]_i_51_n_0\ : STD_LOGIC;
  signal \reason[1]_i_52_n_0\ : STD_LOGIC;
  signal \reason[1]_i_53_n_0\ : STD_LOGIC;
  signal \reason[1]_i_54_n_0\ : STD_LOGIC;
  signal \reason[1]_i_55_n_0\ : STD_LOGIC;
  signal \reason[1]_i_56_n_0\ : STD_LOGIC;
  signal \reason[1]_i_57_n_0\ : STD_LOGIC;
  signal \reason[1]_i_58_n_0\ : STD_LOGIC;
  signal \reason[1]_i_59_n_0\ : STD_LOGIC;
  signal \reason[1]_i_60_n_0\ : STD_LOGIC;
  signal \reason[1]_i_61_n_0\ : STD_LOGIC;
  signal \reason[1]_i_62_n_0\ : STD_LOGIC;
  signal \reason[1]_i_63_n_0\ : STD_LOGIC;
  signal \reason[1]_i_64_n_0\ : STD_LOGIC;
  signal \reason[1]_i_65_n_0\ : STD_LOGIC;
  signal \reason[1]_i_66_n_0\ : STD_LOGIC;
  signal \reason[1]_i_67_n_0\ : STD_LOGIC;
  signal \reason[1]_i_68_n_0\ : STD_LOGIC;
  signal \reason[1]_i_69_n_0\ : STD_LOGIC;
  signal \reason[1]_i_6_n_0\ : STD_LOGIC;
  signal \reason[1]_i_70_n_0\ : STD_LOGIC;
  signal \reason[1]_i_71_n_0\ : STD_LOGIC;
  signal \reason[1]_i_7_n_0\ : STD_LOGIC;
  signal \reason[1]_i_9_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_17_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_17_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_17_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_17_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_26_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_26_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_26_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_26_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_44_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_44_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_44_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_44_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_53_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_53_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_53_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_53_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_5_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_5_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_5_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_62_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_62_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_62_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_62_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_6_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_6_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_6_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_6_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_7_n_3\ : STD_LOGIC;
  signal \reason_reg[0]_i_8_n_0\ : STD_LOGIC;
  signal \reason_reg[0]_i_8_n_1\ : STD_LOGIC;
  signal \reason_reg[0]_i_8_n_2\ : STD_LOGIC;
  signal \reason_reg[0]_i_8_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_28_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_28_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_28_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_31_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_31_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_31_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_34_n_0\ : STD_LOGIC;
  signal \reason_reg[1]_i_34_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_34_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_34_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_3_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_3_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_3_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_45_n_0\ : STD_LOGIC;
  signal \reason_reg[1]_i_45_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_45_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_45_n_3\ : STD_LOGIC;
  signal \reason_reg[1]_i_8_n_0\ : STD_LOGIC;
  signal \reason_reg[1]_i_8_n_1\ : STD_LOGIC;
  signal \reason_reg[1]_i_8_n_2\ : STD_LOGIC;
  signal \reason_reg[1]_i_8_n_3\ : STD_LOGIC;
  signal \^status_word\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \NLW_decision_reg[2]_i_18_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_35_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_44_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_decision_reg[2]_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_7_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_decision_reg[2]_i_9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_17_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_26_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_44_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_53_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_62_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_7_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_reason_reg[0]_i_7_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[0]_i_8_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_28_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_31_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_34_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_45_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_reason_reg[1]_i_8_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \decision[0]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \decision[1]_i_2\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \decision[2]_i_2\ : label is "soft_lutpair47";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \decision_reg[2]_i_6\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \decision_reg[2]_i_9\ : label is 11;
  attribute SOFT_HLUTNM of \reason[0]_i_3\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \reason[0]_i_4\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \reason[1]_i_4\ : label is "soft_lutpair46";
  attribute COMPARATOR_THRESHOLD of \reason_reg[0]_i_17\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[0]_i_5\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[0]_i_6\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[0]_i_8\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_28\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_3\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_31\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_34\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_45\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \reason_reg[1]_i_8\ : label is 11;
begin
  O38(0) <= \^o38\(0);
  \min_distance_reg[0][2]\ <= \^min_distance_reg[0][2]\;
  status_word(4 downto 0) <= \^status_word\(4 downto 0);
\decision[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000ACA"
    )
        port map (
      I0 => \^status_word\(0),
      I1 => \^o38\(0),
      I2 => scan_complete,
      I3 => \^min_distance_reg[0][2]\,
      I4 => \decision_reg[2]_0\,
      O => \decision[0]_i_1_n_0\
    );
\decision[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20332000"
    )
        port map (
      I0 => \reason[0]_i_3_n_0\,
      I1 => \decision_reg[2]_0\,
      I2 => \decision[1]_i_2_n_0\,
      I3 => scan_complete,
      I4 => \^status_word\(1),
      O => \decision[1]_i_1_n_0\
    );
\decision[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20AAAAAA"
    )
        port map (
      I0 => \reason[1]_i_18_n_0\,
      I1 => \reason[0]_i_4_n_0\,
      I2 => \decision1__0\,
      I3 => \reason[1]_i_17_n_0\,
      I4 => \decision[2]_i_2_n_0\,
      O => \decision[1]_i_2_n_0\
    );
\decision[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00B0000000F000F0"
    )
        port map (
      I0 => \decision[2]_i_2_n_0\,
      I1 => \decision[2]_i_3_n_0\,
      I2 => \decision[2]_i_4_n_0\,
      I3 => \decision_reg[2]_0\,
      I4 => \reason[0]_i_3_n_0\,
      I5 => scan_complete,
      O => \decision[2]_i_1_n_0\
    );
\decision[2]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(15),
      I1 => p_3_in(31),
      I2 => p_3_in(30),
      I3 => Q(14),
      O => \decision[2]_i_10_n_0\
    );
\decision[2]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(13),
      I1 => p_3_in(29),
      I2 => p_3_in(28),
      I3 => Q(12),
      O => \decision[2]_i_11_n_0\
    );
\decision[2]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(11),
      I1 => p_3_in(27),
      I2 => p_3_in(26),
      I3 => Q(10),
      O => \decision[2]_i_12_n_0\
    );
\decision[2]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(9),
      I1 => p_3_in(25),
      I2 => p_3_in(24),
      I3 => Q(8),
      O => \decision[2]_i_13_n_0\
    );
\decision[2]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(14),
      I1 => p_3_in(30),
      I2 => Q(15),
      I3 => p_3_in(31),
      O => \decision[2]_i_14_n_0\
    );
\decision[2]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(12),
      I1 => p_3_in(28),
      I2 => Q(13),
      I3 => p_3_in(29),
      O => \decision[2]_i_15_n_0\
    );
\decision[2]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(10),
      I1 => p_3_in(26),
      I2 => Q(11),
      I3 => p_3_in(27),
      O => \decision[2]_i_16_n_0\
    );
\decision[2]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => Q(9),
      I3 => p_3_in(25),
      O => \decision[2]_i_17_n_0\
    );
\decision[2]_i_19\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(30),
      I1 => Q(14),
      O => \decision[2]_i_19_n_0\
    );
\decision[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => \^status_word\(1),
      I1 => \^status_word\(0),
      I2 => \^status_word\(2),
      I3 => \decision_reg[2]_i_5_n_3\,
      O => \decision[2]_i_2_n_0\
    );
\decision[2]_i_20\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(29),
      I1 => Q(13),
      O => \decision[2]_i_20_n_0\
    );
\decision[2]_i_21\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(28),
      I1 => Q(12),
      O => \decision[2]_i_21_n_0\
    );
\decision[2]_i_22\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(27),
      I1 => Q(11),
      O => \decision[2]_i_22_n_0\
    );
\decision[2]_i_23\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => Q(14),
      I1 => p_3_in(30),
      I2 => Q(15),
      I3 => p_3_in(31),
      O => \decision[2]_i_23_n_0\
    );
\decision[2]_i_24\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => p_3_in(29),
      I1 => Q(13),
      I2 => Q(14),
      I3 => p_3_in(30),
      O => \decision[2]_i_24_n_0\
    );
\decision[2]_i_25\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => Q(12),
      I1 => p_3_in(28),
      I2 => Q(13),
      I3 => p_3_in(29),
      O => \decision[2]_i_25_n_0\
    );
\decision[2]_i_26\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => p_3_in(27),
      I1 => Q(11),
      I2 => Q(12),
      I3 => p_3_in(28),
      O => \decision[2]_i_26_n_0\
    );
\decision[2]_i_27\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"40F4"
    )
        port map (
      I0 => p_3_in(22),
      I1 => Q(6),
      I2 => Q(7),
      I3 => p_3_in(23),
      O => \decision[2]_i_27_n_0\
    );
\decision[2]_i_28\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      I2 => Q(4),
      I3 => p_3_in(20),
      O => \decision[2]_i_28_n_0\
    );
\decision[2]_i_29\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      I2 => Q(2),
      I3 => p_3_in(18),
      O => \decision[2]_i_29_n_0\
    );
\decision[2]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \reason[1]_i_17_n_0\,
      I1 => \reason[1]_i_18_n_0\,
      O => \decision[2]_i_3_n_0\
    );
\decision[2]_i_30\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(1),
      I1 => p_3_in(17),
      I2 => p_3_in(16),
      I3 => Q(0),
      O => \decision[2]_i_30_n_0\
    );
\decision[2]_i_31\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(7),
      I1 => p_3_in(23),
      I2 => Q(6),
      I3 => p_3_in(22),
      O => \decision[2]_i_31_n_0\
    );
\decision[2]_i_32\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(4),
      I1 => p_3_in(20),
      I2 => Q(5),
      I3 => p_3_in(21),
      O => \decision[2]_i_32_n_0\
    );
\decision[2]_i_33\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(2),
      I1 => p_3_in(18),
      I2 => Q(3),
      I3 => p_3_in(19),
      O => \decision[2]_i_33_n_0\
    );
\decision[2]_i_34\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      I2 => p_3_in(17),
      I3 => Q(1),
      O => \decision[2]_i_34_n_0\
    );
\decision[2]_i_36\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(26),
      I1 => Q(10),
      O => \decision[2]_i_36_n_0\
    );
\decision[2]_i_37\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(25),
      I1 => Q(9),
      O => \decision[2]_i_37_n_0\
    );
\decision[2]_i_38\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(24),
      I1 => Q(8),
      O => \decision[2]_i_38_n_0\
    );
\decision[2]_i_39\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_3_in(24),
      I1 => Q(8),
      O => \decision[2]_i_39_n_0\
    );
\decision[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC4CFFFFCC4C0000"
    )
        port map (
      I0 => \reason[1]_i_18_n_0\,
      I1 => \reason[1]_i_17_n_0\,
      I2 => \decision1__0\,
      I3 => \reason[0]_i_4_n_0\,
      I4 => scan_complete,
      I5 => \^status_word\(2),
      O => \decision[2]_i_4_n_0\
    );
\decision[2]_i_40\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => Q(10),
      I1 => p_3_in(26),
      I2 => Q(11),
      I3 => p_3_in(27),
      O => \decision[2]_i_40_n_0\
    );
\decision[2]_i_41\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => p_3_in(25),
      I1 => Q(9),
      I2 => Q(10),
      I3 => p_3_in(26),
      O => \decision[2]_i_41_n_0\
    );
\decision[2]_i_42\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => Q(9),
      I3 => p_3_in(25),
      O => \decision[2]_i_42_n_0\
    );
\decision[2]_i_43\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => Q(7),
      I3 => p_3_in(23),
      O => \decision[2]_i_43_n_0\
    );
\decision[2]_i_45\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(22),
      I1 => Q(6),
      O => \decision[2]_i_45_n_0\
    );
\decision[2]_i_46\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(21),
      I1 => Q(5),
      O => \decision[2]_i_46_n_0\
    );
\decision[2]_i_47\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_3_in(21),
      I1 => Q(5),
      O => \decision[2]_i_47_n_0\
    );
\decision[2]_i_48\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(19),
      I1 => Q(3),
      O => \decision[2]_i_48_n_0\
    );
\decision[2]_i_49\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => Q(6),
      I1 => p_3_in(22),
      I2 => Q(7),
      I3 => p_3_in(23),
      O => \decision[2]_i_49_n_0\
    );
\decision[2]_i_50\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => p_3_in(21),
      I1 => Q(5),
      I2 => Q(6),
      I3 => p_3_in(22),
      O => \decision[2]_i_50_n_0\
    );
\decision[2]_i_51\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      I2 => Q(4),
      I3 => p_3_in(20),
      O => \decision[2]_i_51_n_0\
    );
\decision[2]_i_52\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4BB4"
    )
        port map (
      I0 => p_3_in(19),
      I1 => Q(3),
      I2 => Q(4),
      I3 => p_3_in(20),
      O => \decision[2]_i_52_n_0\
    );
\decision[2]_i_53\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_3_in(19),
      I1 => Q(3),
      O => \decision[2]_i_53_n_0\
    );
\decision[2]_i_54\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => p_3_in(17),
      I1 => Q(1),
      O => \decision[2]_i_54_n_0\
    );
\decision[2]_i_55\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      O => \decision[2]_i_55_n_0\
    );
\decision[2]_i_56\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(0),
      I1 => p_3_in(16),
      O => \decision[2]_i_56_n_0\
    );
\decision[2]_i_57\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      I2 => Q(2),
      I3 => p_3_in(18),
      O => \decision[2]_i_57_n_0\
    );
\decision[2]_i_58\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => Q(1),
      I1 => p_3_in(17),
      I2 => Q(2),
      I3 => p_3_in(18),
      O => \decision[2]_i_58_n_0\
    );
\decision[2]_i_59\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => Q(0),
      I1 => p_3_in(16),
      I2 => Q(1),
      I3 => p_3_in(17),
      O => \decision[2]_i_59_n_0\
    );
\decision[2]_i_60\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      O => \decision[2]_i_60_n_0\
    );
\decision[2]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_3_in(31),
      I1 => Q(15),
      O => \decision[2]_i_8_n_0\
    );
\decision_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \decision[0]_i_1_n_0\,
      Q => \^status_word\(0),
      R => '0'
    );
\decision_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \decision[1]_i_1_n_0\,
      Q => \^status_word\(1),
      R => '0'
    );
\decision_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \decision[2]_i_1_n_0\,
      Q => \^status_word\(2),
      R => '0'
    );
\decision_reg[2]_i_18\: unisim.vcomponents.CARRY4
     port map (
      CI => \decision_reg[2]_i_35_n_0\,
      CO(3) => \decision_reg[2]_i_18_n_0\,
      CO(2) => \decision_reg[2]_i_18_n_1\,
      CO(1) => \decision_reg[2]_i_18_n_2\,
      CO(0) => \decision_reg[2]_i_18_n_3\,
      CYINIT => '0',
      DI(3) => \decision[2]_i_36_n_0\,
      DI(2) => \decision[2]_i_37_n_0\,
      DI(1) => \decision[2]_i_38_n_0\,
      DI(0) => \decision[2]_i_39_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_18_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_40_n_0\,
      S(2) => \decision[2]_i_41_n_0\,
      S(1) => \decision[2]_i_42_n_0\,
      S(0) => \decision[2]_i_43_n_0\
    );
\decision_reg[2]_i_35\: unisim.vcomponents.CARRY4
     port map (
      CI => \decision_reg[2]_i_44_n_0\,
      CO(3) => \decision_reg[2]_i_35_n_0\,
      CO(2) => \decision_reg[2]_i_35_n_1\,
      CO(1) => \decision_reg[2]_i_35_n_2\,
      CO(0) => \decision_reg[2]_i_35_n_3\,
      CYINIT => '0',
      DI(3) => \decision[2]_i_45_n_0\,
      DI(2) => \decision[2]_i_46_n_0\,
      DI(1) => \decision[2]_i_47_n_0\,
      DI(0) => \decision[2]_i_48_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_35_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_49_n_0\,
      S(2) => \decision[2]_i_50_n_0\,
      S(1) => \decision[2]_i_51_n_0\,
      S(0) => \decision[2]_i_52_n_0\
    );
\decision_reg[2]_i_44\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \decision_reg[2]_i_44_n_0\,
      CO(2) => \decision_reg[2]_i_44_n_1\,
      CO(1) => \decision_reg[2]_i_44_n_2\,
      CO(0) => \decision_reg[2]_i_44_n_3\,
      CYINIT => '1',
      DI(3) => \decision[2]_i_53_n_0\,
      DI(2) => \decision[2]_i_54_n_0\,
      DI(1) => \decision[2]_i_55_n_0\,
      DI(0) => \decision[2]_i_56_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_44_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_57_n_0\,
      S(2) => \decision[2]_i_58_n_0\,
      S(1) => \decision[2]_i_59_n_0\,
      S(0) => \decision[2]_i_60_n_0\
    );
\decision_reg[2]_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => \decision_reg[2]_i_7_n_0\,
      CO(3 downto 1) => \NLW_decision_reg[2]_i_5_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \decision_reg[2]_i_5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_decision_reg[2]_i_5_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \decision[2]_i_8_n_0\
    );
\decision_reg[2]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \decision_reg[2]_i_9_n_0\,
      CO(3) => \decision1__0\,
      CO(2) => \decision_reg[2]_i_6_n_1\,
      CO(1) => \decision_reg[2]_i_6_n_2\,
      CO(0) => \decision_reg[2]_i_6_n_3\,
      CYINIT => '0',
      DI(3) => \decision[2]_i_10_n_0\,
      DI(2) => \decision[2]_i_11_n_0\,
      DI(1) => \decision[2]_i_12_n_0\,
      DI(0) => \decision[2]_i_13_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_6_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_14_n_0\,
      S(2) => \decision[2]_i_15_n_0\,
      S(1) => \decision[2]_i_16_n_0\,
      S(0) => \decision[2]_i_17_n_0\
    );
\decision_reg[2]_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => \decision_reg[2]_i_18_n_0\,
      CO(3) => \decision_reg[2]_i_7_n_0\,
      CO(2) => \decision_reg[2]_i_7_n_1\,
      CO(1) => \decision_reg[2]_i_7_n_2\,
      CO(0) => \decision_reg[2]_i_7_n_3\,
      CYINIT => '0',
      DI(3) => \decision[2]_i_19_n_0\,
      DI(2) => \decision[2]_i_20_n_0\,
      DI(1) => \decision[2]_i_21_n_0\,
      DI(0) => \decision[2]_i_22_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_7_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_23_n_0\,
      S(2) => \decision[2]_i_24_n_0\,
      S(1) => \decision[2]_i_25_n_0\,
      S(0) => \decision[2]_i_26_n_0\
    );
\decision_reg[2]_i_9\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \decision_reg[2]_i_9_n_0\,
      CO(2) => \decision_reg[2]_i_9_n_1\,
      CO(1) => \decision_reg[2]_i_9_n_2\,
      CO(0) => \decision_reg[2]_i_9_n_3\,
      CYINIT => '1',
      DI(3) => \decision[2]_i_27_n_0\,
      DI(2) => \decision[2]_i_28_n_0\,
      DI(1) => \decision[2]_i_29_n_0\,
      DI(0) => \decision[2]_i_30_n_0\,
      O(3 downto 0) => \NLW_decision_reg[2]_i_9_O_UNCONNECTED\(3 downto 0),
      S(3) => \decision[2]_i_31_n_0\,
      S(2) => \decision[2]_i_32_n_0\,
      S(1) => \decision[2]_i_33_n_0\,
      S(0) => \decision[2]_i_34_n_0\
    );
\reason[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"008F0080"
    )
        port map (
      I0 => \reason[0]_i_2_n_0\,
      I1 => \reason[0]_i_3_n_0\,
      I2 => scan_complete,
      I3 => \decision_reg[2]_0\,
      I4 => \^status_word\(3),
      O => \reason[0]_i_1_n_0\
    );
\reason[0]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(13),
      I1 => p_3_in(29),
      I2 => p_3_in(28),
      I3 => Q(12),
      O => \reason[0]_i_10_n_0\
    );
\reason[0]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(11),
      I1 => p_3_in(27),
      I2 => p_3_in(26),
      I3 => Q(10),
      O => \reason[0]_i_11_n_0\
    );
\reason[0]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(9),
      I1 => p_3_in(25),
      I2 => p_3_in(24),
      I3 => Q(8),
      O => \reason[0]_i_12_n_0\
    );
\reason[0]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(14),
      I1 => p_3_in(30),
      I2 => Q(15),
      I3 => p_3_in(31),
      O => \reason[0]_i_13_n_0\
    );
\reason[0]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(12),
      I1 => p_3_in(28),
      I2 => Q(13),
      I3 => p_3_in(29),
      O => \reason[0]_i_14_n_0\
    );
\reason[0]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(10),
      I1 => p_3_in(26),
      I2 => Q(11),
      I3 => p_3_in(27),
      O => \reason[0]_i_15_n_0\
    );
\reason[0]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => Q(9),
      I3 => p_3_in(25),
      O => \reason[0]_i_16_n_0\
    );
\reason[0]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => p_3_in(31),
      I1 => Q(15),
      I2 => Q(14),
      I3 => p_3_in(30),
      O => \reason[0]_i_18_n_0\
    );
\reason[0]_i_19\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => p_3_in(29),
      I1 => Q(13),
      I2 => Q(12),
      I3 => p_3_in(28),
      O => \reason[0]_i_19_n_0\
    );
\reason[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F8800000000FFFF"
    )
        port map (
      I0 => \reason[0]_i_4_n_0\,
      I1 => reason0,
      I2 => \decision[2]_i_2_n_0\,
      I3 => \reason_reg[0]_i_6_n_0\,
      I4 => \reason[1]_i_17_n_0\,
      I5 => \reason[1]_i_18_n_0\,
      O => \reason[0]_i_2_n_0\
    );
\reason[0]_i_20\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => p_3_in(27),
      I1 => Q(11),
      I2 => Q(10),
      I3 => p_3_in(26),
      O => \reason[0]_i_20_n_0\
    );
\reason[0]_i_21\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => p_3_in(25),
      I1 => Q(9),
      I2 => Q(8),
      I3 => p_3_in(24),
      O => \reason[0]_i_21_n_0\
    );
\reason[0]_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(14),
      I1 => p_3_in(30),
      I2 => Q(15),
      I3 => p_3_in(31),
      O => \reason[0]_i_22_n_0\
    );
\reason[0]_i_23\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(12),
      I1 => p_3_in(28),
      I2 => Q(13),
      I3 => p_3_in(29),
      O => \reason[0]_i_23_n_0\
    );
\reason[0]_i_24\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(10),
      I1 => p_3_in(26),
      I2 => Q(11),
      I3 => p_3_in(27),
      O => \reason[0]_i_24_n_0\
    );
\reason[0]_i_25\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => Q(9),
      I3 => p_3_in(25),
      O => \reason[0]_i_25_n_0\
    );
\reason[0]_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(15),
      I1 => p_3_in(31),
      O => \reason[0]_i_27_n_0\
    );
\reason[0]_i_28\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"40F4"
    )
        port map (
      I0 => p_3_in(22),
      I1 => Q(6),
      I2 => Q(7),
      I3 => p_3_in(23),
      O => \reason[0]_i_28_n_0\
    );
\reason[0]_i_29\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      I2 => Q(4),
      I3 => p_3_in(20),
      O => \reason[0]_i_29_n_0\
    );
\reason[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^o38\(0),
      I1 => \^min_distance_reg[0][2]\,
      O => \reason[0]_i_3_n_0\
    );
\reason[0]_i_30\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      I2 => Q(2),
      I3 => p_3_in(18),
      O => \reason[0]_i_30_n_0\
    );
\reason[0]_i_31\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(1),
      I1 => p_3_in(17),
      I2 => p_3_in(16),
      I3 => Q(0),
      O => \reason[0]_i_31_n_0\
    );
\reason[0]_i_32\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(7),
      I1 => p_3_in(23),
      I2 => Q(6),
      I3 => p_3_in(22),
      O => \reason[0]_i_32_n_0\
    );
\reason[0]_i_33\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(4),
      I1 => p_3_in(20),
      I2 => Q(5),
      I3 => p_3_in(21),
      O => \reason[0]_i_33_n_0\
    );
\reason[0]_i_34\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(2),
      I1 => p_3_in(18),
      I2 => Q(3),
      I3 => p_3_in(19),
      O => \reason[0]_i_34_n_0\
    );
\reason[0]_i_35\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      I2 => p_3_in(17),
      I3 => Q(1),
      O => \reason[0]_i_35_n_0\
    );
\reason[0]_i_36\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"40F4"
    )
        port map (
      I0 => Q(6),
      I1 => p_3_in(22),
      I2 => p_3_in(23),
      I3 => Q(7),
      O => \reason[0]_i_36_n_0\
    );
\reason[0]_i_37\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(21),
      I1 => Q(5),
      I2 => p_3_in(20),
      I3 => Q(4),
      O => \reason[0]_i_37_n_0\
    );
\reason[0]_i_38\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(19),
      I1 => Q(3),
      I2 => p_3_in(18),
      I3 => Q(2),
      O => \reason[0]_i_38_n_0\
    );
\reason[0]_i_39\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"20F2"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      I2 => p_3_in(17),
      I3 => Q(1),
      O => \reason[0]_i_39_n_0\
    );
\reason[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \^status_word\(1),
      I1 => \^status_word\(2),
      I2 => \^status_word\(0),
      I3 => \reason_reg[0]_i_7_n_3\,
      O => \reason[0]_i_4_n_0\
    );
\reason[0]_i_40\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(7),
      I1 => p_3_in(23),
      I2 => Q(6),
      I3 => p_3_in(22),
      O => \reason[0]_i_40_n_0\
    );
\reason[0]_i_41\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(4),
      I1 => p_3_in(20),
      I2 => Q(5),
      I3 => p_3_in(21),
      O => \reason[0]_i_41_n_0\
    );
\reason[0]_i_42\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(2),
      I1 => p_3_in(18),
      I2 => Q(3),
      I3 => p_3_in(19),
      O => \reason[0]_i_42_n_0\
    );
\reason[0]_i_43\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      I2 => p_3_in(17),
      I3 => Q(1),
      O => \reason[0]_i_43_n_0\
    );
\reason[0]_i_45\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(14),
      I1 => p_3_in(30),
      O => \reason[0]_i_45_n_0\
    );
\reason[0]_i_46\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(13),
      I1 => p_3_in(29),
      O => \reason[0]_i_46_n_0\
    );
\reason[0]_i_47\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(12),
      I1 => p_3_in(28),
      O => \reason[0]_i_47_n_0\
    );
\reason[0]_i_48\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(11),
      I1 => p_3_in(27),
      O => \reason[0]_i_48_n_0\
    );
\reason[0]_i_49\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => p_3_in(30),
      I1 => Q(14),
      I2 => Q(15),
      I3 => p_3_in(31),
      O => \reason[0]_i_49_n_0\
    );
\reason[0]_i_50\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => Q(13),
      I1 => p_3_in(29),
      I2 => Q(14),
      I3 => p_3_in(30),
      O => \reason[0]_i_50_n_0\
    );
\reason[0]_i_51\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => p_3_in(28),
      I1 => Q(12),
      I2 => Q(13),
      I3 => p_3_in(29),
      O => \reason[0]_i_51_n_0\
    );
\reason[0]_i_52\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => Q(11),
      I1 => p_3_in(27),
      I2 => Q(12),
      I3 => p_3_in(28),
      O => \reason[0]_i_52_n_0\
    );
\reason[0]_i_54\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(10),
      I1 => p_3_in(26),
      O => \reason[0]_i_54_n_0\
    );
\reason[0]_i_55\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(9),
      I1 => p_3_in(25),
      O => \reason[0]_i_55_n_0\
    );
\reason[0]_i_56\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      O => \reason[0]_i_56_n_0\
    );
\reason[0]_i_57\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(7),
      I1 => p_3_in(23),
      O => \reason[0]_i_57_n_0\
    );
\reason[0]_i_58\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => p_3_in(26),
      I1 => Q(10),
      I2 => Q(11),
      I3 => p_3_in(27),
      O => \reason[0]_i_58_n_0\
    );
\reason[0]_i_59\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => Q(9),
      I1 => p_3_in(25),
      I2 => Q(10),
      I3 => p_3_in(26),
      O => \reason[0]_i_59_n_0\
    );
\reason[0]_i_60\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => p_3_in(24),
      I1 => Q(8),
      I2 => Q(9),
      I3 => p_3_in(25),
      O => \reason[0]_i_60_n_0\
    );
\reason[0]_i_61\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(8),
      I1 => p_3_in(24),
      I2 => p_3_in(23),
      I3 => Q(7),
      O => \reason[0]_i_61_n_0\
    );
\reason[0]_i_63\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(6),
      I1 => p_3_in(22),
      O => \reason[0]_i_63_n_0\
    );
\reason[0]_i_64\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      O => \reason[0]_i_64_n_0\
    );
\reason[0]_i_65\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(4),
      I1 => p_3_in(20),
      O => \reason[0]_i_65_n_0\
    );
\reason[0]_i_66\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      O => \reason[0]_i_66_n_0\
    );
\reason[0]_i_67\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => p_3_in(22),
      I1 => Q(6),
      I2 => Q(7),
      I3 => p_3_in(23),
      O => \reason[0]_i_67_n_0\
    );
\reason[0]_i_68\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      I2 => Q(6),
      I3 => p_3_in(22),
      O => \reason[0]_i_68_n_0\
    );
\reason[0]_i_69\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(5),
      I1 => p_3_in(21),
      I2 => p_3_in(20),
      I3 => Q(4),
      O => \reason[0]_i_69_n_0\
    );
\reason[0]_i_70\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4BB4"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      I2 => Q(4),
      I3 => p_3_in(20),
      O => \reason[0]_i_70_n_0\
    );
\reason[0]_i_71\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(2),
      I1 => p_3_in(18),
      O => \reason[0]_i_71_n_0\
    );
\reason[0]_i_72\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(1),
      I1 => p_3_in(17),
      O => \reason[0]_i_72_n_0\
    );
\reason[0]_i_73\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Q(0),
      I1 => p_3_in(16),
      O => \reason[0]_i_73_n_0\
    );
\reason[0]_i_74\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_3_in(16),
      I1 => Q(0),
      O => \reason[0]_i_74_n_0\
    );
\reason[0]_i_75\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => Q(3),
      I1 => p_3_in(19),
      I2 => p_3_in(18),
      I3 => Q(2),
      O => \reason[0]_i_75_n_0\
    );
\reason[0]_i_76\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => p_3_in(17),
      I1 => Q(1),
      I2 => Q(2),
      I3 => p_3_in(18),
      O => \reason[0]_i_76_n_0\
    );
\reason[0]_i_77\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4BB4"
    )
        port map (
      I0 => Q(0),
      I1 => p_3_in(16),
      I2 => Q(1),
      I3 => p_3_in(17),
      O => \reason[0]_i_77_n_0\
    );
\reason[0]_i_78\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => Q(0),
      I1 => p_3_in(16),
      O => \reason[0]_i_78_n_0\
    );
\reason[0]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2B22"
    )
        port map (
      I0 => Q(15),
      I1 => p_3_in(31),
      I2 => p_3_in(30),
      I3 => Q(14),
      O => \reason[0]_i_9_n_0\
    );
\reason[1]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(13),
      I1 => p_3_in(13),
      I2 => p_3_in(12),
      I3 => \reason_reg[1]_i_3_0\(12),
      O => \reason[1]_i_10_n_0\
    );
\reason[1]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(11),
      I1 => p_3_in(11),
      I2 => p_3_in(10),
      I3 => \reason_reg[1]_i_3_0\(10),
      O => \reason[1]_i_11_n_0\
    );
\reason[1]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(9),
      I1 => p_3_in(9),
      I2 => p_3_in(8),
      I3 => \reason_reg[1]_i_3_0\(8),
      O => \reason[1]_i_12_n_0\
    );
\reason[1]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(15),
      I1 => \reason_reg[1]_i_3_0\(15),
      I2 => p_3_in(14),
      I3 => \reason_reg[1]_i_3_0\(14),
      O => \reason[1]_i_13_n_0\
    );
\reason[1]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(13),
      I1 => \reason_reg[1]_i_3_0\(13),
      I2 => p_3_in(12),
      I3 => \reason_reg[1]_i_3_0\(12),
      O => \reason[1]_i_14_n_0\
    );
\reason[1]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(11),
      I1 => \reason_reg[1]_i_3_0\(11),
      I2 => p_3_in(10),
      I3 => \reason_reg[1]_i_3_0\(10),
      O => \reason[1]_i_15_n_0\
    );
\reason[1]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(9),
      I1 => \reason_reg[1]_i_3_0\(9),
      I2 => p_3_in(8),
      I3 => \reason_reg[1]_i_3_0\(8),
      O => \reason[1]_i_16_n_0\
    );
\reason[1]_i_17\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => decision3,
      I1 => \reason[1]_i_29_n_0\,
      I2 => \reason[1]_i_30_n_0\,
      O => \reason[1]_i_17_n_0\
    );
\reason[1]_i_18\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => decision37_in,
      I1 => \reason[1]_i_32_n_0\,
      I2 => \reason[1]_i_33_n_0\,
      O => \reason[1]_i_18_n_0\
    );
\reason[1]_i_19\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => p_3_in(13),
      I1 => p_3_in(12),
      I2 => p_3_in(15),
      I3 => p_3_in(14),
      O => \reason[1]_i_19_n_0\
    );
\reason[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000000"
    )
        port map (
      I0 => \reason[1]_i_6_n_0\,
      I1 => p_3_in(2),
      I2 => p_3_in(1),
      I3 => p_3_in(3),
      I4 => p_3_in(0),
      I5 => \reason[1]_i_7_n_0\,
      O => \^min_distance_reg[0][2]\
    );
\reason[1]_i_20\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(7),
      I1 => p_3_in(7),
      I2 => p_3_in(6),
      I3 => \reason_reg[1]_i_3_0\(6),
      O => \reason[1]_i_20_n_0\
    );
\reason[1]_i_21\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(5),
      I1 => p_3_in(5),
      I2 => p_3_in(4),
      I3 => \reason_reg[1]_i_3_0\(4),
      O => \reason[1]_i_21_n_0\
    );
\reason[1]_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(3),
      I1 => p_3_in(3),
      I2 => p_3_in(2),
      I3 => \reason_reg[1]_i_3_0\(2),
      O => \reason[1]_i_22_n_0\
    );
\reason[1]_i_23\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(1),
      I1 => p_3_in(1),
      I2 => p_3_in(0),
      I3 => \reason_reg[1]_i_3_0\(0),
      O => \reason[1]_i_23_n_0\
    );
\reason[1]_i_24\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(7),
      I1 => \reason_reg[1]_i_3_0\(7),
      I2 => p_3_in(6),
      I3 => \reason_reg[1]_i_3_0\(6),
      O => \reason[1]_i_24_n_0\
    );
\reason[1]_i_25\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(5),
      I1 => \reason_reg[1]_i_3_0\(5),
      I2 => p_3_in(4),
      I3 => \reason_reg[1]_i_3_0\(4),
      O => \reason[1]_i_25_n_0\
    );
\reason[1]_i_26\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(3),
      I1 => \reason_reg[1]_i_3_0\(3),
      I2 => p_3_in(2),
      I3 => \reason_reg[1]_i_3_0\(2),
      O => \reason[1]_i_26_n_0\
    );
\reason[1]_i_27\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(1),
      I1 => \reason_reg[1]_i_3_0\(1),
      I2 => p_3_in(0),
      I3 => \reason_reg[1]_i_3_0\(0),
      O => \reason[1]_i_27_n_0\
    );
\reason[1]_i_29\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => p_3_in(25),
      I1 => p_3_in(26),
      I2 => p_3_in(24),
      I3 => p_3_in(27),
      I4 => \reason[1]_i_43_n_0\,
      O => \reason[1]_i_29_n_0\
    );
\reason[1]_i_30\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => p_3_in(21),
      I1 => p_3_in(22),
      I2 => p_3_in(20),
      I3 => p_3_in(23),
      I4 => \reason[1]_i_44_n_0\,
      O => \reason[1]_i_30_n_0\
    );
\reason[1]_i_32\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => Q(9),
      I1 => Q(10),
      I2 => Q(8),
      I3 => Q(11),
      I4 => \reason[1]_i_54_n_0\,
      O => \reason[1]_i_32_n_0\
    );
\reason[1]_i_33\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => Q(5),
      I1 => Q(6),
      I2 => Q(4),
      I3 => Q(7),
      I4 => \reason[1]_i_55_n_0\,
      O => \reason[1]_i_33_n_0\
    );
\reason[1]_i_35\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(31),
      I1 => \reason_reg[1]_i_3_0\(15),
      I2 => p_3_in(30),
      I3 => \reason_reg[1]_i_3_0\(14),
      O => \reason[1]_i_35_n_0\
    );
\reason[1]_i_36\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(29),
      I1 => \reason_reg[1]_i_3_0\(13),
      I2 => p_3_in(28),
      I3 => \reason_reg[1]_i_3_0\(12),
      O => \reason[1]_i_36_n_0\
    );
\reason[1]_i_37\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(27),
      I1 => \reason_reg[1]_i_3_0\(11),
      I2 => p_3_in(26),
      I3 => \reason_reg[1]_i_3_0\(10),
      O => \reason[1]_i_37_n_0\
    );
\reason[1]_i_38\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(25),
      I1 => \reason_reg[1]_i_3_0\(9),
      I2 => p_3_in(24),
      I3 => \reason_reg[1]_i_3_0\(8),
      O => \reason[1]_i_38_n_0\
    );
\reason[1]_i_39\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(15),
      I1 => p_3_in(31),
      I2 => \reason_reg[1]_i_3_0\(14),
      I3 => p_3_in(30),
      O => \reason[1]_i_39_n_0\
    );
\reason[1]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \reason[1]_i_17_n_0\,
      I1 => \reason[1]_i_18_n_0\,
      O => \reason[1]_i_18_0\
    );
\reason[1]_i_40\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(13),
      I1 => p_3_in(29),
      I2 => \reason_reg[1]_i_3_0\(12),
      I3 => p_3_in(28),
      O => \reason[1]_i_40_n_0\
    );
\reason[1]_i_41\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(11),
      I1 => p_3_in(27),
      I2 => \reason_reg[1]_i_3_0\(10),
      I3 => p_3_in(26),
      O => \reason[1]_i_41_n_0\
    );
\reason[1]_i_42\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(9),
      I1 => p_3_in(25),
      I2 => \reason_reg[1]_i_3_0\(8),
      I3 => p_3_in(24),
      O => \reason[1]_i_42_n_0\
    );
\reason[1]_i_43\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => p_3_in(31),
      I1 => p_3_in(28),
      I2 => p_3_in(30),
      I3 => p_3_in(29),
      O => \reason[1]_i_43_n_0\
    );
\reason[1]_i_44\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => p_3_in(19),
      I1 => p_3_in(16),
      I2 => p_3_in(18),
      I3 => p_3_in(17),
      O => \reason[1]_i_44_n_0\
    );
\reason[1]_i_46\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(15),
      I1 => Q(15),
      I2 => Q(14),
      I3 => \reason_reg[1]_i_3_0\(14),
      O => \reason[1]_i_46_n_0\
    );
\reason[1]_i_47\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(13),
      I1 => Q(13),
      I2 => Q(12),
      I3 => \reason_reg[1]_i_3_0\(12),
      O => \reason[1]_i_47_n_0\
    );
\reason[1]_i_48\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(11),
      I1 => Q(11),
      I2 => Q(10),
      I3 => \reason_reg[1]_i_3_0\(10),
      O => \reason[1]_i_48_n_0\
    );
\reason[1]_i_49\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(9),
      I1 => Q(9),
      I2 => Q(8),
      I3 => \reason_reg[1]_i_3_0\(8),
      O => \reason[1]_i_49_n_0\
    );
\reason[1]_i_50\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(15),
      I1 => \reason_reg[1]_i_3_0\(15),
      I2 => Q(14),
      I3 => \reason_reg[1]_i_3_0\(14),
      O => \reason[1]_i_50_n_0\
    );
\reason[1]_i_51\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(13),
      I1 => \reason_reg[1]_i_3_0\(13),
      I2 => Q(12),
      I3 => \reason_reg[1]_i_3_0\(12),
      O => \reason[1]_i_51_n_0\
    );
\reason[1]_i_52\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(11),
      I1 => \reason_reg[1]_i_3_0\(11),
      I2 => Q(10),
      I3 => \reason_reg[1]_i_3_0\(10),
      O => \reason[1]_i_52_n_0\
    );
\reason[1]_i_53\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(9),
      I1 => \reason_reg[1]_i_3_0\(9),
      I2 => Q(8),
      I3 => \reason_reg[1]_i_3_0\(8),
      O => \reason[1]_i_53_n_0\
    );
\reason[1]_i_54\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => Q(15),
      I1 => Q(12),
      I2 => Q(14),
      I3 => Q(13),
      O => \reason[1]_i_54_n_0\
    );
\reason[1]_i_55\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => Q(3),
      I1 => Q(0),
      I2 => Q(2),
      I3 => Q(1),
      O => \reason[1]_i_55_n_0\
    );
\reason[1]_i_56\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(23),
      I1 => \reason_reg[1]_i_3_0\(7),
      I2 => p_3_in(22),
      I3 => \reason_reg[1]_i_3_0\(6),
      O => \reason[1]_i_56_n_0\
    );
\reason[1]_i_57\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(21),
      I1 => \reason_reg[1]_i_3_0\(5),
      I2 => p_3_in(20),
      I3 => \reason_reg[1]_i_3_0\(4),
      O => \reason[1]_i_57_n_0\
    );
\reason[1]_i_58\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(19),
      I1 => \reason_reg[1]_i_3_0\(3),
      I2 => p_3_in(18),
      I3 => \reason_reg[1]_i_3_0\(2),
      O => \reason[1]_i_58_n_0\
    );
\reason[1]_i_59\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => p_3_in(17),
      I1 => \reason_reg[1]_i_3_0\(1),
      I2 => p_3_in(16),
      I3 => \reason_reg[1]_i_3_0\(0),
      O => \reason[1]_i_59_n_0\
    );
\reason[1]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => p_3_in(5),
      I1 => p_3_in(4),
      I2 => p_3_in(7),
      I3 => p_3_in(6),
      O => \reason[1]_i_6_n_0\
    );
\reason[1]_i_60\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(7),
      I1 => p_3_in(23),
      I2 => \reason_reg[1]_i_3_0\(6),
      I3 => p_3_in(22),
      O => \reason[1]_i_60_n_0\
    );
\reason[1]_i_61\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(5),
      I1 => p_3_in(21),
      I2 => \reason_reg[1]_i_3_0\(4),
      I3 => p_3_in(20),
      O => \reason[1]_i_61_n_0\
    );
\reason[1]_i_62\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(3),
      I1 => p_3_in(19),
      I2 => \reason_reg[1]_i_3_0\(2),
      I3 => p_3_in(18),
      O => \reason[1]_i_62_n_0\
    );
\reason[1]_i_63\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(1),
      I1 => p_3_in(17),
      I2 => \reason_reg[1]_i_3_0\(0),
      I3 => p_3_in(16),
      O => \reason[1]_i_63_n_0\
    );
\reason[1]_i_64\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(7),
      I1 => Q(7),
      I2 => Q(6),
      I3 => \reason_reg[1]_i_3_0\(6),
      O => \reason[1]_i_64_n_0\
    );
\reason[1]_i_65\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(5),
      I1 => Q(5),
      I2 => Q(4),
      I3 => \reason_reg[1]_i_3_0\(4),
      O => \reason[1]_i_65_n_0\
    );
\reason[1]_i_66\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(3),
      I1 => Q(3),
      I2 => Q(2),
      I3 => \reason_reg[1]_i_3_0\(2),
      O => \reason[1]_i_66_n_0\
    );
\reason[1]_i_67\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(1),
      I1 => Q(1),
      I2 => Q(0),
      I3 => \reason_reg[1]_i_3_0\(0),
      O => \reason[1]_i_67_n_0\
    );
\reason[1]_i_68\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(7),
      I1 => \reason_reg[1]_i_3_0\(7),
      I2 => Q(6),
      I3 => \reason_reg[1]_i_3_0\(6),
      O => \reason[1]_i_68_n_0\
    );
\reason[1]_i_69\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(5),
      I1 => \reason_reg[1]_i_3_0\(5),
      I2 => Q(4),
      I3 => \reason_reg[1]_i_3_0\(4),
      O => \reason[1]_i_69_n_0\
    );
\reason[1]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => p_3_in(8),
      I1 => p_3_in(11),
      I2 => p_3_in(9),
      I3 => p_3_in(10),
      I4 => \reason[1]_i_19_n_0\,
      O => \reason[1]_i_7_n_0\
    );
\reason[1]_i_70\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(3),
      I1 => \reason_reg[1]_i_3_0\(3),
      I2 => Q(2),
      I3 => \reason_reg[1]_i_3_0\(2),
      O => \reason[1]_i_70_n_0\
    );
\reason[1]_i_71\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(1),
      I1 => \reason_reg[1]_i_3_0\(1),
      I2 => Q(0),
      I3 => \reason_reg[1]_i_3_0\(0),
      O => \reason[1]_i_71_n_0\
    );
\reason[1]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \reason_reg[1]_i_3_0\(15),
      I1 => p_3_in(15),
      I2 => p_3_in(14),
      I3 => \reason_reg[1]_i_3_0\(14),
      O => \reason[1]_i_9_n_0\
    );
\reason_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \reason[0]_i_1_n_0\,
      Q => \^status_word\(3),
      R => '0'
    );
\reason_reg[0]_i_17\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[0]_i_17_n_0\,
      CO(2) => \reason_reg[0]_i_17_n_1\,
      CO(1) => \reason_reg[0]_i_17_n_2\,
      CO(0) => \reason_reg[0]_i_17_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_36_n_0\,
      DI(2) => \reason[0]_i_37_n_0\,
      DI(1) => \reason[0]_i_38_n_0\,
      DI(0) => \reason[0]_i_39_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_17_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_40_n_0\,
      S(2) => \reason[0]_i_41_n_0\,
      S(1) => \reason[0]_i_42_n_0\,
      S(0) => \reason[0]_i_43_n_0\
    );
\reason_reg[0]_i_26\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_44_n_0\,
      CO(3) => \reason_reg[0]_i_26_n_0\,
      CO(2) => \reason_reg[0]_i_26_n_1\,
      CO(1) => \reason_reg[0]_i_26_n_2\,
      CO(0) => \reason_reg[0]_i_26_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_45_n_0\,
      DI(2) => \reason[0]_i_46_n_0\,
      DI(1) => \reason[0]_i_47_n_0\,
      DI(0) => \reason[0]_i_48_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_26_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_49_n_0\,
      S(2) => \reason[0]_i_50_n_0\,
      S(1) => \reason[0]_i_51_n_0\,
      S(0) => \reason[0]_i_52_n_0\
    );
\reason_reg[0]_i_44\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_53_n_0\,
      CO(3) => \reason_reg[0]_i_44_n_0\,
      CO(2) => \reason_reg[0]_i_44_n_1\,
      CO(1) => \reason_reg[0]_i_44_n_2\,
      CO(0) => \reason_reg[0]_i_44_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_54_n_0\,
      DI(2) => \reason[0]_i_55_n_0\,
      DI(1) => \reason[0]_i_56_n_0\,
      DI(0) => \reason[0]_i_57_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_44_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_58_n_0\,
      S(2) => \reason[0]_i_59_n_0\,
      S(1) => \reason[0]_i_60_n_0\,
      S(0) => \reason[0]_i_61_n_0\
    );
\reason_reg[0]_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_8_n_0\,
      CO(3) => reason0,
      CO(2) => \reason_reg[0]_i_5_n_1\,
      CO(1) => \reason_reg[0]_i_5_n_2\,
      CO(0) => \reason_reg[0]_i_5_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_9_n_0\,
      DI(2) => \reason[0]_i_10_n_0\,
      DI(1) => \reason[0]_i_11_n_0\,
      DI(0) => \reason[0]_i_12_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_5_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_13_n_0\,
      S(2) => \reason[0]_i_14_n_0\,
      S(1) => \reason[0]_i_15_n_0\,
      S(0) => \reason[0]_i_16_n_0\
    );
\reason_reg[0]_i_53\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_62_n_0\,
      CO(3) => \reason_reg[0]_i_53_n_0\,
      CO(2) => \reason_reg[0]_i_53_n_1\,
      CO(1) => \reason_reg[0]_i_53_n_2\,
      CO(0) => \reason_reg[0]_i_53_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_63_n_0\,
      DI(2) => \reason[0]_i_64_n_0\,
      DI(1) => \reason[0]_i_65_n_0\,
      DI(0) => \reason[0]_i_66_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_53_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_67_n_0\,
      S(2) => \reason[0]_i_68_n_0\,
      S(1) => \reason[0]_i_69_n_0\,
      S(0) => \reason[0]_i_70_n_0\
    );
\reason_reg[0]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_17_n_0\,
      CO(3) => \reason_reg[0]_i_6_n_0\,
      CO(2) => \reason_reg[0]_i_6_n_1\,
      CO(1) => \reason_reg[0]_i_6_n_2\,
      CO(0) => \reason_reg[0]_i_6_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_18_n_0\,
      DI(2) => \reason[0]_i_19_n_0\,
      DI(1) => \reason[0]_i_20_n_0\,
      DI(0) => \reason[0]_i_21_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_6_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_22_n_0\,
      S(2) => \reason[0]_i_23_n_0\,
      S(1) => \reason[0]_i_24_n_0\,
      S(0) => \reason[0]_i_25_n_0\
    );
\reason_reg[0]_i_62\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[0]_i_62_n_0\,
      CO(2) => \reason_reg[0]_i_62_n_1\,
      CO(1) => \reason_reg[0]_i_62_n_2\,
      CO(0) => \reason_reg[0]_i_62_n_3\,
      CYINIT => '1',
      DI(3) => \reason[0]_i_71_n_0\,
      DI(2) => \reason[0]_i_72_n_0\,
      DI(1) => \reason[0]_i_73_n_0\,
      DI(0) => \reason[0]_i_74_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_62_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_75_n_0\,
      S(2) => \reason[0]_i_76_n_0\,
      S(1) => \reason[0]_i_77_n_0\,
      S(0) => \reason[0]_i_78_n_0\
    );
\reason_reg[0]_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[0]_i_26_n_0\,
      CO(3 downto 1) => \NLW_reason_reg[0]_i_7_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \reason_reg[0]_i_7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_reason_reg[0]_i_7_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \reason[0]_i_27_n_0\
    );
\reason_reg[0]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[0]_i_8_n_0\,
      CO(2) => \reason_reg[0]_i_8_n_1\,
      CO(1) => \reason_reg[0]_i_8_n_2\,
      CO(0) => \reason_reg[0]_i_8_n_3\,
      CYINIT => '0',
      DI(3) => \reason[0]_i_28_n_0\,
      DI(2) => \reason[0]_i_29_n_0\,
      DI(1) => \reason[0]_i_30_n_0\,
      DI(0) => \reason[0]_i_31_n_0\,
      O(3 downto 0) => \NLW_reason_reg[0]_i_8_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[0]_i_32_n_0\,
      S(2) => \reason[0]_i_33_n_0\,
      S(1) => \reason[0]_i_34_n_0\,
      S(0) => \reason[0]_i_35_n_0\
    );
\reason_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \reason_reg[1]_0\,
      Q => \^status_word\(4),
      R => '0'
    );
\reason_reg[1]_i_28\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[1]_i_34_n_0\,
      CO(3) => decision3,
      CO(2) => \reason_reg[1]_i_28_n_1\,
      CO(1) => \reason_reg[1]_i_28_n_2\,
      CO(0) => \reason_reg[1]_i_28_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_35_n_0\,
      DI(2) => \reason[1]_i_36_n_0\,
      DI(1) => \reason[1]_i_37_n_0\,
      DI(0) => \reason[1]_i_38_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_28_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_39_n_0\,
      S(2) => \reason[1]_i_40_n_0\,
      S(1) => \reason[1]_i_41_n_0\,
      S(0) => \reason[1]_i_42_n_0\
    );
\reason_reg[1]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[1]_i_8_n_0\,
      CO(3) => \^o38\(0),
      CO(2) => \reason_reg[1]_i_3_n_1\,
      CO(1) => \reason_reg[1]_i_3_n_2\,
      CO(0) => \reason_reg[1]_i_3_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_9_n_0\,
      DI(2) => \reason[1]_i_10_n_0\,
      DI(1) => \reason[1]_i_11_n_0\,
      DI(0) => \reason[1]_i_12_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_3_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_13_n_0\,
      S(2) => \reason[1]_i_14_n_0\,
      S(1) => \reason[1]_i_15_n_0\,
      S(0) => \reason[1]_i_16_n_0\
    );
\reason_reg[1]_i_31\: unisim.vcomponents.CARRY4
     port map (
      CI => \reason_reg[1]_i_45_n_0\,
      CO(3) => decision37_in,
      CO(2) => \reason_reg[1]_i_31_n_1\,
      CO(1) => \reason_reg[1]_i_31_n_2\,
      CO(0) => \reason_reg[1]_i_31_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_46_n_0\,
      DI(2) => \reason[1]_i_47_n_0\,
      DI(1) => \reason[1]_i_48_n_0\,
      DI(0) => \reason[1]_i_49_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_31_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_50_n_0\,
      S(2) => \reason[1]_i_51_n_0\,
      S(1) => \reason[1]_i_52_n_0\,
      S(0) => \reason[1]_i_53_n_0\
    );
\reason_reg[1]_i_34\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[1]_i_34_n_0\,
      CO(2) => \reason_reg[1]_i_34_n_1\,
      CO(1) => \reason_reg[1]_i_34_n_2\,
      CO(0) => \reason_reg[1]_i_34_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_56_n_0\,
      DI(2) => \reason[1]_i_57_n_0\,
      DI(1) => \reason[1]_i_58_n_0\,
      DI(0) => \reason[1]_i_59_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_34_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_60_n_0\,
      S(2) => \reason[1]_i_61_n_0\,
      S(1) => \reason[1]_i_62_n_0\,
      S(0) => \reason[1]_i_63_n_0\
    );
\reason_reg[1]_i_45\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[1]_i_45_n_0\,
      CO(2) => \reason_reg[1]_i_45_n_1\,
      CO(1) => \reason_reg[1]_i_45_n_2\,
      CO(0) => \reason_reg[1]_i_45_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_64_n_0\,
      DI(2) => \reason[1]_i_65_n_0\,
      DI(1) => \reason[1]_i_66_n_0\,
      DI(0) => \reason[1]_i_67_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_45_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_68_n_0\,
      S(2) => \reason[1]_i_69_n_0\,
      S(1) => \reason[1]_i_70_n_0\,
      S(0) => \reason[1]_i_71_n_0\
    );
\reason_reg[1]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \reason_reg[1]_i_8_n_0\,
      CO(2) => \reason_reg[1]_i_8_n_1\,
      CO(1) => \reason_reg[1]_i_8_n_2\,
      CO(0) => \reason_reg[1]_i_8_n_3\,
      CYINIT => '0',
      DI(3) => \reason[1]_i_20_n_0\,
      DI(2) => \reason[1]_i_21_n_0\,
      DI(1) => \reason[1]_i_22_n_0\,
      DI(0) => \reason[1]_i_23_n_0\,
      O(3 downto 0) => \NLW_reason_reg[1]_i_8_O_UNCONNECTED\(3 downto 0),
      S(3) => \reason[1]_i_24_n_0\,
      S(2) => \reason[1]_i_25_n_0\,
      S(1) => \reason[1]_i_26_n_0\,
      S(0) => \reason[1]_i_27_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity lidar_system_lidar_accel_0_0_lidar_accel is
  port (
    scan_active_reg_0 : out STD_LOGIC;
    status_word : out STD_LOGIC_VECTOR ( 11 downto 0 );
    xy_word : out STD_LOGIC_VECTOR ( 31 downto 0 );
    obstacle_led : out STD_LOGIC;
    clk : in STD_LOGIC;
    command_word : in STD_LOGIC_VECTOR ( 28 downto 0 );
    reset_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of lidar_system_lidar_accel_0_0_lidar_accel : entity is "lidar_accel";
end lidar_system_lidar_accel_0_0_lidar_accel;

architecture STRUCTURE of lidar_system_lidar_accel_0_0_lidar_accel is
  signal RESIZE : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal RESIZE0_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal ack_i_1_n_0 : STD_LOGIC;
  signal angle0 : STD_LOGIC;
  signal angle01 : STD_LOGIC;
  signal \angle0_reg_n_0_[0]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[1]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[2]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[3]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[4]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[5]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[6]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[7]\ : STD_LOGIC;
  signal \angle0_reg_n_0_[8]\ : STD_LOGIC;
  signal blocked_cycles_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \blocked_cycles_reg[0]_i_8_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[0]_i_8_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[12]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[16]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[20]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[24]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[28]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[4]_i_6_n_7\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_0\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_1\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_2\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_3\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_4\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_5\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_6\ : STD_LOGIC;
  signal \blocked_cycles_reg[8]_i_6_n_7\ : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal coeff1 : STD_LOGIC;
  signal command_error114_out : STD_LOGIC;
  signal command_error_i_2_n_0 : STD_LOGIC;
  signal command_error_i_5_n_0 : STD_LOGIC;
  signal command_error_i_6_n_0 : STD_LOGIC;
  signal data5 : STD_LOGIC_VECTOR ( 20 downto 0 );
  signal in_available : STD_LOGIC;
  signal in_read : STD_LOGIC;
  signal input_fifo_n_31 : STD_LOGIC;
  signal input_fifo_n_33 : STD_LOGIC;
  signal input_fifo_n_35 : STD_LOGIC;
  signal input_fifo_n_40 : STD_LOGIC;
  signal input_fifo_n_41 : STD_LOGIC;
  signal input_fifo_n_42 : STD_LOGIC;
  signal input_peak : STD_LOGIC;
  signal input_used : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \meta0_reg[distance_mm]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \meta0_reg[in_range]__0\ : STD_LOGIC;
  signal \meta0_reg[sector]\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \meta1_reg[distance_mm]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \meta1_reg[in_range]__0\ : STD_LOGIC;
  signal \meta1_reg[sector]\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \meta2[in_range]\ : STD_LOGIC;
  signal \meta2_reg[distance_mm]\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \meta2_reg[in_range]__0\ : STD_LOGIC;
  signal \meta2_reg[sector_n_0_][0]\ : STD_LOGIC;
  signal \meta2_reg[sector_n_0_][1]\ : STD_LOGIC;
  signal \min_distance[0]__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \min_distance[2][15]_i_10_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_11_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_12_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_13_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_14_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_15_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_16_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_17_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_18_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_19_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_20_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_21_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_22_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_7_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_8_n_0\ : STD_LOGIC;
  signal \min_distance[2][15]_i_9_n_0\ : STD_LOGIC;
  signal \min_distance[3]_1\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \min_distance_reg[2][15]_i_5_n_0\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_5_n_1\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_5_n_2\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_5_n_3\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_6_n_0\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_6_n_1\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_6_n_2\ : STD_LOGIC;
  signal \min_distance_reg[2][15]_i_6_n_3\ : STD_LOGIC;
  signal \min_distance_reg[3]_0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^obstacle_led\ : STD_LOGIC;
  signal obstacle_led_i_10_n_0 : STD_LOGIC;
  signal obstacle_led_i_11_n_0 : STD_LOGIC;
  signal obstacle_led_i_12_n_0 : STD_LOGIC;
  signal obstacle_led_i_13_n_0 : STD_LOGIC;
  signal obstacle_led_i_14_n_0 : STD_LOGIC;
  signal obstacle_led_i_15_n_0 : STD_LOGIC;
  signal obstacle_led_i_16_n_0 : STD_LOGIC;
  signal obstacle_led_i_17_n_0 : STD_LOGIC;
  signal obstacle_led_i_18_n_0 : STD_LOGIC;
  signal obstacle_led_i_19_n_0 : STD_LOGIC;
  signal obstacle_led_i_20_n_0 : STD_LOGIC;
  signal obstacle_led_i_21_n_0 : STD_LOGIC;
  signal obstacle_led_i_2_n_0 : STD_LOGIC;
  signal obstacle_led_i_6_n_0 : STD_LOGIC;
  signal obstacle_led_i_7_n_0 : STD_LOGIC;
  signal obstacle_led_i_8_n_0 : STD_LOGIC;
  signal obstacle_led_i_9_n_0 : STD_LOGIC;
  signal obstacle_led_reg_i_4_n_0 : STD_LOGIC;
  signal obstacle_led_reg_i_4_n_1 : STD_LOGIC;
  signal obstacle_led_reg_i_4_n_2 : STD_LOGIC;
  signal obstacle_led_reg_i_4_n_3 : STD_LOGIC;
  signal obstacle_led_reg_i_5_n_0 : STD_LOGIC;
  signal obstacle_led_reg_i_5_n_1 : STD_LOGIC;
  signal obstacle_led_reg_i_5_n_2 : STD_LOGIC;
  signal obstacle_led_reg_i_5_n_3 : STD_LOGIC;
  signal output_fifo_n_0 : STD_LOGIC;
  signal output_fifo_n_100 : STD_LOGIC;
  signal output_fifo_n_101 : STD_LOGIC;
  signal output_fifo_n_102 : STD_LOGIC;
  signal output_fifo_n_103 : STD_LOGIC;
  signal output_fifo_n_104 : STD_LOGIC;
  signal output_fifo_n_105 : STD_LOGIC;
  signal output_fifo_n_106 : STD_LOGIC;
  signal output_fifo_n_107 : STD_LOGIC;
  signal output_fifo_n_108 : STD_LOGIC;
  signal output_fifo_n_109 : STD_LOGIC;
  signal output_fifo_n_110 : STD_LOGIC;
  signal output_fifo_n_111 : STD_LOGIC;
  signal output_fifo_n_112 : STD_LOGIC;
  signal output_fifo_n_113 : STD_LOGIC;
  signal output_fifo_n_114 : STD_LOGIC;
  signal output_fifo_n_115 : STD_LOGIC;
  signal output_fifo_n_116 : STD_LOGIC;
  signal output_fifo_n_117 : STD_LOGIC;
  signal output_fifo_n_118 : STD_LOGIC;
  signal output_fifo_n_119 : STD_LOGIC;
  signal output_fifo_n_120 : STD_LOGIC;
  signal output_fifo_n_121 : STD_LOGIC;
  signal output_fifo_n_122 : STD_LOGIC;
  signal output_fifo_n_123 : STD_LOGIC;
  signal output_fifo_n_124 : STD_LOGIC;
  signal output_fifo_n_125 : STD_LOGIC;
  signal output_fifo_n_126 : STD_LOGIC;
  signal output_fifo_n_127 : STD_LOGIC;
  signal output_fifo_n_128 : STD_LOGIC;
  signal output_fifo_n_129 : STD_LOGIC;
  signal output_fifo_n_130 : STD_LOGIC;
  signal output_fifo_n_131 : STD_LOGIC;
  signal output_fifo_n_132 : STD_LOGIC;
  signal output_fifo_n_133 : STD_LOGIC;
  signal output_fifo_n_134 : STD_LOGIC;
  signal output_fifo_n_135 : STD_LOGIC;
  signal output_fifo_n_136 : STD_LOGIC;
  signal output_fifo_n_137 : STD_LOGIC;
  signal output_fifo_n_138 : STD_LOGIC;
  signal output_fifo_n_139 : STD_LOGIC;
  signal output_fifo_n_140 : STD_LOGIC;
  signal output_fifo_n_141 : STD_LOGIC;
  signal output_fifo_n_142 : STD_LOGIC;
  signal output_fifo_n_143 : STD_LOGIC;
  signal output_fifo_n_144 : STD_LOGIC;
  signal output_fifo_n_145 : STD_LOGIC;
  signal output_fifo_n_146 : STD_LOGIC;
  signal output_fifo_n_147 : STD_LOGIC;
  signal output_fifo_n_148 : STD_LOGIC;
  signal output_fifo_n_149 : STD_LOGIC;
  signal output_fifo_n_150 : STD_LOGIC;
  signal output_fifo_n_151 : STD_LOGIC;
  signal output_fifo_n_152 : STD_LOGIC;
  signal output_fifo_n_153 : STD_LOGIC;
  signal output_fifo_n_154 : STD_LOGIC;
  signal output_fifo_n_155 : STD_LOGIC;
  signal output_fifo_n_156 : STD_LOGIC;
  signal output_fifo_n_157 : STD_LOGIC;
  signal output_fifo_n_158 : STD_LOGIC;
  signal output_fifo_n_159 : STD_LOGIC;
  signal output_fifo_n_160 : STD_LOGIC;
  signal output_fifo_n_161 : STD_LOGIC;
  signal output_fifo_n_162 : STD_LOGIC;
  signal output_fifo_n_163 : STD_LOGIC;
  signal output_fifo_n_164 : STD_LOGIC;
  signal output_fifo_n_165 : STD_LOGIC;
  signal output_fifo_n_166 : STD_LOGIC;
  signal output_fifo_n_167 : STD_LOGIC;
  signal output_fifo_n_168 : STD_LOGIC;
  signal output_fifo_n_169 : STD_LOGIC;
  signal output_fifo_n_170 : STD_LOGIC;
  signal output_fifo_n_171 : STD_LOGIC;
  signal output_fifo_n_172 : STD_LOGIC;
  signal output_fifo_n_173 : STD_LOGIC;
  signal output_fifo_n_174 : STD_LOGIC;
  signal output_fifo_n_175 : STD_LOGIC;
  signal output_fifo_n_176 : STD_LOGIC;
  signal output_fifo_n_177 : STD_LOGIC;
  signal output_fifo_n_178 : STD_LOGIC;
  signal output_fifo_n_179 : STD_LOGIC;
  signal output_fifo_n_180 : STD_LOGIC;
  signal output_fifo_n_25 : STD_LOGIC;
  signal output_fifo_n_26 : STD_LOGIC;
  signal output_fifo_n_27 : STD_LOGIC;
  signal output_fifo_n_28 : STD_LOGIC;
  signal output_fifo_n_29 : STD_LOGIC;
  signal output_fifo_n_3 : STD_LOGIC;
  signal output_fifo_n_30 : STD_LOGIC;
  signal output_fifo_n_31 : STD_LOGIC;
  signal output_fifo_n_32 : STD_LOGIC;
  signal output_fifo_n_33 : STD_LOGIC;
  signal output_fifo_n_34 : STD_LOGIC;
  signal output_fifo_n_37 : STD_LOGIC;
  signal output_fifo_n_38 : STD_LOGIC;
  signal output_fifo_n_4 : STD_LOGIC;
  signal output_fifo_n_5 : STD_LOGIC;
  signal output_fifo_n_6 : STD_LOGIC;
  signal output_fifo_n_7 : STD_LOGIC;
  signal output_fifo_n_74 : STD_LOGIC;
  signal output_fifo_n_75 : STD_LOGIC;
  signal output_fifo_n_92 : STD_LOGIC;
  signal output_fifo_n_93 : STD_LOGIC;
  signal output_fifo_n_94 : STD_LOGIC;
  signal output_fifo_n_95 : STD_LOGIC;
  signal output_fifo_n_96 : STD_LOGIC;
  signal output_fifo_n_97 : STD_LOGIC;
  signal output_fifo_n_98 : STD_LOGIC;
  signal output_fifo_n_99 : STD_LOGIC;
  signal output_used : STD_LOGIC_VECTOR ( 4 to 4 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_2_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \p_2_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal p_3_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal pending : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal rejected_count_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \rejected_count_reg[0]_i_8_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_4\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_5\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_6\ : STD_LOGIC;
  signal \rejected_count_reg[0]_i_8_n_7\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_6_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_6_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_6_n_5\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_6_n_6\ : STD_LOGIC;
  signal \rejected_count_reg[12]_i_6_n_7\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_4\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_5\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_6\ : STD_LOGIC;
  signal \rejected_count_reg[4]_i_6_n_7\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_0\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_1\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_2\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_3\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_4\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_5\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_6\ : STD_LOGIC;
  signal \rejected_count_reg[8]_i_6_n_7\ : STD_LOGIC;
  signal sample_word : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal \^scan_active_reg_0\ : STD_LOGIC;
  signal scan_complete : STD_LOGIC;
  signal stage0_valid : STD_LOGIC;
  signal stage1_valid : STD_LOGIC;
  signal stage2_valid : STD_LOGIC;
  signal \^status_word\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal steering_n_5 : STD_LOGIC;
  signal steering_n_6 : STD_LOGIC;
  signal steering_n_7 : STD_LOGIC;
  signal threshold_mm : STD_LOGIC;
  signal \threshold_mm[15]_i_10_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_11_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_4_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_5_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_6_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_7_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_8_n_0\ : STD_LOGIC;
  signal \threshold_mm[15]_i_9_n_0\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[0]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[10]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[11]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[12]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[13]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[14]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[15]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[1]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[2]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[3]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[4]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[5]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[6]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[7]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[8]\ : STD_LOGIC;
  signal \threshold_mm_reg_n_0_[9]\ : STD_LOGIC;
  signal \valid_count__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \valid_count_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \valid_count_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \valid_count_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \valid_count_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_3_n_2\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_3_n_3\ : STD_LOGIC;
  signal \valid_count_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \valid_count_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \valid_count_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \valid_count_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \valid_count_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \valid_count_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \valid_count_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \valid_count_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal work_cycles_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \work_cycles_reg[0]_i_9_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[0]_i_9_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[12]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[16]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[20]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[24]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[28]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[4]_i_6_n_7\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_0\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_1\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_2\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_3\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_4\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_5\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_6\ : STD_LOGIC;
  signal \work_cycles_reg[8]_i_6_n_7\ : STD_LOGIC;
  signal x_product_reg_i_100_n_0 : STD_LOGIC;
  signal x_product_reg_i_101_n_0 : STD_LOGIC;
  signal x_product_reg_i_102_n_0 : STD_LOGIC;
  signal x_product_reg_i_103_n_0 : STD_LOGIC;
  signal x_product_reg_i_104_n_0 : STD_LOGIC;
  signal x_product_reg_i_105_n_0 : STD_LOGIC;
  signal x_product_reg_i_106_n_0 : STD_LOGIC;
  signal x_product_reg_i_107_n_0 : STD_LOGIC;
  signal x_product_reg_i_108_n_0 : STD_LOGIC;
  signal x_product_reg_i_109_n_0 : STD_LOGIC;
  signal x_product_reg_i_10_n_0 : STD_LOGIC;
  signal x_product_reg_i_110_n_0 : STD_LOGIC;
  signal x_product_reg_i_111_n_0 : STD_LOGIC;
  signal x_product_reg_i_112_n_0 : STD_LOGIC;
  signal x_product_reg_i_113_n_0 : STD_LOGIC;
  signal x_product_reg_i_114_n_0 : STD_LOGIC;
  signal x_product_reg_i_115_n_0 : STD_LOGIC;
  signal x_product_reg_i_116_n_0 : STD_LOGIC;
  signal x_product_reg_i_117_n_0 : STD_LOGIC;
  signal x_product_reg_i_118_n_0 : STD_LOGIC;
  signal x_product_reg_i_119_n_0 : STD_LOGIC;
  signal x_product_reg_i_11_n_0 : STD_LOGIC;
  signal x_product_reg_i_120_n_0 : STD_LOGIC;
  signal x_product_reg_i_121_n_0 : STD_LOGIC;
  signal x_product_reg_i_122_n_0 : STD_LOGIC;
  signal x_product_reg_i_123_n_0 : STD_LOGIC;
  signal x_product_reg_i_124_n_0 : STD_LOGIC;
  signal x_product_reg_i_125_n_0 : STD_LOGIC;
  signal x_product_reg_i_126_n_0 : STD_LOGIC;
  signal x_product_reg_i_127_n_0 : STD_LOGIC;
  signal x_product_reg_i_128_n_0 : STD_LOGIC;
  signal x_product_reg_i_129_n_0 : STD_LOGIC;
  signal x_product_reg_i_12_n_0 : STD_LOGIC;
  signal x_product_reg_i_130_n_0 : STD_LOGIC;
  signal x_product_reg_i_131_n_0 : STD_LOGIC;
  signal x_product_reg_i_132_n_0 : STD_LOGIC;
  signal x_product_reg_i_133_n_0 : STD_LOGIC;
  signal x_product_reg_i_134_n_0 : STD_LOGIC;
  signal x_product_reg_i_135_n_0 : STD_LOGIC;
  signal x_product_reg_i_136_n_0 : STD_LOGIC;
  signal x_product_reg_i_137_n_0 : STD_LOGIC;
  signal x_product_reg_i_138_n_0 : STD_LOGIC;
  signal x_product_reg_i_139_n_0 : STD_LOGIC;
  signal x_product_reg_i_13_n_0 : STD_LOGIC;
  signal x_product_reg_i_140_n_0 : STD_LOGIC;
  signal x_product_reg_i_14_n_0 : STD_LOGIC;
  signal x_product_reg_i_15_n_0 : STD_LOGIC;
  signal x_product_reg_i_16_n_0 : STD_LOGIC;
  signal x_product_reg_i_17_n_0 : STD_LOGIC;
  signal x_product_reg_i_18_n_0 : STD_LOGIC;
  signal x_product_reg_i_19_n_0 : STD_LOGIC;
  signal x_product_reg_i_1_n_0 : STD_LOGIC;
  signal x_product_reg_i_20_n_0 : STD_LOGIC;
  signal x_product_reg_i_21_n_0 : STD_LOGIC;
  signal x_product_reg_i_22_n_0 : STD_LOGIC;
  signal x_product_reg_i_23_n_0 : STD_LOGIC;
  signal x_product_reg_i_24_n_0 : STD_LOGIC;
  signal x_product_reg_i_25_n_0 : STD_LOGIC;
  signal x_product_reg_i_26_n_0 : STD_LOGIC;
  signal x_product_reg_i_27_n_0 : STD_LOGIC;
  signal x_product_reg_i_28_n_0 : STD_LOGIC;
  signal x_product_reg_i_29_n_0 : STD_LOGIC;
  signal x_product_reg_i_2_n_0 : STD_LOGIC;
  signal x_product_reg_i_30_n_0 : STD_LOGIC;
  signal x_product_reg_i_31_n_0 : STD_LOGIC;
  signal x_product_reg_i_32_n_0 : STD_LOGIC;
  signal x_product_reg_i_33_n_0 : STD_LOGIC;
  signal x_product_reg_i_34_n_0 : STD_LOGIC;
  signal x_product_reg_i_35_n_0 : STD_LOGIC;
  signal x_product_reg_i_36_n_0 : STD_LOGIC;
  signal x_product_reg_i_37_n_0 : STD_LOGIC;
  signal x_product_reg_i_38_n_0 : STD_LOGIC;
  signal x_product_reg_i_39_n_0 : STD_LOGIC;
  signal x_product_reg_i_3_n_0 : STD_LOGIC;
  signal x_product_reg_i_40_n_0 : STD_LOGIC;
  signal x_product_reg_i_41_n_0 : STD_LOGIC;
  signal x_product_reg_i_42_n_0 : STD_LOGIC;
  signal x_product_reg_i_43_n_0 : STD_LOGIC;
  signal x_product_reg_i_44_n_0 : STD_LOGIC;
  signal x_product_reg_i_45_n_0 : STD_LOGIC;
  signal x_product_reg_i_46_n_0 : STD_LOGIC;
  signal x_product_reg_i_47_n_0 : STD_LOGIC;
  signal x_product_reg_i_48_n_0 : STD_LOGIC;
  signal x_product_reg_i_49_n_0 : STD_LOGIC;
  signal x_product_reg_i_4_n_0 : STD_LOGIC;
  signal x_product_reg_i_50_n_0 : STD_LOGIC;
  signal x_product_reg_i_51_n_0 : STD_LOGIC;
  signal x_product_reg_i_52_n_0 : STD_LOGIC;
  signal x_product_reg_i_53_n_0 : STD_LOGIC;
  signal x_product_reg_i_54_n_0 : STD_LOGIC;
  signal x_product_reg_i_55_n_0 : STD_LOGIC;
  signal x_product_reg_i_56_n_0 : STD_LOGIC;
  signal x_product_reg_i_57_n_0 : STD_LOGIC;
  signal x_product_reg_i_58_n_0 : STD_LOGIC;
  signal x_product_reg_i_59_n_0 : STD_LOGIC;
  signal x_product_reg_i_5_n_0 : STD_LOGIC;
  signal x_product_reg_i_60_n_0 : STD_LOGIC;
  signal x_product_reg_i_61_n_0 : STD_LOGIC;
  signal x_product_reg_i_62_n_0 : STD_LOGIC;
  signal x_product_reg_i_63_n_0 : STD_LOGIC;
  signal x_product_reg_i_64_n_0 : STD_LOGIC;
  signal x_product_reg_i_65_n_0 : STD_LOGIC;
  signal x_product_reg_i_66_n_0 : STD_LOGIC;
  signal x_product_reg_i_67_n_0 : STD_LOGIC;
  signal x_product_reg_i_68_n_0 : STD_LOGIC;
  signal x_product_reg_i_69_n_0 : STD_LOGIC;
  signal x_product_reg_i_6_n_0 : STD_LOGIC;
  signal x_product_reg_i_70_n_0 : STD_LOGIC;
  signal x_product_reg_i_71_n_0 : STD_LOGIC;
  signal x_product_reg_i_72_n_0 : STD_LOGIC;
  signal x_product_reg_i_73_n_0 : STD_LOGIC;
  signal x_product_reg_i_74_n_0 : STD_LOGIC;
  signal x_product_reg_i_75_n_0 : STD_LOGIC;
  signal x_product_reg_i_76_n_0 : STD_LOGIC;
  signal x_product_reg_i_77_n_0 : STD_LOGIC;
  signal x_product_reg_i_78_n_0 : STD_LOGIC;
  signal x_product_reg_i_79_n_0 : STD_LOGIC;
  signal x_product_reg_i_7_n_0 : STD_LOGIC;
  signal x_product_reg_i_80_n_0 : STD_LOGIC;
  signal x_product_reg_i_81_n_0 : STD_LOGIC;
  signal x_product_reg_i_82_n_0 : STD_LOGIC;
  signal x_product_reg_i_83_n_0 : STD_LOGIC;
  signal x_product_reg_i_84_n_0 : STD_LOGIC;
  signal x_product_reg_i_85_n_0 : STD_LOGIC;
  signal x_product_reg_i_86_n_0 : STD_LOGIC;
  signal x_product_reg_i_87_n_0 : STD_LOGIC;
  signal x_product_reg_i_88_n_0 : STD_LOGIC;
  signal x_product_reg_i_89_n_0 : STD_LOGIC;
  signal x_product_reg_i_8_n_0 : STD_LOGIC;
  signal x_product_reg_i_90_n_0 : STD_LOGIC;
  signal x_product_reg_i_91_n_0 : STD_LOGIC;
  signal x_product_reg_i_92_n_0 : STD_LOGIC;
  signal x_product_reg_i_93_n_0 : STD_LOGIC;
  signal x_product_reg_i_94_n_0 : STD_LOGIC;
  signal x_product_reg_i_95_n_0 : STD_LOGIC;
  signal x_product_reg_i_96_n_0 : STD_LOGIC;
  signal x_product_reg_i_97_n_0 : STD_LOGIC;
  signal x_product_reg_i_98_n_0 : STD_LOGIC;
  signal x_product_reg_i_99_n_0 : STD_LOGIC;
  signal x_product_reg_i_9_n_0 : STD_LOGIC;
  signal x_product_reg_n_100 : STD_LOGIC;
  signal x_product_reg_n_101 : STD_LOGIC;
  signal x_product_reg_n_102 : STD_LOGIC;
  signal x_product_reg_n_103 : STD_LOGIC;
  signal x_product_reg_n_104 : STD_LOGIC;
  signal x_product_reg_n_105 : STD_LOGIC;
  signal x_product_reg_n_74 : STD_LOGIC;
  signal x_product_reg_n_75 : STD_LOGIC;
  signal x_product_reg_n_76 : STD_LOGIC;
  signal x_product_reg_n_92 : STD_LOGIC;
  signal x_product_reg_n_93 : STD_LOGIC;
  signal x_product_reg_n_94 : STD_LOGIC;
  signal x_product_reg_n_95 : STD_LOGIC;
  signal x_product_reg_n_96 : STD_LOGIC;
  signal x_product_reg_n_97 : STD_LOGIC;
  signal x_product_reg_n_98 : STD_LOGIC;
  signal x_product_reg_n_99 : STD_LOGIC;
  signal \xy_word[0]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[0]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[10]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[11]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[12]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[13]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[14]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[15]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[16]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[16]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[17]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[17]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[18]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[18]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[19]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[19]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[1]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[1]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[20]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[20]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[21]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[22]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[23]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[24]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[25]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[26]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[27]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[28]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[29]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[2]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[2]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[30]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[31]_i_6_n_0\ : STD_LOGIC;
  signal \xy_word[31]_i_7_n_0\ : STD_LOGIC;
  signal \xy_word[3]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[3]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[4]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[4]_i_3_n_0\ : STD_LOGIC;
  signal \xy_word[5]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[6]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[7]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[8]_i_2_n_0\ : STD_LOGIC;
  signal \xy_word[9]_i_2_n_0\ : STD_LOGIC;
  signal y_product_reg_i_100_n_0 : STD_LOGIC;
  signal y_product_reg_i_101_n_0 : STD_LOGIC;
  signal y_product_reg_i_102_n_0 : STD_LOGIC;
  signal y_product_reg_i_103_n_0 : STD_LOGIC;
  signal y_product_reg_i_104_n_0 : STD_LOGIC;
  signal y_product_reg_i_105_n_0 : STD_LOGIC;
  signal y_product_reg_i_106_n_0 : STD_LOGIC;
  signal y_product_reg_i_107_n_0 : STD_LOGIC;
  signal y_product_reg_i_108_n_0 : STD_LOGIC;
  signal y_product_reg_i_109_n_0 : STD_LOGIC;
  signal y_product_reg_i_10_n_0 : STD_LOGIC;
  signal y_product_reg_i_110_n_0 : STD_LOGIC;
  signal y_product_reg_i_111_n_0 : STD_LOGIC;
  signal y_product_reg_i_112_n_0 : STD_LOGIC;
  signal y_product_reg_i_113_n_0 : STD_LOGIC;
  signal y_product_reg_i_114_n_0 : STD_LOGIC;
  signal y_product_reg_i_115_n_0 : STD_LOGIC;
  signal y_product_reg_i_116_n_0 : STD_LOGIC;
  signal y_product_reg_i_117_n_0 : STD_LOGIC;
  signal y_product_reg_i_118_n_0 : STD_LOGIC;
  signal y_product_reg_i_119_n_0 : STD_LOGIC;
  signal y_product_reg_i_11_n_0 : STD_LOGIC;
  signal y_product_reg_i_120_n_0 : STD_LOGIC;
  signal y_product_reg_i_121_n_0 : STD_LOGIC;
  signal y_product_reg_i_122_n_0 : STD_LOGIC;
  signal y_product_reg_i_123_n_0 : STD_LOGIC;
  signal y_product_reg_i_124_n_0 : STD_LOGIC;
  signal y_product_reg_i_125_n_0 : STD_LOGIC;
  signal y_product_reg_i_126_n_0 : STD_LOGIC;
  signal y_product_reg_i_127_n_0 : STD_LOGIC;
  signal y_product_reg_i_128_n_0 : STD_LOGIC;
  signal y_product_reg_i_129_n_0 : STD_LOGIC;
  signal y_product_reg_i_12_n_0 : STD_LOGIC;
  signal y_product_reg_i_130_n_0 : STD_LOGIC;
  signal y_product_reg_i_131_n_0 : STD_LOGIC;
  signal y_product_reg_i_132_n_0 : STD_LOGIC;
  signal y_product_reg_i_133_n_0 : STD_LOGIC;
  signal y_product_reg_i_134_n_0 : STD_LOGIC;
  signal y_product_reg_i_135_n_0 : STD_LOGIC;
  signal y_product_reg_i_136_n_0 : STD_LOGIC;
  signal y_product_reg_i_137_n_0 : STD_LOGIC;
  signal y_product_reg_i_138_n_0 : STD_LOGIC;
  signal y_product_reg_i_139_n_0 : STD_LOGIC;
  signal y_product_reg_i_13_n_0 : STD_LOGIC;
  signal y_product_reg_i_140_n_0 : STD_LOGIC;
  signal y_product_reg_i_141_n_0 : STD_LOGIC;
  signal y_product_reg_i_142_n_0 : STD_LOGIC;
  signal y_product_reg_i_14_n_0 : STD_LOGIC;
  signal y_product_reg_i_15_n_0 : STD_LOGIC;
  signal y_product_reg_i_16_n_0 : STD_LOGIC;
  signal y_product_reg_i_17_n_0 : STD_LOGIC;
  signal y_product_reg_i_18_n_0 : STD_LOGIC;
  signal y_product_reg_i_19_n_0 : STD_LOGIC;
  signal y_product_reg_i_1_n_0 : STD_LOGIC;
  signal y_product_reg_i_20_n_0 : STD_LOGIC;
  signal y_product_reg_i_21_n_0 : STD_LOGIC;
  signal y_product_reg_i_22_n_0 : STD_LOGIC;
  signal y_product_reg_i_23_n_0 : STD_LOGIC;
  signal y_product_reg_i_24_n_0 : STD_LOGIC;
  signal y_product_reg_i_25_n_0 : STD_LOGIC;
  signal y_product_reg_i_26_n_0 : STD_LOGIC;
  signal y_product_reg_i_27_n_0 : STD_LOGIC;
  signal y_product_reg_i_28_n_0 : STD_LOGIC;
  signal y_product_reg_i_29_n_0 : STD_LOGIC;
  signal y_product_reg_i_2_n_0 : STD_LOGIC;
  signal y_product_reg_i_30_n_0 : STD_LOGIC;
  signal y_product_reg_i_31_n_0 : STD_LOGIC;
  signal y_product_reg_i_32_n_0 : STD_LOGIC;
  signal y_product_reg_i_33_n_0 : STD_LOGIC;
  signal y_product_reg_i_34_n_0 : STD_LOGIC;
  signal y_product_reg_i_35_n_0 : STD_LOGIC;
  signal y_product_reg_i_36_n_0 : STD_LOGIC;
  signal y_product_reg_i_37_n_0 : STD_LOGIC;
  signal y_product_reg_i_38_n_0 : STD_LOGIC;
  signal y_product_reg_i_39_n_0 : STD_LOGIC;
  signal y_product_reg_i_3_n_0 : STD_LOGIC;
  signal y_product_reg_i_40_n_0 : STD_LOGIC;
  signal y_product_reg_i_41_n_0 : STD_LOGIC;
  signal y_product_reg_i_42_n_0 : STD_LOGIC;
  signal y_product_reg_i_43_n_0 : STD_LOGIC;
  signal y_product_reg_i_44_n_0 : STD_LOGIC;
  signal y_product_reg_i_45_n_0 : STD_LOGIC;
  signal y_product_reg_i_46_n_0 : STD_LOGIC;
  signal y_product_reg_i_47_n_0 : STD_LOGIC;
  signal y_product_reg_i_48_n_0 : STD_LOGIC;
  signal y_product_reg_i_49_n_0 : STD_LOGIC;
  signal y_product_reg_i_4_n_0 : STD_LOGIC;
  signal y_product_reg_i_50_n_0 : STD_LOGIC;
  signal y_product_reg_i_51_n_0 : STD_LOGIC;
  signal y_product_reg_i_52_n_0 : STD_LOGIC;
  signal y_product_reg_i_53_n_0 : STD_LOGIC;
  signal y_product_reg_i_54_n_0 : STD_LOGIC;
  signal y_product_reg_i_55_n_0 : STD_LOGIC;
  signal y_product_reg_i_56_n_0 : STD_LOGIC;
  signal y_product_reg_i_57_n_0 : STD_LOGIC;
  signal y_product_reg_i_58_n_0 : STD_LOGIC;
  signal y_product_reg_i_59_n_0 : STD_LOGIC;
  signal y_product_reg_i_5_n_0 : STD_LOGIC;
  signal y_product_reg_i_60_n_0 : STD_LOGIC;
  signal y_product_reg_i_61_n_0 : STD_LOGIC;
  signal y_product_reg_i_62_n_0 : STD_LOGIC;
  signal y_product_reg_i_63_n_0 : STD_LOGIC;
  signal y_product_reg_i_64_n_0 : STD_LOGIC;
  signal y_product_reg_i_65_n_0 : STD_LOGIC;
  signal y_product_reg_i_66_n_0 : STD_LOGIC;
  signal y_product_reg_i_67_n_0 : STD_LOGIC;
  signal y_product_reg_i_68_n_0 : STD_LOGIC;
  signal y_product_reg_i_69_n_0 : STD_LOGIC;
  signal y_product_reg_i_6_n_0 : STD_LOGIC;
  signal y_product_reg_i_70_n_0 : STD_LOGIC;
  signal y_product_reg_i_71_n_0 : STD_LOGIC;
  signal y_product_reg_i_72_n_0 : STD_LOGIC;
  signal y_product_reg_i_73_n_0 : STD_LOGIC;
  signal y_product_reg_i_74_n_0 : STD_LOGIC;
  signal y_product_reg_i_75_n_0 : STD_LOGIC;
  signal y_product_reg_i_76_n_0 : STD_LOGIC;
  signal y_product_reg_i_77_n_0 : STD_LOGIC;
  signal y_product_reg_i_78_n_0 : STD_LOGIC;
  signal y_product_reg_i_79_n_0 : STD_LOGIC;
  signal y_product_reg_i_7_n_0 : STD_LOGIC;
  signal y_product_reg_i_80_n_0 : STD_LOGIC;
  signal y_product_reg_i_81_n_0 : STD_LOGIC;
  signal y_product_reg_i_82_n_0 : STD_LOGIC;
  signal y_product_reg_i_83_n_0 : STD_LOGIC;
  signal y_product_reg_i_84_n_0 : STD_LOGIC;
  signal y_product_reg_i_85_n_0 : STD_LOGIC;
  signal y_product_reg_i_86_n_0 : STD_LOGIC;
  signal y_product_reg_i_87_n_0 : STD_LOGIC;
  signal y_product_reg_i_88_n_0 : STD_LOGIC;
  signal y_product_reg_i_89_n_0 : STD_LOGIC;
  signal y_product_reg_i_8_n_0 : STD_LOGIC;
  signal y_product_reg_i_90_n_0 : STD_LOGIC;
  signal y_product_reg_i_91_n_0 : STD_LOGIC;
  signal y_product_reg_i_92_n_0 : STD_LOGIC;
  signal y_product_reg_i_93_n_0 : STD_LOGIC;
  signal y_product_reg_i_94_n_0 : STD_LOGIC;
  signal y_product_reg_i_95_n_0 : STD_LOGIC;
  signal y_product_reg_i_96_n_0 : STD_LOGIC;
  signal y_product_reg_i_97_n_0 : STD_LOGIC;
  signal y_product_reg_i_98_n_0 : STD_LOGIC;
  signal y_product_reg_i_99_n_0 : STD_LOGIC;
  signal y_product_reg_i_9_n_0 : STD_LOGIC;
  signal y_product_reg_n_100 : STD_LOGIC;
  signal y_product_reg_n_101 : STD_LOGIC;
  signal y_product_reg_n_102 : STD_LOGIC;
  signal y_product_reg_n_103 : STD_LOGIC;
  signal y_product_reg_n_104 : STD_LOGIC;
  signal y_product_reg_n_105 : STD_LOGIC;
  signal y_product_reg_n_74 : STD_LOGIC;
  signal y_product_reg_n_75 : STD_LOGIC;
  signal y_product_reg_n_76 : STD_LOGIC;
  signal y_product_reg_n_92 : STD_LOGIC;
  signal y_product_reg_n_93 : STD_LOGIC;
  signal y_product_reg_n_94 : STD_LOGIC;
  signal y_product_reg_n_95 : STD_LOGIC;
  signal y_product_reg_n_96 : STD_LOGIC;
  signal y_product_reg_n_97 : STD_LOGIC;
  signal y_product_reg_n_98 : STD_LOGIC;
  signal y_product_reg_n_99 : STD_LOGIC;
  signal \NLW_blocked_cycles_reg[28]_i_6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_blocked_cycles_reg[28]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_min_distance_reg[2][15]_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_min_distance_reg[2][15]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_obstacle_led_reg_i_4_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_obstacle_led_reg_i_5_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_rejected_count_reg[12]_i_6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_rejected_count_reg[12]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_valid_count_reg[15]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_valid_count_reg[15]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_work_cycles_reg[28]_i_6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_work_cycles_reg[28]_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_x_product_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_x_product_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_x_product_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_x_product_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_x_product_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 33 );
  signal NLW_x_product_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_y_product_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_y_product_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_y_product_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_y_product_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_y_product_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 33 );
  signal NLW_y_product_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of ack_i_1 : label is "soft_lutpair55";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[0]_i_8\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[12]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[16]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[20]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[24]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[28]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[4]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \blocked_cycles_reg[8]_i_6\ : label is 35;
  attribute SOFT_HLUTNM of command_error_i_2 : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of command_error_i_5 : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of command_error_i_6 : label is "soft_lutpair51";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \min_distance_reg[2][15]_i_5\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \min_distance_reg[2][15]_i_6\ : label is 11;
  attribute SOFT_HLUTNM of obstacle_led_i_2 : label is "soft_lutpair55";
  attribute COMPARATOR_THRESHOLD of obstacle_led_reg_i_4 : label is 11;
  attribute COMPARATOR_THRESHOLD of obstacle_led_reg_i_5 : label is 11;
  attribute ADDER_THRESHOLD of \rejected_count_reg[0]_i_8\ : label is 35;
  attribute ADDER_THRESHOLD of \rejected_count_reg[12]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \rejected_count_reg[4]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \rejected_count_reg[8]_i_6\ : label is 35;
  attribute SOFT_HLUTNM of \threshold_mm[15]_i_10\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \threshold_mm[15]_i_9\ : label is "soft_lutpair56";
  attribute ADDER_THRESHOLD of \valid_count_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \valid_count_reg[15]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \valid_count_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \valid_count_reg[8]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[0]_i_9\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[12]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[16]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[20]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[24]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[28]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[4]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \work_cycles_reg[8]_i_6\ : label is 35;
  attribute SOFT_HLUTNM of x_product_reg_i_17 : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of x_product_reg_i_61 : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of x_product_reg_i_62 : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of x_product_reg_i_67 : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \xy_word[31]_i_6\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of y_product_reg_i_18 : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of y_product_reg_i_19 : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of y_product_reg_i_20 : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of y_product_reg_i_62 : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of y_product_reg_i_65 : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of y_product_reg_i_66 : label is "soft_lutpair52";
begin
  obstacle_led <= \^obstacle_led\;
  scan_active_reg_0 <= \^scan_active_reg_0\;
  status_word(11 downto 0) <= \^status_word\(11 downto 0);
ack_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => command_word(28),
      I1 => pending,
      I2 => \^status_word\(11),
      O => ack_i_1_n_0
    );
ack_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => ack_i_1_n_0,
      Q => \^status_word\(11),
      R => clear
    );
\angle0_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(16),
      Q => \angle0_reg_n_0_[0]\,
      R => output_fifo_n_0
    );
\angle0_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(17),
      Q => \angle0_reg_n_0_[1]\,
      R => output_fifo_n_0
    );
\angle0_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(18),
      Q => \angle0_reg_n_0_[2]\,
      R => output_fifo_n_0
    );
\angle0_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(19),
      Q => \angle0_reg_n_0_[3]\,
      R => output_fifo_n_0
    );
\angle0_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(20),
      Q => \angle0_reg_n_0_[4]\,
      R => output_fifo_n_0
    );
\angle0_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(21),
      Q => \angle0_reg_n_0_[5]\,
      R => output_fifo_n_0
    );
\angle0_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(22),
      Q => \angle0_reg_n_0_[6]\,
      R => output_fifo_n_0
    );
\angle0_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(23),
      Q => \angle0_reg_n_0_[7]\,
      R => output_fifo_n_0
    );
\angle0_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => angle0,
      D => sample_word(24),
      Q => \angle0_reg_n_0_[8]\,
      R => output_fifo_n_0
    );
\blocked_cycles_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_149,
      Q => blocked_cycles_reg(0),
      R => clear
    );
\blocked_cycles_reg[0]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \blocked_cycles_reg[0]_i_8_n_0\,
      CO(2) => \blocked_cycles_reg[0]_i_8_n_1\,
      CO(1) => \blocked_cycles_reg[0]_i_8_n_2\,
      CO(0) => \blocked_cycles_reg[0]_i_8_n_3\,
      CYINIT => blocked_cycles_reg(0),
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[0]_i_8_n_4\,
      O(2) => \blocked_cycles_reg[0]_i_8_n_5\,
      O(1) => \blocked_cycles_reg[0]_i_8_n_6\,
      O(0) => \blocked_cycles_reg[0]_i_8_n_7\,
      S(3 downto 0) => blocked_cycles_reg(4 downto 1)
    );
\blocked_cycles_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_155,
      Q => blocked_cycles_reg(10),
      R => clear
    );
\blocked_cycles_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_154,
      Q => blocked_cycles_reg(11),
      R => clear
    );
\blocked_cycles_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_161,
      Q => blocked_cycles_reg(12),
      R => clear
    );
\blocked_cycles_reg[12]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[8]_i_6_n_0\,
      CO(3) => \blocked_cycles_reg[12]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[12]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[12]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[12]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[12]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[12]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[12]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[12]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(16 downto 13)
    );
\blocked_cycles_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_160,
      Q => blocked_cycles_reg(13),
      R => clear
    );
\blocked_cycles_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_159,
      Q => blocked_cycles_reg(14),
      R => clear
    );
\blocked_cycles_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_158,
      Q => blocked_cycles_reg(15),
      R => clear
    );
\blocked_cycles_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_165,
      Q => blocked_cycles_reg(16),
      R => clear
    );
\blocked_cycles_reg[16]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[12]_i_6_n_0\,
      CO(3) => \blocked_cycles_reg[16]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[16]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[16]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[16]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[16]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[16]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[16]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[16]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(20 downto 17)
    );
\blocked_cycles_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_164,
      Q => blocked_cycles_reg(17),
      R => clear
    );
\blocked_cycles_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_163,
      Q => blocked_cycles_reg(18),
      R => clear
    );
\blocked_cycles_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_162,
      Q => blocked_cycles_reg(19),
      R => clear
    );
\blocked_cycles_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_148,
      Q => blocked_cycles_reg(1),
      R => clear
    );
\blocked_cycles_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_169,
      Q => blocked_cycles_reg(20),
      R => clear
    );
\blocked_cycles_reg[20]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[16]_i_6_n_0\,
      CO(3) => \blocked_cycles_reg[20]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[20]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[20]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[20]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[20]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[20]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[20]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[20]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(24 downto 21)
    );
\blocked_cycles_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_168,
      Q => blocked_cycles_reg(21),
      R => clear
    );
\blocked_cycles_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_167,
      Q => blocked_cycles_reg(22),
      R => clear
    );
\blocked_cycles_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_166,
      Q => blocked_cycles_reg(23),
      R => clear
    );
\blocked_cycles_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_173,
      Q => blocked_cycles_reg(24),
      R => clear
    );
\blocked_cycles_reg[24]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[20]_i_6_n_0\,
      CO(3) => \blocked_cycles_reg[24]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[24]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[24]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[24]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[24]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[24]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[24]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[24]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(28 downto 25)
    );
\blocked_cycles_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_172,
      Q => blocked_cycles_reg(25),
      R => clear
    );
\blocked_cycles_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_171,
      Q => blocked_cycles_reg(26),
      R => clear
    );
\blocked_cycles_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_170,
      Q => blocked_cycles_reg(27),
      R => clear
    );
\blocked_cycles_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_177,
      Q => blocked_cycles_reg(28),
      R => clear
    );
\blocked_cycles_reg[28]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[24]_i_6_n_0\,
      CO(3 downto 2) => \NLW_blocked_cycles_reg[28]_i_6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \blocked_cycles_reg[28]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[28]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_blocked_cycles_reg[28]_i_6_O_UNCONNECTED\(3),
      O(2) => \blocked_cycles_reg[28]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[28]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[28]_i_6_n_7\,
      S(3) => '0',
      S(2 downto 0) => blocked_cycles_reg(31 downto 29)
    );
\blocked_cycles_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_176,
      Q => blocked_cycles_reg(29),
      R => clear
    );
\blocked_cycles_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_147,
      Q => blocked_cycles_reg(2),
      R => clear
    );
\blocked_cycles_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_175,
      Q => blocked_cycles_reg(30),
      R => clear
    );
\blocked_cycles_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_174,
      Q => blocked_cycles_reg(31),
      R => clear
    );
\blocked_cycles_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_146,
      Q => blocked_cycles_reg(3),
      R => clear
    );
\blocked_cycles_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_153,
      Q => blocked_cycles_reg(4),
      R => clear
    );
\blocked_cycles_reg[4]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[0]_i_8_n_0\,
      CO(3) => \blocked_cycles_reg[4]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[4]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[4]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[4]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[4]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[4]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[4]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[4]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(8 downto 5)
    );
\blocked_cycles_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_152,
      Q => blocked_cycles_reg(5),
      R => clear
    );
\blocked_cycles_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_151,
      Q => blocked_cycles_reg(6),
      R => clear
    );
\blocked_cycles_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_150,
      Q => blocked_cycles_reg(7),
      R => clear
    );
\blocked_cycles_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_157,
      Q => blocked_cycles_reg(8),
      R => clear
    );
\blocked_cycles_reg[8]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \blocked_cycles_reg[4]_i_6_n_0\,
      CO(3) => \blocked_cycles_reg[8]_i_6_n_0\,
      CO(2) => \blocked_cycles_reg[8]_i_6_n_1\,
      CO(1) => \blocked_cycles_reg[8]_i_6_n_2\,
      CO(0) => \blocked_cycles_reg[8]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \blocked_cycles_reg[8]_i_6_n_4\,
      O(2) => \blocked_cycles_reg[8]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[8]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[8]_i_6_n_7\,
      S(3 downto 0) => blocked_cycles_reg(12 downto 9)
    );
\blocked_cycles_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_74,
      D => output_fifo_n_156,
      Q => blocked_cycles_reg(9),
      R => clear
    );
command_error_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => command_word(26),
      I1 => command_word(27),
      O => command_error_i_2_n_0
    );
command_error_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E0"
    )
        port map (
      I0 => command_error_i_6_n_0,
      I1 => command_word(3),
      I2 => command_word(27),
      I3 => command_word(26),
      I4 => command_word(25),
      O => command_error_i_5_n_0
    );
command_error_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => command_word(2),
      I1 => command_word(1),
      I2 => \^scan_active_reg_0\,
      O => command_error_i_6_n_0
    );
command_error_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => input_fifo_n_40,
      Q => \^status_word\(7),
      R => clear
    );
input_fifo: entity work.lidar_system_lidar_accel_0_0_lidar_fifo
     port map (
      CO(0) => obstacle_led_reg_i_4_n_0,
      D(1 downto 0) => \meta0_reg[sector]\(1 downto 0),
      O38(0) => steering_n_5,
      Q(4 downto 0) => data5(4 downto 0),
      angle0 => angle0,
      angle01 => angle01,
      clk => clk,
      command_error114_out => command_error114_out,
      command_error_reg => input_fifo_n_40,
      command_error_reg_0 => command_error_i_2_n_0,
      command_error_reg_1 => output_fifo_n_37,
      command_error_reg_2 => command_error_i_5_n_0,
      command_word(28 downto 0) => command_word(28 downto 0),
      \count_reg[0]_0\(0) => output_used(4),
      \count_reg[4]_0\ => output_fifo_n_3,
      in_available => in_available,
      in_read => in_read,
      input_peak => input_peak,
      \meta0_reg[sector][0]\ => input_fifo_n_33,
      \meta0_reg[sector][1]\ => input_fifo_n_35,
      obstacle_led => \^obstacle_led\,
      obstacle_led_reg => input_fifo_n_42,
      obstacle_led_reg_0 => obstacle_led_i_2_n_0,
      pending => pending,
      \reason_reg[1]\ => input_fifo_n_31,
      \reason_reg[1]_0\ => steering_n_6,
      \reason_reg[1]_1\ => steering_n_7,
      reset_n => reset_n,
      reset_n_0 => input_fifo_n_41,
      sample_word(24 downto 0) => sample_word(24 downto 0),
      scan_active_reg(1) => \^status_word\(10),
      scan_active_reg(0) => \^status_word\(8),
      scan_complete => scan_complete,
      stage0_valid => stage0_valid,
      stage1_valid => stage1_valid,
      stage2_valid => stage2_valid,
      status_word(3) => \^status_word\(11),
      status_word(2) => \^status_word\(9),
      status_word(1 downto 0) => \^status_word\(7 downto 6),
      \status_word[30]\ => \^scan_active_reg_0\,
      used(4 downto 0) => input_used(4 downto 0)
    );
\input_peak_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_97,
      D => output_fifo_n_34,
      Q => data5(0),
      R => clear
    );
\input_peak_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_97,
      D => output_fifo_n_33,
      Q => data5(1),
      R => clear
    );
\input_peak_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_97,
      D => output_fifo_n_32,
      Q => data5(2),
      R => clear
    );
\input_peak_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_97,
      D => output_fifo_n_31,
      Q => data5(3),
      R => clear
    );
\input_peak_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_97,
      D => output_fifo_n_30,
      Q => data5(4),
      R => clear
    );
\last_flags_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => output_fifo_n_6,
      Q => \^status_word\(0),
      R => clear
    );
\last_flags_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => output_fifo_n_7,
      Q => \^status_word\(1),
      R => clear
    );
\meta0_reg[distance_mm][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(0),
      Q => \meta0_reg[distance_mm]\(0),
      R => '0'
    );
\meta0_reg[distance_mm][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(10),
      Q => \meta0_reg[distance_mm]\(10),
      R => '0'
    );
\meta0_reg[distance_mm][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(11),
      Q => \meta0_reg[distance_mm]\(11),
      R => '0'
    );
\meta0_reg[distance_mm][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(12),
      Q => \meta0_reg[distance_mm]\(12),
      R => '0'
    );
\meta0_reg[distance_mm][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(13),
      Q => \meta0_reg[distance_mm]\(13),
      R => '0'
    );
\meta0_reg[distance_mm][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(14),
      Q => \meta0_reg[distance_mm]\(14),
      R => '0'
    );
\meta0_reg[distance_mm][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(15),
      Q => \meta0_reg[distance_mm]\(15),
      R => '0'
    );
\meta0_reg[distance_mm][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(1),
      Q => \meta0_reg[distance_mm]\(1),
      R => '0'
    );
\meta0_reg[distance_mm][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(2),
      Q => \meta0_reg[distance_mm]\(2),
      R => '0'
    );
\meta0_reg[distance_mm][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(3),
      Q => \meta0_reg[distance_mm]\(3),
      R => '0'
    );
\meta0_reg[distance_mm][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(4),
      Q => \meta0_reg[distance_mm]\(4),
      R => '0'
    );
\meta0_reg[distance_mm][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(5),
      Q => \meta0_reg[distance_mm]\(5),
      R => '0'
    );
\meta0_reg[distance_mm][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(6),
      Q => \meta0_reg[distance_mm]\(6),
      R => '0'
    );
\meta0_reg[distance_mm][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(7),
      Q => \meta0_reg[distance_mm]\(7),
      R => '0'
    );
\meta0_reg[distance_mm][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(8),
      Q => \meta0_reg[distance_mm]\(8),
      R => '0'
    );
\meta0_reg[distance_mm][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => sample_word(9),
      Q => \meta0_reg[distance_mm]\(9),
      R => '0'
    );
\meta0_reg[in_range]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => angle0,
      D => angle01,
      Q => \meta0_reg[in_range]__0\,
      R => '0'
    );
\meta0_reg[sector][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => input_fifo_n_33,
      Q => \meta0_reg[sector]\(0),
      R => '0'
    );
\meta0_reg[sector][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => input_fifo_n_35,
      Q => \meta0_reg[sector]\(1),
      R => '0'
    );
\meta1_reg[distance_mm][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(0),
      Q => \meta1_reg[distance_mm]\(0),
      R => '0'
    );
\meta1_reg[distance_mm][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(10),
      Q => \meta1_reg[distance_mm]\(10),
      R => '0'
    );
\meta1_reg[distance_mm][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(11),
      Q => \meta1_reg[distance_mm]\(11),
      R => '0'
    );
\meta1_reg[distance_mm][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(12),
      Q => \meta1_reg[distance_mm]\(12),
      R => '0'
    );
\meta1_reg[distance_mm][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(13),
      Q => \meta1_reg[distance_mm]\(13),
      R => '0'
    );
\meta1_reg[distance_mm][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(14),
      Q => \meta1_reg[distance_mm]\(14),
      R => '0'
    );
\meta1_reg[distance_mm][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(15),
      Q => \meta1_reg[distance_mm]\(15),
      R => '0'
    );
\meta1_reg[distance_mm][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(1),
      Q => \meta1_reg[distance_mm]\(1),
      R => '0'
    );
\meta1_reg[distance_mm][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(2),
      Q => \meta1_reg[distance_mm]\(2),
      R => '0'
    );
\meta1_reg[distance_mm][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(3),
      Q => \meta1_reg[distance_mm]\(3),
      R => '0'
    );
\meta1_reg[distance_mm][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(4),
      Q => \meta1_reg[distance_mm]\(4),
      R => '0'
    );
\meta1_reg[distance_mm][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(5),
      Q => \meta1_reg[distance_mm]\(5),
      R => '0'
    );
\meta1_reg[distance_mm][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(6),
      Q => \meta1_reg[distance_mm]\(6),
      R => '0'
    );
\meta1_reg[distance_mm][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(7),
      Q => \meta1_reg[distance_mm]\(7),
      R => '0'
    );
\meta1_reg[distance_mm][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(8),
      Q => \meta1_reg[distance_mm]\(8),
      R => '0'
    );
\meta1_reg[distance_mm][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[distance_mm]\(9),
      Q => \meta1_reg[distance_mm]\(9),
      R => '0'
    );
\meta1_reg[in_range]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[in_range]__0\,
      Q => \meta1_reg[in_range]__0\,
      R => '0'
    );
\meta1_reg[sector][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[sector]\(0),
      Q => \meta1_reg[sector]\(0),
      R => '0'
    );
\meta1_reg[sector][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => coeff1,
      D => \meta0_reg[sector]\(1),
      Q => \meta1_reg[sector]\(1),
      R => '0'
    );
\meta2_reg[distance_mm][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(0),
      Q => \meta2_reg[distance_mm]\(0),
      R => '0'
    );
\meta2_reg[distance_mm][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(10),
      Q => \meta2_reg[distance_mm]\(10),
      R => '0'
    );
\meta2_reg[distance_mm][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(11),
      Q => \meta2_reg[distance_mm]\(11),
      R => '0'
    );
\meta2_reg[distance_mm][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(12),
      Q => \meta2_reg[distance_mm]\(12),
      R => '0'
    );
\meta2_reg[distance_mm][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(13),
      Q => \meta2_reg[distance_mm]\(13),
      R => '0'
    );
\meta2_reg[distance_mm][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(14),
      Q => \meta2_reg[distance_mm]\(14),
      R => '0'
    );
\meta2_reg[distance_mm][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(15),
      Q => \meta2_reg[distance_mm]\(15),
      R => '0'
    );
\meta2_reg[distance_mm][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(1),
      Q => \meta2_reg[distance_mm]\(1),
      R => '0'
    );
\meta2_reg[distance_mm][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(2),
      Q => \meta2_reg[distance_mm]\(2),
      R => '0'
    );
\meta2_reg[distance_mm][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(3),
      Q => \meta2_reg[distance_mm]\(3),
      R => '0'
    );
\meta2_reg[distance_mm][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(4),
      Q => \meta2_reg[distance_mm]\(4),
      R => '0'
    );
\meta2_reg[distance_mm][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(5),
      Q => \meta2_reg[distance_mm]\(5),
      R => '0'
    );
\meta2_reg[distance_mm][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(6),
      Q => \meta2_reg[distance_mm]\(6),
      R => '0'
    );
\meta2_reg[distance_mm][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(7),
      Q => \meta2_reg[distance_mm]\(7),
      R => '0'
    );
\meta2_reg[distance_mm][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(8),
      Q => \meta2_reg[distance_mm]\(8),
      R => '0'
    );
\meta2_reg[distance_mm][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[distance_mm]\(9),
      Q => \meta2_reg[distance_mm]\(9),
      R => '0'
    );
\meta2_reg[in_range]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[in_range]__0\,
      Q => \meta2_reg[in_range]__0\,
      R => '0'
    );
\meta2_reg[sector][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[sector]\(0),
      Q => \meta2_reg[sector_n_0_][0]\,
      R => '0'
    );
\meta2_reg[sector][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \meta2[in_range]\,
      D => \meta1_reg[sector]\(1),
      Q => \meta2_reg[sector_n_0_][1]\,
      R => '0'
    );
\min_distance[2][15]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(8),
      I1 => \meta2_reg[distance_mm]\(8),
      I2 => \meta2_reg[distance_mm]\(9),
      I3 => \min_distance[0]__0\(9),
      O => \min_distance[2][15]_i_10_n_0\
    );
\min_distance[2][15]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(14),
      I1 => \min_distance[0]__0\(15),
      I2 => \meta2_reg[distance_mm]\(15),
      I3 => \meta2_reg[distance_mm]\(14),
      O => \min_distance[2][15]_i_11_n_0\
    );
\min_distance[2][15]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(12),
      I1 => \min_distance[0]__0\(13),
      I2 => \meta2_reg[distance_mm]\(13),
      I3 => \meta2_reg[distance_mm]\(12),
      O => \min_distance[2][15]_i_12_n_0\
    );
\min_distance[2][15]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(10),
      I1 => \min_distance[0]__0\(11),
      I2 => \meta2_reg[distance_mm]\(11),
      I3 => \meta2_reg[distance_mm]\(10),
      O => \min_distance[2][15]_i_13_n_0\
    );
\min_distance[2][15]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(8),
      I1 => \min_distance[0]__0\(9),
      I2 => \meta2_reg[distance_mm]\(9),
      I3 => \meta2_reg[distance_mm]\(8),
      O => \min_distance[2][15]_i_14_n_0\
    );
\min_distance[2][15]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(6),
      I1 => \meta2_reg[distance_mm]\(6),
      I2 => \meta2_reg[distance_mm]\(7),
      I3 => \min_distance[0]__0\(7),
      O => \min_distance[2][15]_i_15_n_0\
    );
\min_distance[2][15]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(4),
      I1 => \meta2_reg[distance_mm]\(4),
      I2 => \meta2_reg[distance_mm]\(5),
      I3 => \min_distance[0]__0\(5),
      O => \min_distance[2][15]_i_16_n_0\
    );
\min_distance[2][15]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(2),
      I1 => \meta2_reg[distance_mm]\(2),
      I2 => \meta2_reg[distance_mm]\(3),
      I3 => \min_distance[0]__0\(3),
      O => \min_distance[2][15]_i_17_n_0\
    );
\min_distance[2][15]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(0),
      I1 => \meta2_reg[distance_mm]\(0),
      I2 => \meta2_reg[distance_mm]\(1),
      I3 => \min_distance[0]__0\(1),
      O => \min_distance[2][15]_i_18_n_0\
    );
\min_distance[2][15]_i_19\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(6),
      I1 => \min_distance[0]__0\(7),
      I2 => \meta2_reg[distance_mm]\(7),
      I3 => \meta2_reg[distance_mm]\(6),
      O => \min_distance[2][15]_i_19_n_0\
    );
\min_distance[2][15]_i_20\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(4),
      I1 => \min_distance[0]__0\(5),
      I2 => \meta2_reg[distance_mm]\(5),
      I3 => \meta2_reg[distance_mm]\(4),
      O => \min_distance[2][15]_i_20_n_0\
    );
\min_distance[2][15]_i_21\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(2),
      I1 => \min_distance[0]__0\(3),
      I2 => \meta2_reg[distance_mm]\(3),
      I3 => \meta2_reg[distance_mm]\(2),
      O => \min_distance[2][15]_i_21_n_0\
    );
\min_distance[2][15]_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8241"
    )
        port map (
      I0 => \min_distance[0]__0\(0),
      I1 => \min_distance[0]__0\(1),
      I2 => \meta2_reg[distance_mm]\(1),
      I3 => \meta2_reg[distance_mm]\(0),
      O => \min_distance[2][15]_i_22_n_0\
    );
\min_distance[2][15]_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(14),
      I1 => \min_distance_reg[3]_0\(14),
      I2 => p_3_in(14),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(30),
      O => \min_distance[0]__0\(14)
    );
\min_distance[2][15]_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(15),
      I1 => \min_distance_reg[3]_0\(15),
      I2 => p_3_in(15),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(31),
      O => \min_distance[0]__0\(15)
    );
\min_distance[2][15]_i_25\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(12),
      I1 => \min_distance_reg[3]_0\(12),
      I2 => p_3_in(12),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(28),
      O => \min_distance[0]__0\(12)
    );
\min_distance[2][15]_i_26\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(13),
      I1 => \min_distance_reg[3]_0\(13),
      I2 => p_3_in(13),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(29),
      O => \min_distance[0]__0\(13)
    );
\min_distance[2][15]_i_27\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(10),
      I1 => \min_distance_reg[3]_0\(10),
      I2 => p_3_in(10),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(26),
      O => \min_distance[0]__0\(10)
    );
\min_distance[2][15]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(11),
      I1 => \min_distance_reg[3]_0\(11),
      I2 => p_3_in(11),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(27),
      O => \min_distance[0]__0\(11)
    );
\min_distance[2][15]_i_29\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(8),
      I1 => \min_distance_reg[3]_0\(8),
      I2 => p_3_in(8),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(24),
      O => \min_distance[0]__0\(8)
    );
\min_distance[2][15]_i_30\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(9),
      I1 => \min_distance_reg[3]_0\(9),
      I2 => p_3_in(9),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(25),
      O => \min_distance[0]__0\(9)
    );
\min_distance[2][15]_i_31\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(6),
      I1 => \min_distance_reg[3]_0\(6),
      I2 => p_3_in(6),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(22),
      O => \min_distance[0]__0\(6)
    );
\min_distance[2][15]_i_32\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(7),
      I1 => \min_distance_reg[3]_0\(7),
      I2 => p_3_in(7),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(23),
      O => \min_distance[0]__0\(7)
    );
\min_distance[2][15]_i_33\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(4),
      I1 => \min_distance_reg[3]_0\(4),
      I2 => p_3_in(4),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(20),
      O => \min_distance[0]__0\(4)
    );
\min_distance[2][15]_i_34\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(5),
      I1 => \min_distance_reg[3]_0\(5),
      I2 => p_3_in(5),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(21),
      O => \min_distance[0]__0\(5)
    );
\min_distance[2][15]_i_35\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(2),
      I1 => \min_distance_reg[3]_0\(2),
      I2 => p_3_in(2),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(18),
      O => \min_distance[0]__0\(2)
    );
\min_distance[2][15]_i_36\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(3),
      I1 => \min_distance_reg[3]_0\(3),
      I2 => p_3_in(3),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(19),
      O => \min_distance[0]__0\(3)
    );
\min_distance[2][15]_i_37\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(0),
      I1 => \min_distance_reg[3]_0\(0),
      I2 => p_3_in(0),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(16),
      O => \min_distance[0]__0\(0)
    );
\min_distance[2][15]_i_38\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => p_2_in(1),
      I1 => \min_distance_reg[3]_0\(1),
      I2 => p_3_in(1),
      I3 => \meta2_reg[sector_n_0_][1]\,
      I4 => \meta2_reg[sector_n_0_][0]\,
      I5 => p_3_in(17),
      O => \min_distance[0]__0\(1)
    );
\min_distance[2][15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(14),
      I1 => \meta2_reg[distance_mm]\(14),
      I2 => \meta2_reg[distance_mm]\(15),
      I3 => \min_distance[0]__0\(15),
      O => \min_distance[2][15]_i_7_n_0\
    );
\min_distance[2][15]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(12),
      I1 => \meta2_reg[distance_mm]\(12),
      I2 => \meta2_reg[distance_mm]\(13),
      I3 => \min_distance[0]__0\(13),
      O => \min_distance[2][15]_i_8_n_0\
    );
\min_distance[2][15]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \min_distance[0]__0\(10),
      I1 => \meta2_reg[distance_mm]\(10),
      I2 => \meta2_reg[distance_mm]\(11),
      I3 => \min_distance[0]__0\(11),
      O => \min_distance[2][15]_i_9_n_0\
    );
\min_distance_reg[0][0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(0),
      Q => p_3_in(0),
      S => clear
    );
\min_distance_reg[0][10]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(10),
      Q => p_3_in(10),
      S => clear
    );
\min_distance_reg[0][11]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(11),
      Q => p_3_in(11),
      S => clear
    );
\min_distance_reg[0][12]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(12),
      Q => p_3_in(12),
      S => clear
    );
\min_distance_reg[0][13]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(13),
      Q => p_3_in(13),
      S => clear
    );
\min_distance_reg[0][14]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(14),
      Q => p_3_in(14),
      S => clear
    );
\min_distance_reg[0][15]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(15),
      Q => p_3_in(15),
      S => clear
    );
\min_distance_reg[0][1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(1),
      Q => p_3_in(1),
      S => clear
    );
\min_distance_reg[0][2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(2),
      Q => p_3_in(2),
      S => clear
    );
\min_distance_reg[0][3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(3),
      Q => p_3_in(3),
      S => clear
    );
\min_distance_reg[0][4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(4),
      Q => p_3_in(4),
      S => clear
    );
\min_distance_reg[0][5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(5),
      Q => p_3_in(5),
      S => clear
    );
\min_distance_reg[0][6]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(6),
      Q => p_3_in(6),
      S => clear
    );
\min_distance_reg[0][7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(7),
      Q => p_3_in(7),
      S => clear
    );
\min_distance_reg[0][8]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(8),
      Q => p_3_in(8),
      S => clear
    );
\min_distance_reg[0][9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_95,
      D => \min_distance[3]_1\(9),
      Q => p_3_in(9),
      S => clear
    );
\min_distance_reg[1][0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(0),
      Q => p_3_in(16),
      S => clear
    );
\min_distance_reg[1][10]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(10),
      Q => p_3_in(26),
      S => clear
    );
\min_distance_reg[1][11]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(11),
      Q => p_3_in(27),
      S => clear
    );
\min_distance_reg[1][12]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(12),
      Q => p_3_in(28),
      S => clear
    );
\min_distance_reg[1][13]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(13),
      Q => p_3_in(29),
      S => clear
    );
\min_distance_reg[1][14]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(14),
      Q => p_3_in(30),
      S => clear
    );
\min_distance_reg[1][15]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(15),
      Q => p_3_in(31),
      S => clear
    );
\min_distance_reg[1][1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(1),
      Q => p_3_in(17),
      S => clear
    );
\min_distance_reg[1][2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(2),
      Q => p_3_in(18),
      S => clear
    );
\min_distance_reg[1][3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(3),
      Q => p_3_in(19),
      S => clear
    );
\min_distance_reg[1][4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(4),
      Q => p_3_in(20),
      S => clear
    );
\min_distance_reg[1][5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(5),
      Q => p_3_in(21),
      S => clear
    );
\min_distance_reg[1][6]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(6),
      Q => p_3_in(22),
      S => clear
    );
\min_distance_reg[1][7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(7),
      Q => p_3_in(23),
      S => clear
    );
\min_distance_reg[1][8]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(8),
      Q => p_3_in(24),
      S => clear
    );
\min_distance_reg[1][9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_75,
      D => \min_distance[3]_1\(9),
      Q => p_3_in(25),
      S => clear
    );
\min_distance_reg[2][0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(0),
      Q => p_2_in(0),
      S => clear
    );
\min_distance_reg[2][10]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(10),
      Q => p_2_in(10),
      S => clear
    );
\min_distance_reg[2][11]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(11),
      Q => p_2_in(11),
      S => clear
    );
\min_distance_reg[2][12]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(12),
      Q => p_2_in(12),
      S => clear
    );
\min_distance_reg[2][13]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(13),
      Q => p_2_in(13),
      S => clear
    );
\min_distance_reg[2][14]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(14),
      Q => p_2_in(14),
      S => clear
    );
\min_distance_reg[2][15]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(15),
      Q => p_2_in(15),
      S => clear
    );
\min_distance_reg[2][15]_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => \min_distance_reg[2][15]_i_6_n_0\,
      CO(3) => \min_distance_reg[2][15]_i_5_n_0\,
      CO(2) => \min_distance_reg[2][15]_i_5_n_1\,
      CO(1) => \min_distance_reg[2][15]_i_5_n_2\,
      CO(0) => \min_distance_reg[2][15]_i_5_n_3\,
      CYINIT => '0',
      DI(3) => \min_distance[2][15]_i_7_n_0\,
      DI(2) => \min_distance[2][15]_i_8_n_0\,
      DI(1) => \min_distance[2][15]_i_9_n_0\,
      DI(0) => \min_distance[2][15]_i_10_n_0\,
      O(3 downto 0) => \NLW_min_distance_reg[2][15]_i_5_O_UNCONNECTED\(3 downto 0),
      S(3) => \min_distance[2][15]_i_11_n_0\,
      S(2) => \min_distance[2][15]_i_12_n_0\,
      S(1) => \min_distance[2][15]_i_13_n_0\,
      S(0) => \min_distance[2][15]_i_14_n_0\
    );
\min_distance_reg[2][15]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \min_distance_reg[2][15]_i_6_n_0\,
      CO(2) => \min_distance_reg[2][15]_i_6_n_1\,
      CO(1) => \min_distance_reg[2][15]_i_6_n_2\,
      CO(0) => \min_distance_reg[2][15]_i_6_n_3\,
      CYINIT => '0',
      DI(3) => \min_distance[2][15]_i_15_n_0\,
      DI(2) => \min_distance[2][15]_i_16_n_0\,
      DI(1) => \min_distance[2][15]_i_17_n_0\,
      DI(0) => \min_distance[2][15]_i_18_n_0\,
      O(3 downto 0) => \NLW_min_distance_reg[2][15]_i_6_O_UNCONNECTED\(3 downto 0),
      S(3) => \min_distance[2][15]_i_19_n_0\,
      S(2) => \min_distance[2][15]_i_20_n_0\,
      S(1) => \min_distance[2][15]_i_21_n_0\,
      S(0) => \min_distance[2][15]_i_22_n_0\
    );
\min_distance_reg[2][1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(1),
      Q => p_2_in(1),
      S => clear
    );
\min_distance_reg[2][2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(2),
      Q => p_2_in(2),
      S => clear
    );
\min_distance_reg[2][3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(3),
      Q => p_2_in(3),
      S => clear
    );
\min_distance_reg[2][4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(4),
      Q => p_2_in(4),
      S => clear
    );
\min_distance_reg[2][5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(5),
      Q => p_2_in(5),
      S => clear
    );
\min_distance_reg[2][6]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(6),
      Q => p_2_in(6),
      S => clear
    );
\min_distance_reg[2][7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(7),
      Q => p_2_in(7),
      S => clear
    );
\min_distance_reg[2][8]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(8),
      Q => p_2_in(8),
      S => clear
    );
\min_distance_reg[2][9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_96,
      D => \min_distance[3]_1\(9),
      Q => p_2_in(9),
      S => clear
    );
\min_distance_reg[3][0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(0),
      Q => \min_distance_reg[3]_0\(0),
      S => clear
    );
\min_distance_reg[3][10]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(10),
      Q => \min_distance_reg[3]_0\(10),
      S => clear
    );
\min_distance_reg[3][11]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(11),
      Q => \min_distance_reg[3]_0\(11),
      S => clear
    );
\min_distance_reg[3][12]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(12),
      Q => \min_distance_reg[3]_0\(12),
      S => clear
    );
\min_distance_reg[3][13]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(13),
      Q => \min_distance_reg[3]_0\(13),
      S => clear
    );
\min_distance_reg[3][14]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(14),
      Q => \min_distance_reg[3]_0\(14),
      S => clear
    );
\min_distance_reg[3][15]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(15),
      Q => \min_distance_reg[3]_0\(15),
      S => clear
    );
\min_distance_reg[3][1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(1),
      Q => \min_distance_reg[3]_0\(1),
      S => clear
    );
\min_distance_reg[3][2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(2),
      Q => \min_distance_reg[3]_0\(2),
      S => clear
    );
\min_distance_reg[3][3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(3),
      Q => \min_distance_reg[3]_0\(3),
      S => clear
    );
\min_distance_reg[3][4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(4),
      Q => \min_distance_reg[3]_0\(4),
      S => clear
    );
\min_distance_reg[3][5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(5),
      Q => \min_distance_reg[3]_0\(5),
      S => clear
    );
\min_distance_reg[3][6]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(6),
      Q => \min_distance_reg[3]_0\(6),
      S => clear
    );
\min_distance_reg[3][7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(7),
      Q => \min_distance_reg[3]_0\(7),
      S => clear
    );
\min_distance_reg[3][8]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(8),
      Q => \min_distance_reg[3]_0\(8),
      S => clear
    );
\min_distance_reg[3][9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => output_fifo_n_93,
      D => \min_distance[3]_1\(9),
      Q => \min_distance_reg[3]_0\(9),
      S => clear
    );
obstacle_led_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(15),
      I1 => \threshold_mm_reg_n_0_[15]\,
      I2 => p_3_in(14),
      I3 => \threshold_mm_reg_n_0_[14]\,
      O => obstacle_led_i_10_n_0
    );
obstacle_led_i_11: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(13),
      I1 => \threshold_mm_reg_n_0_[13]\,
      I2 => p_3_in(12),
      I3 => \threshold_mm_reg_n_0_[12]\,
      O => obstacle_led_i_11_n_0
    );
obstacle_led_i_12: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(11),
      I1 => \threshold_mm_reg_n_0_[11]\,
      I2 => p_3_in(10),
      I3 => \threshold_mm_reg_n_0_[10]\,
      O => obstacle_led_i_12_n_0
    );
obstacle_led_i_13: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(9),
      I1 => \threshold_mm_reg_n_0_[9]\,
      I2 => p_3_in(8),
      I3 => \threshold_mm_reg_n_0_[8]\,
      O => obstacle_led_i_13_n_0
    );
obstacle_led_i_14: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[6]\,
      I1 => p_3_in(6),
      I2 => p_3_in(7),
      I3 => \threshold_mm_reg_n_0_[7]\,
      O => obstacle_led_i_14_n_0
    );
obstacle_led_i_15: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[4]\,
      I1 => p_3_in(4),
      I2 => p_3_in(5),
      I3 => \threshold_mm_reg_n_0_[5]\,
      O => obstacle_led_i_15_n_0
    );
obstacle_led_i_16: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[2]\,
      I1 => p_3_in(2),
      I2 => p_3_in(3),
      I3 => \threshold_mm_reg_n_0_[3]\,
      O => obstacle_led_i_16_n_0
    );
obstacle_led_i_17: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[0]\,
      I1 => p_3_in(0),
      I2 => p_3_in(1),
      I3 => \threshold_mm_reg_n_0_[1]\,
      O => obstacle_led_i_17_n_0
    );
obstacle_led_i_18: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(7),
      I1 => \threshold_mm_reg_n_0_[7]\,
      I2 => p_3_in(6),
      I3 => \threshold_mm_reg_n_0_[6]\,
      O => obstacle_led_i_18_n_0
    );
obstacle_led_i_19: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(5),
      I1 => \threshold_mm_reg_n_0_[5]\,
      I2 => p_3_in(4),
      I3 => \threshold_mm_reg_n_0_[4]\,
      O => obstacle_led_i_19_n_0
    );
obstacle_led_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => pending,
      I1 => command_word(25),
      I2 => command_word(26),
      O => obstacle_led_i_2_n_0
    );
obstacle_led_i_20: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(3),
      I1 => \threshold_mm_reg_n_0_[3]\,
      I2 => p_3_in(2),
      I3 => \threshold_mm_reg_n_0_[2]\,
      O => obstacle_led_i_20_n_0
    );
obstacle_led_i_21: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => p_3_in(1),
      I1 => \threshold_mm_reg_n_0_[1]\,
      I2 => p_3_in(0),
      I3 => \threshold_mm_reg_n_0_[0]\,
      O => obstacle_led_i_21_n_0
    );
obstacle_led_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[14]\,
      I1 => p_3_in(14),
      I2 => p_3_in(15),
      I3 => \threshold_mm_reg_n_0_[15]\,
      O => obstacle_led_i_6_n_0
    );
obstacle_led_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[12]\,
      I1 => p_3_in(12),
      I2 => p_3_in(13),
      I3 => \threshold_mm_reg_n_0_[13]\,
      O => obstacle_led_i_7_n_0
    );
obstacle_led_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[10]\,
      I1 => p_3_in(10),
      I2 => p_3_in(11),
      I3 => \threshold_mm_reg_n_0_[11]\,
      O => obstacle_led_i_8_n_0
    );
obstacle_led_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \threshold_mm_reg_n_0_[8]\,
      I1 => p_3_in(8),
      I2 => p_3_in(9),
      I3 => \threshold_mm_reg_n_0_[9]\,
      O => obstacle_led_i_9_n_0
    );
obstacle_led_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => input_fifo_n_42,
      Q => \^obstacle_led\,
      R => '0'
    );
obstacle_led_reg_i_4: unisim.vcomponents.CARRY4
     port map (
      CI => obstacle_led_reg_i_5_n_0,
      CO(3) => obstacle_led_reg_i_4_n_0,
      CO(2) => obstacle_led_reg_i_4_n_1,
      CO(1) => obstacle_led_reg_i_4_n_2,
      CO(0) => obstacle_led_reg_i_4_n_3,
      CYINIT => '0',
      DI(3) => obstacle_led_i_6_n_0,
      DI(2) => obstacle_led_i_7_n_0,
      DI(1) => obstacle_led_i_8_n_0,
      DI(0) => obstacle_led_i_9_n_0,
      O(3 downto 0) => NLW_obstacle_led_reg_i_4_O_UNCONNECTED(3 downto 0),
      S(3) => obstacle_led_i_10_n_0,
      S(2) => obstacle_led_i_11_n_0,
      S(1) => obstacle_led_i_12_n_0,
      S(0) => obstacle_led_i_13_n_0
    );
obstacle_led_reg_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => obstacle_led_reg_i_5_n_0,
      CO(2) => obstacle_led_reg_i_5_n_1,
      CO(1) => obstacle_led_reg_i_5_n_2,
      CO(0) => obstacle_led_reg_i_5_n_3,
      CYINIT => '1',
      DI(3) => obstacle_led_i_14_n_0,
      DI(2) => obstacle_led_i_15_n_0,
      DI(1) => obstacle_led_i_16_n_0,
      DI(0) => obstacle_led_i_17_n_0,
      O(3 downto 0) => NLW_obstacle_led_reg_i_5_O_UNCONNECTED(3 downto 0),
      S(3) => obstacle_led_i_18_n_0,
      S(2) => obstacle_led_i_19_n_0,
      S(1) => obstacle_led_i_20_n_0,
      S(0) => obstacle_led_i_21_n_0
    );
output_fifo: entity work.\lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0\
     port map (
      CO(0) => \min_distance_reg[2][15]_i_5_n_0\,
      D(15 downto 0) => \p_2_in__0\(15 downto 0),
      E(0) => output_fifo_n_4,
      O(2) => \blocked_cycles_reg[28]_i_6_n_5\,
      O(1) => \blocked_cycles_reg[28]_i_6_n_6\,
      O(0) => \blocked_cycles_reg[28]_i_6_n_7\,
      P(15 downto 0) => RESIZE0_in(15 downto 0),
      Q(0) => \valid_count__0\(0),
      angle0 => angle0,
      angle01 => angle01,
      blocked_cycles_reg(31 downto 0) => blocked_cycles_reg(31 downto 0),
      \blocked_cycles_reg[0]\(3) => output_fifo_n_146,
      \blocked_cycles_reg[0]\(2) => output_fifo_n_147,
      \blocked_cycles_reg[0]\(1) => output_fifo_n_148,
      \blocked_cycles_reg[0]\(0) => output_fifo_n_149,
      \blocked_cycles_reg[11]\(3) => output_fifo_n_154,
      \blocked_cycles_reg[11]\(2) => output_fifo_n_155,
      \blocked_cycles_reg[11]\(1) => output_fifo_n_156,
      \blocked_cycles_reg[11]\(0) => output_fifo_n_157,
      \blocked_cycles_reg[11]_0\(3) => \blocked_cycles_reg[4]_i_6_n_4\,
      \blocked_cycles_reg[11]_0\(2) => \blocked_cycles_reg[4]_i_6_n_5\,
      \blocked_cycles_reg[11]_0\(1) => \blocked_cycles_reg[4]_i_6_n_6\,
      \blocked_cycles_reg[11]_0\(0) => \blocked_cycles_reg[4]_i_6_n_7\,
      \blocked_cycles_reg[15]\(3) => output_fifo_n_158,
      \blocked_cycles_reg[15]\(2) => output_fifo_n_159,
      \blocked_cycles_reg[15]\(1) => output_fifo_n_160,
      \blocked_cycles_reg[15]\(0) => output_fifo_n_161,
      \blocked_cycles_reg[15]_0\(3) => \blocked_cycles_reg[8]_i_6_n_4\,
      \blocked_cycles_reg[15]_0\(2) => \blocked_cycles_reg[8]_i_6_n_5\,
      \blocked_cycles_reg[15]_0\(1) => \blocked_cycles_reg[8]_i_6_n_6\,
      \blocked_cycles_reg[15]_0\(0) => \blocked_cycles_reg[8]_i_6_n_7\,
      \blocked_cycles_reg[19]\(3) => output_fifo_n_162,
      \blocked_cycles_reg[19]\(2) => output_fifo_n_163,
      \blocked_cycles_reg[19]\(1) => output_fifo_n_164,
      \blocked_cycles_reg[19]\(0) => output_fifo_n_165,
      \blocked_cycles_reg[19]_0\(3) => \blocked_cycles_reg[12]_i_6_n_4\,
      \blocked_cycles_reg[19]_0\(2) => \blocked_cycles_reg[12]_i_6_n_5\,
      \blocked_cycles_reg[19]_0\(1) => \blocked_cycles_reg[12]_i_6_n_6\,
      \blocked_cycles_reg[19]_0\(0) => \blocked_cycles_reg[12]_i_6_n_7\,
      \blocked_cycles_reg[23]\(3) => output_fifo_n_166,
      \blocked_cycles_reg[23]\(2) => output_fifo_n_167,
      \blocked_cycles_reg[23]\(1) => output_fifo_n_168,
      \blocked_cycles_reg[23]\(0) => output_fifo_n_169,
      \blocked_cycles_reg[23]_0\(3) => \blocked_cycles_reg[16]_i_6_n_4\,
      \blocked_cycles_reg[23]_0\(2) => \blocked_cycles_reg[16]_i_6_n_5\,
      \blocked_cycles_reg[23]_0\(1) => \blocked_cycles_reg[16]_i_6_n_6\,
      \blocked_cycles_reg[23]_0\(0) => \blocked_cycles_reg[16]_i_6_n_7\,
      \blocked_cycles_reg[27]\(3) => output_fifo_n_170,
      \blocked_cycles_reg[27]\(2) => output_fifo_n_171,
      \blocked_cycles_reg[27]\(1) => output_fifo_n_172,
      \blocked_cycles_reg[27]\(0) => output_fifo_n_173,
      \blocked_cycles_reg[27]_0\(3) => \blocked_cycles_reg[20]_i_6_n_4\,
      \blocked_cycles_reg[27]_0\(2) => \blocked_cycles_reg[20]_i_6_n_5\,
      \blocked_cycles_reg[27]_0\(1) => \blocked_cycles_reg[20]_i_6_n_6\,
      \blocked_cycles_reg[27]_0\(0) => \blocked_cycles_reg[20]_i_6_n_7\,
      \blocked_cycles_reg[31]\(3) => output_fifo_n_174,
      \blocked_cycles_reg[31]\(2) => output_fifo_n_175,
      \blocked_cycles_reg[31]\(1) => output_fifo_n_176,
      \blocked_cycles_reg[31]\(0) => output_fifo_n_177,
      \blocked_cycles_reg[31]_0\(3) => \blocked_cycles_reg[24]_i_6_n_4\,
      \blocked_cycles_reg[31]_0\(2) => \blocked_cycles_reg[24]_i_6_n_5\,
      \blocked_cycles_reg[31]_0\(1) => \blocked_cycles_reg[24]_i_6_n_6\,
      \blocked_cycles_reg[31]_0\(0) => \blocked_cycles_reg[24]_i_6_n_7\,
      \blocked_cycles_reg[7]\(3) => output_fifo_n_150,
      \blocked_cycles_reg[7]\(2) => output_fifo_n_151,
      \blocked_cycles_reg[7]\(1) => output_fifo_n_152,
      \blocked_cycles_reg[7]\(0) => output_fifo_n_153,
      \blocked_cycles_reg[7]_0\(3) => \blocked_cycles_reg[0]_i_8_n_4\,
      \blocked_cycles_reg[7]_0\(2) => \blocked_cycles_reg[0]_i_8_n_5\,
      \blocked_cycles_reg[7]_0\(1) => \blocked_cycles_reg[0]_i_8_n_6\,
      \blocked_cycles_reg[7]_0\(0) => \blocked_cycles_reg[0]_i_8_n_7\,
      clk => clk,
      coeff1 => coeff1,
      command_error114_out => command_error114_out,
      command_word(7 downto 5) => command_word(27 downto 25),
      command_word(4 downto 2) => command_word(15 downto 13),
      command_word(1) => command_word(2),
      command_word(0) => command_word(0),
      \command_word[0]\(31 downto 0) => p_1_in(31 downto 0),
      \command_word[29]\ => output_fifo_n_6,
      \command_word[29]_0\ => output_fifo_n_7,
      \command_word[30]\ => output_fifo_n_3,
      \command_word[30]_0\(0) => threshold_mm,
      \command_word[30]_1\(0) => output_fifo_n_38,
      \command_word[30]_2\ => output_fifo_n_92,
      \command_word[30]_3\(0) => output_fifo_n_94,
      \command_word[30]_4\(0) => output_fifo_n_97,
      \count_reg[3]_0\(0) => \^status_word\(9),
      \count_reg[4]_0\ => output_fifo_n_5,
      \count_reg[4]_1\(4) => output_fifo_n_25,
      \count_reg[4]_1\(3) => output_fifo_n_26,
      \count_reg[4]_1\(2) => output_fifo_n_27,
      \count_reg[4]_1\(1) => output_fifo_n_28,
      \count_reg[4]_1\(0) => output_fifo_n_29,
      \count_reg[4]_2\(4) => output_fifo_n_30,
      \count_reg[4]_2\(3) => output_fifo_n_31,
      \count_reg[4]_2\(2) => output_fifo_n_32,
      \count_reg[4]_2\(1) => output_fifo_n_33,
      \count_reg[4]_2\(0) => output_fifo_n_34,
      in_available => in_available,
      in_read => in_read,
      input_peak => input_peak,
      \input_peak_reg[4]\(4 downto 0) => input_used(4 downto 0),
      memory_reg_0_15_12_17_0(15 downto 0) => RESIZE(15 downto 0),
      memory_reg_0_15_30_33_i_5_0(15) => \threshold_mm_reg_n_0_[15]\,
      memory_reg_0_15_30_33_i_5_0(14) => \threshold_mm_reg_n_0_[14]\,
      memory_reg_0_15_30_33_i_5_0(13) => \threshold_mm_reg_n_0_[13]\,
      memory_reg_0_15_30_33_i_5_0(12) => \threshold_mm_reg_n_0_[12]\,
      memory_reg_0_15_30_33_i_5_0(11) => \threshold_mm_reg_n_0_[11]\,
      memory_reg_0_15_30_33_i_5_0(10) => \threshold_mm_reg_n_0_[10]\,
      memory_reg_0_15_30_33_i_5_0(9) => \threshold_mm_reg_n_0_[9]\,
      memory_reg_0_15_30_33_i_5_0(8) => \threshold_mm_reg_n_0_[8]\,
      memory_reg_0_15_30_33_i_5_0(7) => \threshold_mm_reg_n_0_[7]\,
      memory_reg_0_15_30_33_i_5_0(6) => \threshold_mm_reg_n_0_[6]\,
      memory_reg_0_15_30_33_i_5_0(5) => \threshold_mm_reg_n_0_[5]\,
      memory_reg_0_15_30_33_i_5_0(4) => \threshold_mm_reg_n_0_[4]\,
      memory_reg_0_15_30_33_i_5_0(3) => \threshold_mm_reg_n_0_[3]\,
      memory_reg_0_15_30_33_i_5_0(2) => \threshold_mm_reg_n_0_[2]\,
      memory_reg_0_15_30_33_i_5_0(1) => \threshold_mm_reg_n_0_[1]\,
      memory_reg_0_15_30_33_i_5_0(0) => \threshold_mm_reg_n_0_[0]\,
      \meta2[in_range]\ => \meta2[in_range]\,
      \meta2_reg[distance_mm][15]\(15 downto 0) => \min_distance[3]_1\(15 downto 0),
      \meta2_reg[in_range]__0\ => \meta2_reg[in_range]__0\,
      \meta2_reg[sector][0]\(0) => output_fifo_n_96,
      \meta2_reg[sector][1]\(0) => output_fifo_n_75,
      \meta2_reg[sector][1]_0\(0) => output_fifo_n_93,
      \meta2_reg[sector][1]_1\(0) => output_fifo_n_95,
      \min_distance_reg[1][0]\(1) => \meta2_reg[sector_n_0_][1]\,
      \min_distance_reg[1][0]\(0) => \meta2_reg[sector_n_0_][0]\,
      \min_distance_reg[3][15]\(15 downto 0) => \meta2_reg[distance_mm]\(15 downto 0),
      \output_peak_reg[0]\(4 downto 0) => data5(20 downto 16),
      pending => pending,
      plusOp(14 downto 0) => plusOp(15 downto 1),
      rejected_count_reg(15 downto 0) => rejected_count_reg(15 downto 0),
      \rejected_count_reg[0]\(3) => output_fifo_n_98,
      \rejected_count_reg[0]\(2) => output_fifo_n_99,
      \rejected_count_reg[0]\(1) => output_fifo_n_100,
      \rejected_count_reg[0]\(0) => output_fifo_n_101,
      \rejected_count_reg[0]_0\ => \^scan_active_reg_0\,
      \rejected_count_reg[11]\(3) => output_fifo_n_106,
      \rejected_count_reg[11]\(2) => output_fifo_n_107,
      \rejected_count_reg[11]\(1) => output_fifo_n_108,
      \rejected_count_reg[11]\(0) => output_fifo_n_109,
      \rejected_count_reg[11]_0\(3) => \rejected_count_reg[4]_i_6_n_4\,
      \rejected_count_reg[11]_0\(2) => \rejected_count_reg[4]_i_6_n_5\,
      \rejected_count_reg[11]_0\(1) => \rejected_count_reg[4]_i_6_n_6\,
      \rejected_count_reg[11]_0\(0) => \rejected_count_reg[4]_i_6_n_7\,
      \rejected_count_reg[15]\(3) => output_fifo_n_110,
      \rejected_count_reg[15]\(2) => output_fifo_n_111,
      \rejected_count_reg[15]\(1) => output_fifo_n_112,
      \rejected_count_reg[15]\(0) => output_fifo_n_113,
      \rejected_count_reg[15]_0\(2) => \rejected_count_reg[12]_i_6_n_5\,
      \rejected_count_reg[15]_0\(1) => \rejected_count_reg[12]_i_6_n_6\,
      \rejected_count_reg[15]_0\(0) => \rejected_count_reg[12]_i_6_n_7\,
      \rejected_count_reg[15]_1\(3) => \rejected_count_reg[8]_i_6_n_4\,
      \rejected_count_reg[15]_1\(2) => \rejected_count_reg[8]_i_6_n_5\,
      \rejected_count_reg[15]_1\(1) => \rejected_count_reg[8]_i_6_n_6\,
      \rejected_count_reg[15]_1\(0) => \rejected_count_reg[8]_i_6_n_7\,
      \rejected_count_reg[7]\(3) => output_fifo_n_102,
      \rejected_count_reg[7]\(2) => output_fifo_n_103,
      \rejected_count_reg[7]\(1) => output_fifo_n_104,
      \rejected_count_reg[7]\(0) => output_fifo_n_105,
      \rejected_count_reg[7]_0\(3) => \rejected_count_reg[0]_i_8_n_4\,
      \rejected_count_reg[7]_0\(2) => \rejected_count_reg[0]_i_8_n_5\,
      \rejected_count_reg[7]_0\(1) => \rejected_count_reg[0]_i_8_n_6\,
      \rejected_count_reg[7]_0\(0) => \rejected_count_reg[0]_i_8_n_7\,
      reset_n => reset_n,
      scan_active_reg => output_fifo_n_37,
      scan_active_reg_0 => output_fifo_n_74,
      scan_active_reg_1 => output_fifo_n_180,
      stage0_valid => stage0_valid,
      stage0_valid_reg => output_fifo_n_178,
      stage1_valid => stage1_valid,
      stage1_valid_reg => output_fifo_n_179,
      stage2_valid => stage2_valid,
      stage2_valid_reg => output_fifo_n_0,
      status_word(1 downto 0) => \^status_word\(1 downto 0),
      \threshold_mm_reg[0]\ => \threshold_mm[15]_i_4_n_0\,
      \threshold_mm_reg[0]_0\ => \threshold_mm[15]_i_5_n_0\,
      used(0) => output_used(4),
      work_cycles_reg(31 downto 0) => work_cycles_reg(31 downto 0),
      \work_cycles_reg[0]\(3) => output_fifo_n_114,
      \work_cycles_reg[0]\(2) => output_fifo_n_115,
      \work_cycles_reg[0]\(1) => output_fifo_n_116,
      \work_cycles_reg[0]\(0) => output_fifo_n_117,
      \work_cycles_reg[11]\(3) => output_fifo_n_122,
      \work_cycles_reg[11]\(2) => output_fifo_n_123,
      \work_cycles_reg[11]\(1) => output_fifo_n_124,
      \work_cycles_reg[11]\(0) => output_fifo_n_125,
      \work_cycles_reg[11]_0\(3) => \work_cycles_reg[4]_i_6_n_4\,
      \work_cycles_reg[11]_0\(2) => \work_cycles_reg[4]_i_6_n_5\,
      \work_cycles_reg[11]_0\(1) => \work_cycles_reg[4]_i_6_n_6\,
      \work_cycles_reg[11]_0\(0) => \work_cycles_reg[4]_i_6_n_7\,
      \work_cycles_reg[15]\(3) => output_fifo_n_126,
      \work_cycles_reg[15]\(2) => output_fifo_n_127,
      \work_cycles_reg[15]\(1) => output_fifo_n_128,
      \work_cycles_reg[15]\(0) => output_fifo_n_129,
      \work_cycles_reg[15]_0\(3) => \work_cycles_reg[8]_i_6_n_4\,
      \work_cycles_reg[15]_0\(2) => \work_cycles_reg[8]_i_6_n_5\,
      \work_cycles_reg[15]_0\(1) => \work_cycles_reg[8]_i_6_n_6\,
      \work_cycles_reg[15]_0\(0) => \work_cycles_reg[8]_i_6_n_7\,
      \work_cycles_reg[19]\(3) => output_fifo_n_130,
      \work_cycles_reg[19]\(2) => output_fifo_n_131,
      \work_cycles_reg[19]\(1) => output_fifo_n_132,
      \work_cycles_reg[19]\(0) => output_fifo_n_133,
      \work_cycles_reg[19]_0\(3) => \work_cycles_reg[12]_i_6_n_4\,
      \work_cycles_reg[19]_0\(2) => \work_cycles_reg[12]_i_6_n_5\,
      \work_cycles_reg[19]_0\(1) => \work_cycles_reg[12]_i_6_n_6\,
      \work_cycles_reg[19]_0\(0) => \work_cycles_reg[12]_i_6_n_7\,
      \work_cycles_reg[23]\(3) => output_fifo_n_134,
      \work_cycles_reg[23]\(2) => output_fifo_n_135,
      \work_cycles_reg[23]\(1) => output_fifo_n_136,
      \work_cycles_reg[23]\(0) => output_fifo_n_137,
      \work_cycles_reg[23]_0\(3) => \work_cycles_reg[16]_i_6_n_4\,
      \work_cycles_reg[23]_0\(2) => \work_cycles_reg[16]_i_6_n_5\,
      \work_cycles_reg[23]_0\(1) => \work_cycles_reg[16]_i_6_n_6\,
      \work_cycles_reg[23]_0\(0) => \work_cycles_reg[16]_i_6_n_7\,
      \work_cycles_reg[27]\(3) => output_fifo_n_138,
      \work_cycles_reg[27]\(2) => output_fifo_n_139,
      \work_cycles_reg[27]\(1) => output_fifo_n_140,
      \work_cycles_reg[27]\(0) => output_fifo_n_141,
      \work_cycles_reg[27]_0\(3) => \work_cycles_reg[20]_i_6_n_4\,
      \work_cycles_reg[27]_0\(2) => \work_cycles_reg[20]_i_6_n_5\,
      \work_cycles_reg[27]_0\(1) => \work_cycles_reg[20]_i_6_n_6\,
      \work_cycles_reg[27]_0\(0) => \work_cycles_reg[20]_i_6_n_7\,
      \work_cycles_reg[31]\(3) => output_fifo_n_142,
      \work_cycles_reg[31]\(2) => output_fifo_n_143,
      \work_cycles_reg[31]\(1) => output_fifo_n_144,
      \work_cycles_reg[31]\(0) => output_fifo_n_145,
      \work_cycles_reg[31]_0\(2) => \work_cycles_reg[28]_i_6_n_5\,
      \work_cycles_reg[31]_0\(1) => \work_cycles_reg[28]_i_6_n_6\,
      \work_cycles_reg[31]_0\(0) => \work_cycles_reg[28]_i_6_n_7\,
      \work_cycles_reg[31]_1\(3) => \work_cycles_reg[24]_i_6_n_4\,
      \work_cycles_reg[31]_1\(2) => \work_cycles_reg[24]_i_6_n_5\,
      \work_cycles_reg[31]_1\(1) => \work_cycles_reg[24]_i_6_n_6\,
      \work_cycles_reg[31]_1\(0) => \work_cycles_reg[24]_i_6_n_7\,
      \work_cycles_reg[7]\(3) => output_fifo_n_118,
      \work_cycles_reg[7]\(2) => output_fifo_n_119,
      \work_cycles_reg[7]\(1) => output_fifo_n_120,
      \work_cycles_reg[7]\(0) => output_fifo_n_121,
      \work_cycles_reg[7]_0\(3) => \work_cycles_reg[0]_i_9_n_4\,
      \work_cycles_reg[7]_0\(2) => \work_cycles_reg[0]_i_9_n_5\,
      \work_cycles_reg[7]_0\(1) => \work_cycles_reg[0]_i_9_n_6\,
      \work_cycles_reg[7]_0\(0) => \work_cycles_reg[0]_i_9_n_7\,
      \xy_word_reg[0]\ => \xy_word[31]_i_6_n_0\,
      \xy_word_reg[0]_0\ => \xy_word[0]_i_2_n_0\,
      \xy_word_reg[10]\ => \xy_word[10]_i_2_n_0\,
      \xy_word_reg[11]\ => \xy_word[11]_i_2_n_0\,
      \xy_word_reg[12]\ => \xy_word[12]_i_2_n_0\,
      \xy_word_reg[13]\ => \xy_word[13]_i_2_n_0\,
      \xy_word_reg[14]\ => \xy_word[14]_i_2_n_0\,
      \xy_word_reg[15]\ => \xy_word[15]_i_2_n_0\,
      \xy_word_reg[16]\ => \xy_word[16]_i_2_n_0\,
      \xy_word_reg[17]\ => \xy_word[17]_i_2_n_0\,
      \xy_word_reg[18]\ => \xy_word[18]_i_2_n_0\,
      \xy_word_reg[19]\ => \xy_word[19]_i_2_n_0\,
      \xy_word_reg[1]\ => \xy_word[1]_i_2_n_0\,
      \xy_word_reg[20]\ => \xy_word[20]_i_2_n_0\,
      \xy_word_reg[21]\ => \xy_word[21]_i_2_n_0\,
      \xy_word_reg[22]\ => \xy_word[22]_i_2_n_0\,
      \xy_word_reg[23]\ => \xy_word[23]_i_2_n_0\,
      \xy_word_reg[24]\ => \xy_word[24]_i_2_n_0\,
      \xy_word_reg[25]\ => \xy_word[25]_i_2_n_0\,
      \xy_word_reg[26]\ => \xy_word[26]_i_2_n_0\,
      \xy_word_reg[27]\ => \xy_word[27]_i_2_n_0\,
      \xy_word_reg[28]\ => \xy_word[28]_i_2_n_0\,
      \xy_word_reg[29]\ => \xy_word[29]_i_2_n_0\,
      \xy_word_reg[2]\ => \xy_word[2]_i_2_n_0\,
      \xy_word_reg[30]\ => \xy_word[30]_i_2_n_0\,
      \xy_word_reg[31]\ => \xy_word[31]_i_7_n_0\,
      \xy_word_reg[3]\ => \xy_word[3]_i_2_n_0\,
      \xy_word_reg[4]\ => \xy_word[4]_i_2_n_0\,
      \xy_word_reg[5]\ => \xy_word[5]_i_2_n_0\,
      \xy_word_reg[6]\ => \xy_word[6]_i_2_n_0\,
      \xy_word_reg[7]\ => \xy_word[7]_i_2_n_0\,
      \xy_word_reg[8]\ => \xy_word[8]_i_2_n_0\,
      \xy_word_reg[9]\ => \xy_word[9]_i_2_n_0\
    );
\output_peak_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_94,
      D => output_fifo_n_29,
      Q => data5(16),
      R => clear
    );
\output_peak_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_94,
      D => output_fifo_n_28,
      Q => data5(17),
      R => clear
    );
\output_peak_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_94,
      D => output_fifo_n_27,
      Q => data5(18),
      R => clear
    );
\output_peak_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_94,
      D => output_fifo_n_26,
      Q => data5(19),
      R => clear
    );
\output_peak_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => output_fifo_n_94,
      D => output_fifo_n_25,
      Q => data5(20),
      R => clear
    );
\rejected_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_101,
      Q => rejected_count_reg(0),
      R => clear
    );
\rejected_count_reg[0]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \rejected_count_reg[0]_i_8_n_0\,
      CO(2) => \rejected_count_reg[0]_i_8_n_1\,
      CO(1) => \rejected_count_reg[0]_i_8_n_2\,
      CO(0) => \rejected_count_reg[0]_i_8_n_3\,
      CYINIT => rejected_count_reg(0),
      DI(3 downto 0) => B"0000",
      O(3) => \rejected_count_reg[0]_i_8_n_4\,
      O(2) => \rejected_count_reg[0]_i_8_n_5\,
      O(1) => \rejected_count_reg[0]_i_8_n_6\,
      O(0) => \rejected_count_reg[0]_i_8_n_7\,
      S(3 downto 0) => rejected_count_reg(4 downto 1)
    );
\rejected_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_107,
      Q => rejected_count_reg(10),
      R => clear
    );
\rejected_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_106,
      Q => rejected_count_reg(11),
      R => clear
    );
\rejected_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_113,
      Q => rejected_count_reg(12),
      R => clear
    );
\rejected_count_reg[12]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[8]_i_6_n_0\,
      CO(3 downto 2) => \NLW_rejected_count_reg[12]_i_6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \rejected_count_reg[12]_i_6_n_2\,
      CO(0) => \rejected_count_reg[12]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_rejected_count_reg[12]_i_6_O_UNCONNECTED\(3),
      O(2) => \rejected_count_reg[12]_i_6_n_5\,
      O(1) => \rejected_count_reg[12]_i_6_n_6\,
      O(0) => \rejected_count_reg[12]_i_6_n_7\,
      S(3) => '0',
      S(2 downto 0) => rejected_count_reg(15 downto 13)
    );
\rejected_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_112,
      Q => rejected_count_reg(13),
      R => clear
    );
\rejected_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_111,
      Q => rejected_count_reg(14),
      R => clear
    );
\rejected_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_110,
      Q => rejected_count_reg(15),
      R => clear
    );
\rejected_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_100,
      Q => rejected_count_reg(1),
      R => clear
    );
\rejected_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_99,
      Q => rejected_count_reg(2),
      R => clear
    );
\rejected_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_98,
      Q => rejected_count_reg(3),
      R => clear
    );
\rejected_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_105,
      Q => rejected_count_reg(4),
      R => clear
    );
\rejected_count_reg[4]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[0]_i_8_n_0\,
      CO(3) => \rejected_count_reg[4]_i_6_n_0\,
      CO(2) => \rejected_count_reg[4]_i_6_n_1\,
      CO(1) => \rejected_count_reg[4]_i_6_n_2\,
      CO(0) => \rejected_count_reg[4]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \rejected_count_reg[4]_i_6_n_4\,
      O(2) => \rejected_count_reg[4]_i_6_n_5\,
      O(1) => \rejected_count_reg[4]_i_6_n_6\,
      O(0) => \rejected_count_reg[4]_i_6_n_7\,
      S(3 downto 0) => rejected_count_reg(8 downto 5)
    );
\rejected_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_104,
      Q => rejected_count_reg(5),
      R => clear
    );
\rejected_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_103,
      Q => rejected_count_reg(6),
      R => clear
    );
\rejected_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_102,
      Q => rejected_count_reg(7),
      R => clear
    );
\rejected_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_109,
      Q => rejected_count_reg(8),
      R => clear
    );
\rejected_count_reg[8]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \rejected_count_reg[4]_i_6_n_0\,
      CO(3) => \rejected_count_reg[8]_i_6_n_0\,
      CO(2) => \rejected_count_reg[8]_i_6_n_1\,
      CO(1) => \rejected_count_reg[8]_i_6_n_2\,
      CO(0) => \rejected_count_reg[8]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \rejected_count_reg[8]_i_6_n_4\,
      O(2) => \rejected_count_reg[8]_i_6_n_5\,
      O(1) => \rejected_count_reg[8]_i_6_n_6\,
      O(0) => \rejected_count_reg[8]_i_6_n_7\,
      S(3 downto 0) => rejected_count_reg(12 downto 9)
    );
\rejected_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_5,
      D => output_fifo_n_108,
      Q => rejected_count_reg(9),
      R => clear
    );
scan_active_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => input_fifo_n_41,
      Q => \^scan_active_reg_0\,
      R => '0'
    );
stage0_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => output_fifo_n_178,
      Q => stage0_valid,
      R => '0'
    );
stage1_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => output_fifo_n_179,
      Q => stage1_valid,
      R => '0'
    );
stage2_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => output_fifo_n_180,
      Q => stage2_valid,
      R => '0'
    );
steering: entity work.lidar_system_lidar_accel_0_0_lidar_guidance
     port map (
      O38(0) => steering_n_5,
      Q(15 downto 0) => p_2_in(15 downto 0),
      clk => clk,
      \decision_reg[2]_0\ => output_fifo_n_3,
      \min_distance_reg[0][2]\ => steering_n_6,
      p_3_in(31 downto 0) => p_3_in(31 downto 0),
      \reason[1]_i_18_0\ => steering_n_7,
      \reason_reg[1]_0\ => input_fifo_n_31,
      \reason_reg[1]_i_3_0\(15) => \threshold_mm_reg_n_0_[15]\,
      \reason_reg[1]_i_3_0\(14) => \threshold_mm_reg_n_0_[14]\,
      \reason_reg[1]_i_3_0\(13) => \threshold_mm_reg_n_0_[13]\,
      \reason_reg[1]_i_3_0\(12) => \threshold_mm_reg_n_0_[12]\,
      \reason_reg[1]_i_3_0\(11) => \threshold_mm_reg_n_0_[11]\,
      \reason_reg[1]_i_3_0\(10) => \threshold_mm_reg_n_0_[10]\,
      \reason_reg[1]_i_3_0\(9) => \threshold_mm_reg_n_0_[9]\,
      \reason_reg[1]_i_3_0\(8) => \threshold_mm_reg_n_0_[8]\,
      \reason_reg[1]_i_3_0\(7) => \threshold_mm_reg_n_0_[7]\,
      \reason_reg[1]_i_3_0\(6) => \threshold_mm_reg_n_0_[6]\,
      \reason_reg[1]_i_3_0\(5) => \threshold_mm_reg_n_0_[5]\,
      \reason_reg[1]_i_3_0\(4) => \threshold_mm_reg_n_0_[4]\,
      \reason_reg[1]_i_3_0\(3) => \threshold_mm_reg_n_0_[3]\,
      \reason_reg[1]_i_3_0\(2) => \threshold_mm_reg_n_0_[2]\,
      \reason_reg[1]_i_3_0\(1) => \threshold_mm_reg_n_0_[1]\,
      \reason_reg[1]_i_3_0\(0) => \threshold_mm_reg_n_0_[0]\,
      scan_complete => scan_complete,
      status_word(4 downto 0) => \^status_word\(6 downto 2)
    );
\threshold_mm[15]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => command_word(7),
      I1 => command_word(6),
      I2 => command_word(5),
      O => \threshold_mm[15]_i_10_n_0\
    );
\threshold_mm[15]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => command_word(2),
      I1 => command_word(4),
      I2 => command_word(3),
      I3 => command_word(1),
      I4 => command_word(0),
      O => \threshold_mm[15]_i_11_n_0\
    );
\threshold_mm[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888888888888888F"
    )
        port map (
      I0 => command_word(12),
      I1 => command_word(13),
      I2 => \threshold_mm[15]_i_6_n_0\,
      I3 => \threshold_mm[15]_i_7_n_0\,
      I4 => \threshold_mm[15]_i_8_n_0\,
      I5 => \threshold_mm[15]_i_9_n_0\,
      O => \threshold_mm[15]_i_4_n_0\
    );
\threshold_mm[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF7FFF7FFF7F7F"
    )
        port map (
      I0 => command_word(9),
      I1 => command_word(10),
      I2 => command_word(11),
      I3 => command_word(8),
      I4 => \threshold_mm[15]_i_10_n_0\,
      I5 => \threshold_mm[15]_i_11_n_0\,
      O => \threshold_mm[15]_i_5_n_0\
    );
\threshold_mm[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => command_word(9),
      I1 => command_word(10),
      O => \threshold_mm[15]_i_6_n_0\
    );
\threshold_mm[15]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88888880"
    )
        port map (
      I0 => command_word(6),
      I1 => command_word(5),
      I2 => command_word(3),
      I3 => command_word(4),
      I4 => command_word(2),
      O => \threshold_mm[15]_i_7_n_0\
    );
\threshold_mm[15]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => command_word(14),
      I1 => command_word(13),
      I2 => command_word(12),
      I3 => command_word(11),
      O => \threshold_mm[15]_i_8_n_0\
    );
\threshold_mm[15]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => command_word(8),
      I1 => command_word(7),
      I2 => command_word(15),
      O => \threshold_mm[15]_i_9_n_0\
    );
\threshold_mm_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(0),
      Q => \threshold_mm_reg_n_0_[0]\,
      R => clear
    );
\threshold_mm_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(10),
      Q => \threshold_mm_reg_n_0_[10]\,
      R => clear
    );
\threshold_mm_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(11),
      Q => \threshold_mm_reg_n_0_[11]\,
      R => clear
    );
\threshold_mm_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(12),
      Q => \threshold_mm_reg_n_0_[12]\,
      R => clear
    );
\threshold_mm_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(13),
      Q => \threshold_mm_reg_n_0_[13]\,
      R => clear
    );
\threshold_mm_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(14),
      Q => \threshold_mm_reg_n_0_[14]\,
      R => clear
    );
\threshold_mm_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(15),
      Q => \threshold_mm_reg_n_0_[15]\,
      R => clear
    );
\threshold_mm_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(1),
      Q => \threshold_mm_reg_n_0_[1]\,
      R => clear
    );
\threshold_mm_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(2),
      Q => \threshold_mm_reg_n_0_[2]\,
      S => clear
    );
\threshold_mm_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(3),
      Q => \threshold_mm_reg_n_0_[3]\,
      S => clear
    );
\threshold_mm_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(4),
      Q => \threshold_mm_reg_n_0_[4]\,
      S => clear
    );
\threshold_mm_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(5),
      Q => \threshold_mm_reg_n_0_[5]\,
      S => clear
    );
\threshold_mm_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(6),
      Q => \threshold_mm_reg_n_0_[6]\,
      R => clear
    );
\threshold_mm_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(7),
      Q => \threshold_mm_reg_n_0_[7]\,
      S => clear
    );
\threshold_mm_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(8),
      Q => \threshold_mm_reg_n_0_[8]\,
      R => clear
    );
\threshold_mm_reg[9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => threshold_mm,
      D => command_word(9),
      Q => \threshold_mm_reg_n_0_[9]\,
      S => clear
    );
\valid_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(0),
      Q => \valid_count__0\(0),
      R => clear
    );
\valid_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(10),
      Q => \valid_count__0\(10),
      R => clear
    );
\valid_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(11),
      Q => \valid_count__0\(11),
      R => clear
    );
\valid_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(12),
      Q => \valid_count__0\(12),
      R => clear
    );
\valid_count_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[8]_i_2_n_0\,
      CO(3) => \valid_count_reg[12]_i_2_n_0\,
      CO(2) => \valid_count_reg[12]_i_2_n_1\,
      CO(1) => \valid_count_reg[12]_i_2_n_2\,
      CO(0) => \valid_count_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(12 downto 9),
      S(3 downto 0) => \valid_count__0\(12 downto 9)
    );
\valid_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(13),
      Q => \valid_count__0\(13),
      R => clear
    );
\valid_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(14),
      Q => \valid_count__0\(14),
      R => clear
    );
\valid_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(15),
      Q => \valid_count__0\(15),
      R => clear
    );
\valid_count_reg[15]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[12]_i_2_n_0\,
      CO(3 downto 2) => \NLW_valid_count_reg[15]_i_3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \valid_count_reg[15]_i_3_n_2\,
      CO(0) => \valid_count_reg[15]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_valid_count_reg[15]_i_3_O_UNCONNECTED\(3),
      O(2 downto 0) => plusOp(15 downto 13),
      S(3) => '0',
      S(2 downto 0) => \valid_count__0\(15 downto 13)
    );
\valid_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(1),
      Q => \valid_count__0\(1),
      R => clear
    );
\valid_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(2),
      Q => \valid_count__0\(2),
      R => clear
    );
\valid_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(3),
      Q => \valid_count__0\(3),
      R => clear
    );
\valid_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(4),
      Q => \valid_count__0\(4),
      R => clear
    );
\valid_count_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \valid_count_reg[4]_i_2_n_0\,
      CO(2) => \valid_count_reg[4]_i_2_n_1\,
      CO(1) => \valid_count_reg[4]_i_2_n_2\,
      CO(0) => \valid_count_reg[4]_i_2_n_3\,
      CYINIT => \valid_count__0\(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(4 downto 1),
      S(3 downto 0) => \valid_count__0\(4 downto 1)
    );
\valid_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(5),
      Q => \valid_count__0\(5),
      R => clear
    );
\valid_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(6),
      Q => \valid_count__0\(6),
      R => clear
    );
\valid_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(7),
      Q => \valid_count__0\(7),
      R => clear
    );
\valid_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(8),
      Q => \valid_count__0\(8),
      R => clear
    );
\valid_count_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[4]_i_2_n_0\,
      CO(3) => \valid_count_reg[8]_i_2_n_0\,
      CO(2) => \valid_count_reg[8]_i_2_n_1\,
      CO(1) => \valid_count_reg[8]_i_2_n_2\,
      CO(0) => \valid_count_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(8 downto 5),
      S(3 downto 0) => \valid_count__0\(8 downto 5)
    );
\valid_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_4,
      D => \p_2_in__0\(9),
      Q => \valid_count__0\(9),
      R => clear
    );
\work_cycles_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_117,
      Q => work_cycles_reg(0),
      R => clear
    );
\work_cycles_reg[0]_i_9\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \work_cycles_reg[0]_i_9_n_0\,
      CO(2) => \work_cycles_reg[0]_i_9_n_1\,
      CO(1) => \work_cycles_reg[0]_i_9_n_2\,
      CO(0) => \work_cycles_reg[0]_i_9_n_3\,
      CYINIT => work_cycles_reg(0),
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[0]_i_9_n_4\,
      O(2) => \work_cycles_reg[0]_i_9_n_5\,
      O(1) => \work_cycles_reg[0]_i_9_n_6\,
      O(0) => \work_cycles_reg[0]_i_9_n_7\,
      S(3 downto 0) => work_cycles_reg(4 downto 1)
    );
\work_cycles_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_123,
      Q => work_cycles_reg(10),
      R => clear
    );
\work_cycles_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_122,
      Q => work_cycles_reg(11),
      R => clear
    );
\work_cycles_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_129,
      Q => work_cycles_reg(12),
      R => clear
    );
\work_cycles_reg[12]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[8]_i_6_n_0\,
      CO(3) => \work_cycles_reg[12]_i_6_n_0\,
      CO(2) => \work_cycles_reg[12]_i_6_n_1\,
      CO(1) => \work_cycles_reg[12]_i_6_n_2\,
      CO(0) => \work_cycles_reg[12]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[12]_i_6_n_4\,
      O(2) => \work_cycles_reg[12]_i_6_n_5\,
      O(1) => \work_cycles_reg[12]_i_6_n_6\,
      O(0) => \work_cycles_reg[12]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(16 downto 13)
    );
\work_cycles_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_128,
      Q => work_cycles_reg(13),
      R => clear
    );
\work_cycles_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_127,
      Q => work_cycles_reg(14),
      R => clear
    );
\work_cycles_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_126,
      Q => work_cycles_reg(15),
      R => clear
    );
\work_cycles_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_133,
      Q => work_cycles_reg(16),
      R => clear
    );
\work_cycles_reg[16]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[12]_i_6_n_0\,
      CO(3) => \work_cycles_reg[16]_i_6_n_0\,
      CO(2) => \work_cycles_reg[16]_i_6_n_1\,
      CO(1) => \work_cycles_reg[16]_i_6_n_2\,
      CO(0) => \work_cycles_reg[16]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[16]_i_6_n_4\,
      O(2) => \work_cycles_reg[16]_i_6_n_5\,
      O(1) => \work_cycles_reg[16]_i_6_n_6\,
      O(0) => \work_cycles_reg[16]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(20 downto 17)
    );
\work_cycles_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_132,
      Q => work_cycles_reg(17),
      R => clear
    );
\work_cycles_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_131,
      Q => work_cycles_reg(18),
      R => clear
    );
\work_cycles_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_130,
      Q => work_cycles_reg(19),
      R => clear
    );
\work_cycles_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_116,
      Q => work_cycles_reg(1),
      R => clear
    );
\work_cycles_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_137,
      Q => work_cycles_reg(20),
      R => clear
    );
\work_cycles_reg[20]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[16]_i_6_n_0\,
      CO(3) => \work_cycles_reg[20]_i_6_n_0\,
      CO(2) => \work_cycles_reg[20]_i_6_n_1\,
      CO(1) => \work_cycles_reg[20]_i_6_n_2\,
      CO(0) => \work_cycles_reg[20]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[20]_i_6_n_4\,
      O(2) => \work_cycles_reg[20]_i_6_n_5\,
      O(1) => \work_cycles_reg[20]_i_6_n_6\,
      O(0) => \work_cycles_reg[20]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(24 downto 21)
    );
\work_cycles_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_136,
      Q => work_cycles_reg(21),
      R => clear
    );
\work_cycles_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_135,
      Q => work_cycles_reg(22),
      R => clear
    );
\work_cycles_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_134,
      Q => work_cycles_reg(23),
      R => clear
    );
\work_cycles_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_141,
      Q => work_cycles_reg(24),
      R => clear
    );
\work_cycles_reg[24]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[20]_i_6_n_0\,
      CO(3) => \work_cycles_reg[24]_i_6_n_0\,
      CO(2) => \work_cycles_reg[24]_i_6_n_1\,
      CO(1) => \work_cycles_reg[24]_i_6_n_2\,
      CO(0) => \work_cycles_reg[24]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[24]_i_6_n_4\,
      O(2) => \work_cycles_reg[24]_i_6_n_5\,
      O(1) => \work_cycles_reg[24]_i_6_n_6\,
      O(0) => \work_cycles_reg[24]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(28 downto 25)
    );
\work_cycles_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_140,
      Q => work_cycles_reg(25),
      R => clear
    );
\work_cycles_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_139,
      Q => work_cycles_reg(26),
      R => clear
    );
\work_cycles_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_138,
      Q => work_cycles_reg(27),
      R => clear
    );
\work_cycles_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_145,
      Q => work_cycles_reg(28),
      R => clear
    );
\work_cycles_reg[28]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[24]_i_6_n_0\,
      CO(3 downto 2) => \NLW_work_cycles_reg[28]_i_6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \work_cycles_reg[28]_i_6_n_2\,
      CO(0) => \work_cycles_reg[28]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_work_cycles_reg[28]_i_6_O_UNCONNECTED\(3),
      O(2) => \work_cycles_reg[28]_i_6_n_5\,
      O(1) => \work_cycles_reg[28]_i_6_n_6\,
      O(0) => \work_cycles_reg[28]_i_6_n_7\,
      S(3) => '0',
      S(2 downto 0) => work_cycles_reg(31 downto 29)
    );
\work_cycles_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_144,
      Q => work_cycles_reg(29),
      R => clear
    );
\work_cycles_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_115,
      Q => work_cycles_reg(2),
      R => clear
    );
\work_cycles_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_143,
      Q => work_cycles_reg(30),
      R => clear
    );
\work_cycles_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_142,
      Q => work_cycles_reg(31),
      R => clear
    );
\work_cycles_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_114,
      Q => work_cycles_reg(3),
      R => clear
    );
\work_cycles_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_121,
      Q => work_cycles_reg(4),
      R => clear
    );
\work_cycles_reg[4]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[0]_i_9_n_0\,
      CO(3) => \work_cycles_reg[4]_i_6_n_0\,
      CO(2) => \work_cycles_reg[4]_i_6_n_1\,
      CO(1) => \work_cycles_reg[4]_i_6_n_2\,
      CO(0) => \work_cycles_reg[4]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[4]_i_6_n_4\,
      O(2) => \work_cycles_reg[4]_i_6_n_5\,
      O(1) => \work_cycles_reg[4]_i_6_n_6\,
      O(0) => \work_cycles_reg[4]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(8 downto 5)
    );
\work_cycles_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_120,
      Q => work_cycles_reg(5),
      R => clear
    );
\work_cycles_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_119,
      Q => work_cycles_reg(6),
      R => clear
    );
\work_cycles_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_118,
      Q => work_cycles_reg(7),
      R => clear
    );
\work_cycles_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_125,
      Q => work_cycles_reg(8),
      R => clear
    );
\work_cycles_reg[8]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \work_cycles_reg[4]_i_6_n_0\,
      CO(3) => \work_cycles_reg[8]_i_6_n_0\,
      CO(2) => \work_cycles_reg[8]_i_6_n_1\,
      CO(1) => \work_cycles_reg[8]_i_6_n_2\,
      CO(0) => \work_cycles_reg[8]_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \work_cycles_reg[8]_i_6_n_4\,
      O(2) => \work_cycles_reg[8]_i_6_n_5\,
      O(1) => \work_cycles_reg[8]_i_6_n_6\,
      O(0) => \work_cycles_reg[8]_i_6_n_7\,
      S(3 downto 0) => work_cycles_reg(12 downto 9)
    );
\work_cycles_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_92,
      D => output_fifo_n_124,
      Q => work_cycles_reg(9),
      R => clear
    );
x_product_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 2,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 2,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 16) => B"00000000000000",
      A(15 downto 0) => sample_word(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_x_product_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => x_product_reg_i_1_n_0,
      B(16) => x_product_reg_i_1_n_0,
      B(15) => x_product_reg_i_1_n_0,
      B(14) => x_product_reg_i_2_n_0,
      B(13) => x_product_reg_i_3_n_0,
      B(12) => x_product_reg_i_4_n_0,
      B(11) => x_product_reg_i_5_n_0,
      B(10) => x_product_reg_i_6_n_0,
      B(9) => x_product_reg_i_7_n_0,
      B(8) => x_product_reg_i_8_n_0,
      B(7) => x_product_reg_i_9_n_0,
      B(6) => x_product_reg_i_10_n_0,
      B(5) => x_product_reg_i_11_n_0,
      B(4) => x_product_reg_i_12_n_0,
      B(3) => x_product_reg_i_13_n_0,
      B(2) => x_product_reg_i_14_n_0,
      B(1) => x_product_reg_i_15_n_0,
      B(0) => x_product_reg_i_16_n_0,
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_x_product_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_x_product_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_x_product_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => angle0,
      CEA2 => coeff1,
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => coeff1,
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => \meta2[in_range]\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_x_product_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_x_product_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 33) => NLW_x_product_reg_P_UNCONNECTED(47 downto 33),
      P(32) => RESIZE(15),
      P(31) => x_product_reg_n_74,
      P(30) => x_product_reg_n_75,
      P(29) => x_product_reg_n_76,
      P(28 downto 14) => RESIZE(14 downto 0),
      P(13) => x_product_reg_n_92,
      P(12) => x_product_reg_n_93,
      P(11) => x_product_reg_n_94,
      P(10) => x_product_reg_n_95,
      P(9) => x_product_reg_n_96,
      P(8) => x_product_reg_n_97,
      P(7) => x_product_reg_n_98,
      P(6) => x_product_reg_n_99,
      P(5) => x_product_reg_n_100,
      P(4) => x_product_reg_n_101,
      P(3) => x_product_reg_n_102,
      P(2) => x_product_reg_n_103,
      P(1) => x_product_reg_n_104,
      P(0) => x_product_reg_n_105,
      PATTERNBDETECT => NLW_x_product_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_x_product_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_x_product_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_x_product_reg_UNDERFLOW_UNCONNECTED
    );
x_product_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0F0F0F0F200020"
    )
        port map (
      I0 => x_product_reg_i_17_n_0,
      I1 => \angle0_reg_n_0_[5]\,
      I2 => \angle0_reg_n_0_[8]\,
      I3 => \angle0_reg_n_0_[6]\,
      I4 => x_product_reg_i_18_n_0,
      I5 => \angle0_reg_n_0_[7]\,
      O => x_product_reg_i_1_n_0
    );
x_product_reg_i_10: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_40_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_41_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_42_n_0,
      O => x_product_reg_i_10_n_0
    );
x_product_reg_i_100: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0206430356155416"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_100_n_0
    );
x_product_reg_i_101: unisim.vcomponents.LUT6
    generic map(
      INIT => X"50A2B112E6F54272"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_101_n_0
    );
x_product_reg_i_102: unisim.vcomponents.LUT6
    generic map(
      INIT => X"99DE9D496A297817"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_102_n_0
    );
x_product_reg_i_103: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5466750BBB85A9DA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_103_n_0
    );
x_product_reg_i_104: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C995DDBB6221EC82"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_104_n_0
    );
x_product_reg_i_105: unisim.vcomponents.LUT6
    generic map(
      INIT => X"496C314F5287D804"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_105_n_0
    );
x_product_reg_i_106: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4702101303040506"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_106_n_0
    );
x_product_reg_i_107: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B3C2D0762617F3FC"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_107_n_0
    );
x_product_reg_i_108: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DB8D786B5D39EF47"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_108_n_0
    );
x_product_reg_i_109: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2E836389401F0C50"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_109_n_0
    );
x_product_reg_i_11: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_43_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_44_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_45_n_0,
      O => x_product_reg_i_11_n_0
    );
x_product_reg_i_110: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D8798FBFCA3A1C40"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_110_n_0
    );
x_product_reg_i_111: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7906818D614F46C4"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_111_n_0
    );
x_product_reg_i_112: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5420142244555100"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_112_n_0
    );
x_product_reg_i_113: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2961B4B6D4DFF557"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_113_n_0
    );
x_product_reg_i_114: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFE1ACC5CEDAA76"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_114_n_0
    );
x_product_reg_i_115: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5A3C521190259D48"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_115_n_0
    );
x_product_reg_i_116: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF2E1AAA0DBD7A44"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_116_n_0
    );
x_product_reg_i_117: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BA2785C20178357C"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_117_n_0
    );
x_product_reg_i_118: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0531055101354024"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_118_n_0
    );
x_product_reg_i_119: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A1A3E2E3E9F7E9CF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_119_n_0
    );
x_product_reg_i_12: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_46_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_47_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_48_n_0,
      O => x_product_reg_i_12_n_0
    );
x_product_reg_i_120: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3B9AA39291D72A74"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_120_n_0
    );
x_product_reg_i_121: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C6DA23865231ABC0"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_121_n_0
    );
x_product_reg_i_122: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CE70A231262FC947"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_122_n_0
    );
x_product_reg_i_123: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DA407CEEAD58FA77"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_123_n_0
    );
x_product_reg_i_124: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4411510571137751"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_124_n_0
    );
x_product_reg_i_125: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AF0246A14201AA72"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_125_n_0
    );
x_product_reg_i_126: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0399A22212578997"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_126_n_0
    );
x_product_reg_i_127: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBEAEF579A3F0E26"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_127_n_0
    );
x_product_reg_i_128: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D31D5D408BE0579F"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_128_n_0
    );
x_product_reg_i_129: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7528BA8B714DE3BA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_129_n_0
    );
x_product_reg_i_13: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_49_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_50_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_51_n_0,
      O => x_product_reg_i_13_n_0
    );
x_product_reg_i_130: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4154226650517711"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_130_n_0
    );
x_product_reg_i_131: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3D2FFDCAFBA6DC70"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_131_n_0
    );
x_product_reg_i_132: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7CFBD64631272D87"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_132_n_0
    );
x_product_reg_i_133: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF5D0DFFC9117AAA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_133_n_0
    );
x_product_reg_i_134: unisim.vcomponents.LUT6
    generic map(
      INIT => X"16319860FDAE81BB"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_134_n_0
    );
x_product_reg_i_135: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AD08B0940D0D0CD2"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_135_n_0
    );
x_product_reg_i_136: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1040450411511513"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_136_n_0
    );
x_product_reg_i_137: unisim.vcomponents.LUT6
    generic map(
      INIT => X"91551027D725B305"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_137_n_0
    );
x_product_reg_i_138: unisim.vcomponents.LUT6
    generic map(
      INIT => X"070676C360574A60"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_138_n_0
    );
x_product_reg_i_139: unisim.vcomponents.LUT6
    generic map(
      INIT => X"01AE7103AE2A6AAC"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_139_n_0
    );
x_product_reg_i_14: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_52_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_53_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_54_n_0,
      O => x_product_reg_i_14_n_0
    );
x_product_reg_i_140: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0480C201C4600666"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_140_n_0
    );
x_product_reg_i_15: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_55_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_56_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_57_n_0,
      O => x_product_reg_i_15_n_0
    );
x_product_reg_i_16: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_58_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_59_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_60_n_0,
      O => x_product_reg_i_16_n_0
    );
x_product_reg_i_17: unisim.vcomponents.LUT4
    generic map(
      INIT => X"007F"
    )
        port map (
      I0 => \angle0_reg_n_0_[3]\,
      I1 => \angle0_reg_n_0_[1]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_17_n_0
    );
x_product_reg_i_18: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFA8880000"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => x_product_reg_i_18_n_0
    );
x_product_reg_i_19: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCCCCCCC80800300"
    )
        port map (
      I0 => x_product_reg_i_61_n_0,
      I1 => \angle0_reg_n_0_[6]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => x_product_reg_i_62_n_0,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => x_product_reg_i_19_n_0
    );
x_product_reg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF00FF04FF0400"
    )
        port map (
      I0 => \angle0_reg_n_0_[6]\,
      I1 => x_product_reg_i_17_n_0,
      I2 => \angle0_reg_n_0_[5]\,
      I3 => \angle0_reg_n_0_[8]\,
      I4 => x_product_reg_i_19_n_0,
      I5 => \angle0_reg_n_0_[7]\,
      O => x_product_reg_i_2_n_0
    );
x_product_reg_i_20: unisim.vcomponents.LUT6
    generic map(
      INIT => X"666666666B7B3B3B"
    )
        port map (
      I0 => \angle0_reg_n_0_[6]\,
      I1 => \angle0_reg_n_0_[5]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_20_n_0
    );
x_product_reg_i_21: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F800F0F8F800000"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[7]\,
      I3 => x_product_reg_i_63_n_0,
      I4 => \angle0_reg_n_0_[6]\,
      I5 => x_product_reg_i_64_n_0,
      O => x_product_reg_i_21_n_0
    );
x_product_reg_i_22: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000002E2E2EEE"
    )
        port map (
      I0 => x_product_reg_i_65_n_0,
      I1 => \angle0_reg_n_0_[6]\,
      I2 => \angle0_reg_n_0_[5]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[7]\,
      O => x_product_reg_i_22_n_0
    );
x_product_reg_i_23: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C0C0C0C83800303"
    )
        port map (
      I0 => x_product_reg_i_66_n_0,
      I1 => \angle0_reg_n_0_[6]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => x_product_reg_i_67_n_0,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => x_product_reg_i_23_n_0
    );
x_product_reg_i_24: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_68_n_0,
      I1 => x_product_reg_i_69_n_0,
      O => x_product_reg_i_24_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_25: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5562FFFF55620000"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[6]\,
      I5 => x_product_reg_i_70_n_0,
      O => x_product_reg_i_25_n_0
    );
x_product_reg_i_26: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_71_n_0,
      I1 => x_product_reg_i_72_n_0,
      O => x_product_reg_i_26_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_27: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_73_n_0,
      I1 => x_product_reg_i_74_n_0,
      O => x_product_reg_i_27_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_28: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_75_n_0,
      I1 => x_product_reg_i_76_n_0,
      O => x_product_reg_i_28_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_29: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_77_n_0,
      I1 => x_product_reg_i_78_n_0,
      O => x_product_reg_i_29_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F20"
    )
        port map (
      I0 => x_product_reg_i_20_n_0,
      I1 => \angle0_reg_n_0_[7]\,
      I2 => \angle0_reg_n_0_[8]\,
      I3 => x_product_reg_i_21_n_0,
      O => x_product_reg_i_3_n_0
    );
x_product_reg_i_30: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_79_n_0,
      I1 => x_product_reg_i_80_n_0,
      O => x_product_reg_i_30_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_31: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_81_n_0,
      I1 => x_product_reg_i_82_n_0,
      O => x_product_reg_i_31_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_32: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_83_n_0,
      I1 => x_product_reg_i_84_n_0,
      O => x_product_reg_i_32_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_33: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_85_n_0,
      I1 => x_product_reg_i_86_n_0,
      O => x_product_reg_i_33_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_34: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_87_n_0,
      I1 => x_product_reg_i_88_n_0,
      O => x_product_reg_i_34_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_35: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_89_n_0,
      I1 => x_product_reg_i_90_n_0,
      O => x_product_reg_i_35_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_36: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_91_n_0,
      I1 => x_product_reg_i_92_n_0,
      O => x_product_reg_i_36_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_37: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_93_n_0,
      I1 => x_product_reg_i_94_n_0,
      O => x_product_reg_i_37_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_38: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_95_n_0,
      I1 => x_product_reg_i_96_n_0,
      O => x_product_reg_i_38_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_39: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_97_n_0,
      I1 => x_product_reg_i_98_n_0,
      O => x_product_reg_i_39_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => x_product_reg_i_22_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_23_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_24_n_0,
      O => x_product_reg_i_4_n_0
    );
x_product_reg_i_40: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_99_n_0,
      I1 => x_product_reg_i_100_n_0,
      O => x_product_reg_i_40_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_41: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_101_n_0,
      I1 => x_product_reg_i_102_n_0,
      O => x_product_reg_i_41_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_42: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_103_n_0,
      I1 => x_product_reg_i_104_n_0,
      O => x_product_reg_i_42_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_43: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_105_n_0,
      I1 => x_product_reg_i_106_n_0,
      O => x_product_reg_i_43_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_44: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_107_n_0,
      I1 => x_product_reg_i_108_n_0,
      O => x_product_reg_i_44_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_45: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_109_n_0,
      I1 => x_product_reg_i_110_n_0,
      O => x_product_reg_i_45_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_46: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_111_n_0,
      I1 => x_product_reg_i_112_n_0,
      O => x_product_reg_i_46_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_47: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_113_n_0,
      I1 => x_product_reg_i_114_n_0,
      O => x_product_reg_i_47_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_48: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_115_n_0,
      I1 => x_product_reg_i_116_n_0,
      O => x_product_reg_i_48_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_49: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_117_n_0,
      I1 => x_product_reg_i_118_n_0,
      O => x_product_reg_i_49_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_25_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_26_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_27_n_0,
      O => x_product_reg_i_5_n_0
    );
x_product_reg_i_50: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_119_n_0,
      I1 => x_product_reg_i_120_n_0,
      O => x_product_reg_i_50_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_51: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_121_n_0,
      I1 => x_product_reg_i_122_n_0,
      O => x_product_reg_i_51_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_52: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_123_n_0,
      I1 => x_product_reg_i_124_n_0,
      O => x_product_reg_i_52_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_53: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_125_n_0,
      I1 => x_product_reg_i_126_n_0,
      O => x_product_reg_i_53_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_54: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_127_n_0,
      I1 => x_product_reg_i_128_n_0,
      O => x_product_reg_i_54_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_55: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_129_n_0,
      I1 => x_product_reg_i_130_n_0,
      O => x_product_reg_i_55_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_56: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_131_n_0,
      I1 => x_product_reg_i_132_n_0,
      O => x_product_reg_i_56_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_57: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_133_n_0,
      I1 => x_product_reg_i_134_n_0,
      O => x_product_reg_i_57_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_58: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_135_n_0,
      I1 => x_product_reg_i_136_n_0,
      O => x_product_reg_i_58_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_59: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_137_n_0,
      I1 => x_product_reg_i_138_n_0,
      O => x_product_reg_i_59_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_28_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_29_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_30_n_0,
      O => x_product_reg_i_6_n_0
    );
x_product_reg_i_60: unisim.vcomponents.MUXF7
     port map (
      I0 => x_product_reg_i_139_n_0,
      I1 => x_product_reg_i_140_n_0,
      O => x_product_reg_i_60_n_0,
      S => \angle0_reg_n_0_[6]\
    );
x_product_reg_i_61: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \angle0_reg_n_0_[1]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_61_n_0
    );
x_product_reg_i_62: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \angle0_reg_n_0_[1]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_62_n_0
    );
x_product_reg_i_63: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6666622AAAAAAAAA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_63_n_0
    );
x_product_reg_i_64: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7FFFFFFFFFFE"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_64_n_0
    );
x_product_reg_i_65: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D00F450F0F0F0F0F"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_65_n_0
    );
x_product_reg_i_66: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \angle0_reg_n_0_[2]\,
      I1 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_66_n_0
    );
x_product_reg_i_67: unisim.vcomponents.LUT3
    generic map(
      INIT => X"07"
    )
        port map (
      I0 => \angle0_reg_n_0_[1]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_67_n_0
    );
x_product_reg_i_68: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5D5D555777F777E"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_68_n_0
    );
x_product_reg_i_69: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF0000FFE85700FF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_69_n_0
    );
x_product_reg_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_31_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_32_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_33_n_0,
      O => x_product_reg_i_7_n_0
    );
x_product_reg_i_70: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F9AF0F08ED0F0F0"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_70_n_0
    );
x_product_reg_i_71: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000FFEC01"
    )
        port map (
      I0 => \angle0_reg_n_0_[0]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => x_product_reg_i_71_n_0
    );
x_product_reg_i_72: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFFF5554AAAA0000"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => x_product_reg_i_72_n_0
    );
x_product_reg_i_73: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBB777555555DDDC"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_73_n_0
    );
x_product_reg_i_74: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF0000E8A81777"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[1]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_74_n_0
    );
x_product_reg_i_75: unisim.vcomponents.LUT6
    generic map(
      INIT => X"009581DFFE6AEE20"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_75_n_0
    );
x_product_reg_i_76: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4747525247465252"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_76_n_0
    );
x_product_reg_i_77: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF01EA76"
    )
        port map (
      I0 => \angle0_reg_n_0_[2]\,
      I1 => \angle0_reg_n_0_[1]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => x_product_reg_i_77_n_0
    );
x_product_reg_i_78: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBFF5554AAA22004"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_78_n_0
    );
x_product_reg_i_79: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFF33311999D7776"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => x_product_reg_i_79_n_0
    );
x_product_reg_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_34_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_35_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_36_n_0,
      O => x_product_reg_i_8_n_0
    );
x_product_reg_i_80: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1115EEAA55F7A801"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_80_n_0
    );
x_product_reg_i_81: unisim.vcomponents.LUT6
    generic map(
      INIT => X"666B83319494CECE"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_81_n_0
    );
x_product_reg_i_82: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5242424357571616"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_82_n_0
    );
x_product_reg_i_83: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0117014712471242"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_83_n_0
    );
x_product_reg_i_84: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF47B749E902A214"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_84_n_0
    );
x_product_reg_i_85: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6531DFD1D7313BDA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_85_n_0
    );
x_product_reg_i_86: unisim.vcomponents.LUT6
    generic map(
      INIT => X"44E2BB1D44A3BD54"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_86_n_0
    );
x_product_reg_i_87: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1AE9075AA55AA55A"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_87_n_0
    );
x_product_reg_i_88: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4753171612034343"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_88_n_0
    );
x_product_reg_i_89: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8244134550370272"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_89_n_0
    );
x_product_reg_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => x_product_reg_i_37_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => x_product_reg_i_38_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => x_product_reg_i_39_n_0,
      O => x_product_reg_i_9_n_0
    );
x_product_reg_i_90: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E709F01EB44BA117"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_90_n_0
    );
x_product_reg_i_91: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B341E71F4DFB0BB4"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_91_n_0
    );
x_product_reg_i_92: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA5A55A5BA4D059A"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[1]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_92_n_0
    );
x_product_reg_i_93: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7A90CD5705EFA0AF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_93_n_0
    );
x_product_reg_i_94: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0316160246535740"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_94_n_0
    );
x_product_reg_i_95: unisim.vcomponents.LUT6
    generic map(
      INIT => X"13D780F472254513"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_95_n_0
    );
x_product_reg_i_96: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1E0E595C085F4B32"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_96_n_0
    );
x_product_reg_i_97: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FB54D8B09E5538C"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => x_product_reg_i_97_n_0
    );
x_product_reg_i_98: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1500AFFF4057F880"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => x_product_reg_i_98_n_0
    );
x_product_reg_i_99: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A824C3C6BD5B169A"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => x_product_reg_i_99_n_0
    );
\xy_word[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[0]_i_3_n_0\,
      I1 => blocked_cycles_reg(0),
      I2 => data5(0),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[0]_i_2_n_0\
    );
\xy_word[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(0),
      I1 => work_cycles_reg(0),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(0),
      I5 => p_2_in(0),
      O => \xy_word[0]_i_3_n_0\
    );
\xy_word[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(10),
      I1 => work_cycles_reg(10),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(10),
      I5 => p_2_in(10),
      O => \xy_word[10]_i_2_n_0\
    );
\xy_word[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(11),
      I1 => work_cycles_reg(11),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(11),
      I5 => p_2_in(11),
      O => \xy_word[11]_i_2_n_0\
    );
\xy_word[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(12),
      I1 => work_cycles_reg(12),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(12),
      I5 => p_2_in(12),
      O => \xy_word[12]_i_2_n_0\
    );
\xy_word[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(13),
      I1 => work_cycles_reg(13),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(13),
      I5 => p_2_in(13),
      O => \xy_word[13]_i_2_n_0\
    );
\xy_word[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(14),
      I1 => work_cycles_reg(14),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(14),
      I5 => p_2_in(14),
      O => \xy_word[14]_i_2_n_0\
    );
\xy_word[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(15),
      I1 => work_cycles_reg(15),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(15),
      I5 => p_2_in(15),
      O => \xy_word[15]_i_2_n_0\
    );
\xy_word[16]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[16]_i_3_n_0\,
      I1 => blocked_cycles_reg(16),
      I2 => data5(16),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[16]_i_2_n_0\
    );
\xy_word[16]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(16),
      I1 => work_cycles_reg(16),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(0),
      I5 => \min_distance_reg[3]_0\(0),
      O => \xy_word[16]_i_3_n_0\
    );
\xy_word[17]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[17]_i_3_n_0\,
      I1 => blocked_cycles_reg(17),
      I2 => data5(17),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[17]_i_2_n_0\
    );
\xy_word[17]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(17),
      I1 => work_cycles_reg(17),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(1),
      I5 => \min_distance_reg[3]_0\(1),
      O => \xy_word[17]_i_3_n_0\
    );
\xy_word[18]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[18]_i_3_n_0\,
      I1 => blocked_cycles_reg(18),
      I2 => data5(18),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[18]_i_2_n_0\
    );
\xy_word[18]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(18),
      I1 => work_cycles_reg(18),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(2),
      I5 => \min_distance_reg[3]_0\(2),
      O => \xy_word[18]_i_3_n_0\
    );
\xy_word[19]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[19]_i_3_n_0\,
      I1 => blocked_cycles_reg(19),
      I2 => data5(19),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[19]_i_2_n_0\
    );
\xy_word[19]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(19),
      I1 => work_cycles_reg(19),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(3),
      I5 => \min_distance_reg[3]_0\(3),
      O => \xy_word[19]_i_3_n_0\
    );
\xy_word[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[1]_i_3_n_0\,
      I1 => blocked_cycles_reg(1),
      I2 => data5(1),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[1]_i_2_n_0\
    );
\xy_word[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(1),
      I1 => work_cycles_reg(1),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(1),
      I5 => p_2_in(1),
      O => \xy_word[1]_i_3_n_0\
    );
\xy_word[20]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[20]_i_3_n_0\,
      I1 => blocked_cycles_reg(20),
      I2 => data5(20),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[20]_i_2_n_0\
    );
\xy_word[20]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(20),
      I1 => work_cycles_reg(20),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(4),
      I5 => \min_distance_reg[3]_0\(4),
      O => \xy_word[20]_i_3_n_0\
    );
\xy_word[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(21),
      I1 => work_cycles_reg(21),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(5),
      I5 => \min_distance_reg[3]_0\(5),
      O => \xy_word[21]_i_2_n_0\
    );
\xy_word[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(22),
      I1 => work_cycles_reg(22),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(6),
      I5 => \min_distance_reg[3]_0\(6),
      O => \xy_word[22]_i_2_n_0\
    );
\xy_word[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(23),
      I1 => work_cycles_reg(23),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(7),
      I5 => \min_distance_reg[3]_0\(7),
      O => \xy_word[23]_i_2_n_0\
    );
\xy_word[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(24),
      I1 => work_cycles_reg(24),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(8),
      I5 => \min_distance_reg[3]_0\(8),
      O => \xy_word[24]_i_2_n_0\
    );
\xy_word[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(25),
      I1 => work_cycles_reg(25),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(9),
      I5 => \min_distance_reg[3]_0\(9),
      O => \xy_word[25]_i_2_n_0\
    );
\xy_word[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(26),
      I1 => work_cycles_reg(26),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(10),
      I5 => \min_distance_reg[3]_0\(10),
      O => \xy_word[26]_i_2_n_0\
    );
\xy_word[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(27),
      I1 => work_cycles_reg(27),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(11),
      I5 => \min_distance_reg[3]_0\(11),
      O => \xy_word[27]_i_2_n_0\
    );
\xy_word[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(28),
      I1 => work_cycles_reg(28),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(12),
      I5 => \min_distance_reg[3]_0\(12),
      O => \xy_word[28]_i_2_n_0\
    );
\xy_word[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(29),
      I1 => work_cycles_reg(29),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(13),
      I5 => \min_distance_reg[3]_0\(13),
      O => \xy_word[29]_i_2_n_0\
    );
\xy_word[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[2]_i_3_n_0\,
      I1 => blocked_cycles_reg(2),
      I2 => data5(2),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[2]_i_2_n_0\
    );
\xy_word[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(2),
      I1 => work_cycles_reg(2),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(2),
      I5 => p_2_in(2),
      O => \xy_word[2]_i_3_n_0\
    );
\xy_word[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(30),
      I1 => work_cycles_reg(30),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(14),
      I5 => \min_distance_reg[3]_0\(14),
      O => \xy_word[30]_i_2_n_0\
    );
\xy_word[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => clear
    );
\xy_word[31]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFDFDFD"
    )
        port map (
      I0 => command_word(27),
      I1 => command_word(3),
      I2 => \^scan_active_reg_0\,
      I3 => command_word(1),
      I4 => command_word(2),
      O => \xy_word[31]_i_6_n_0\
    );
\xy_word[31]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(31),
      I1 => work_cycles_reg(31),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => rejected_count_reg(15),
      I5 => \min_distance_reg[3]_0\(15),
      O => \xy_word[31]_i_7_n_0\
    );
\xy_word[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[3]_i_3_n_0\,
      I1 => blocked_cycles_reg(3),
      I2 => data5(3),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[3]_i_2_n_0\
    );
\xy_word[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(3),
      I1 => work_cycles_reg(3),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(3),
      I5 => p_2_in(3),
      O => \xy_word[3]_i_3_n_0\
    );
\xy_word[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CCAAAA"
    )
        port map (
      I0 => \xy_word[4]_i_3_n_0\,
      I1 => blocked_cycles_reg(4),
      I2 => data5(4),
      I3 => command_word(0),
      I4 => command_word(2),
      O => \xy_word[4]_i_2_n_0\
    );
\xy_word[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(4),
      I1 => work_cycles_reg(4),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(4),
      I5 => p_2_in(4),
      O => \xy_word[4]_i_3_n_0\
    );
\xy_word[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(5),
      I1 => work_cycles_reg(5),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(5),
      I5 => p_2_in(5),
      O => \xy_word[5]_i_2_n_0\
    );
\xy_word[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(6),
      I1 => work_cycles_reg(6),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(6),
      I5 => p_2_in(6),
      O => \xy_word[6]_i_2_n_0\
    );
\xy_word[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(7),
      I1 => work_cycles_reg(7),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(7),
      I5 => p_2_in(7),
      O => \xy_word[7]_i_2_n_0\
    );
\xy_word[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(8),
      I1 => work_cycles_reg(8),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(8),
      I5 => p_2_in(8),
      O => \xy_word[8]_i_2_n_0\
    );
\xy_word[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => p_3_in(9),
      I1 => work_cycles_reg(9),
      I2 => command_word(1),
      I3 => command_word(0),
      I4 => \valid_count__0\(9),
      I5 => p_2_in(9),
      O => \xy_word[9]_i_2_n_0\
    );
\xy_word_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(0),
      Q => xy_word(0),
      R => clear
    );
\xy_word_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(10),
      Q => xy_word(10),
      R => clear
    );
\xy_word_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(11),
      Q => xy_word(11),
      R => clear
    );
\xy_word_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(12),
      Q => xy_word(12),
      R => clear
    );
\xy_word_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(13),
      Q => xy_word(13),
      R => clear
    );
\xy_word_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(14),
      Q => xy_word(14),
      R => clear
    );
\xy_word_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(15),
      Q => xy_word(15),
      R => clear
    );
\xy_word_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(16),
      Q => xy_word(16),
      R => clear
    );
\xy_word_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(17),
      Q => xy_word(17),
      R => clear
    );
\xy_word_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(18),
      Q => xy_word(18),
      R => clear
    );
\xy_word_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(19),
      Q => xy_word(19),
      R => clear
    );
\xy_word_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(1),
      Q => xy_word(1),
      R => clear
    );
\xy_word_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(20),
      Q => xy_word(20),
      R => clear
    );
\xy_word_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(21),
      Q => xy_word(21),
      R => clear
    );
\xy_word_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(22),
      Q => xy_word(22),
      R => clear
    );
\xy_word_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(23),
      Q => xy_word(23),
      R => clear
    );
\xy_word_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(24),
      Q => xy_word(24),
      R => clear
    );
\xy_word_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(25),
      Q => xy_word(25),
      R => clear
    );
\xy_word_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(26),
      Q => xy_word(26),
      R => clear
    );
\xy_word_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(27),
      Q => xy_word(27),
      R => clear
    );
\xy_word_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(28),
      Q => xy_word(28),
      R => clear
    );
\xy_word_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(29),
      Q => xy_word(29),
      R => clear
    );
\xy_word_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(2),
      Q => xy_word(2),
      R => clear
    );
\xy_word_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(30),
      Q => xy_word(30),
      R => clear
    );
\xy_word_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(31),
      Q => xy_word(31),
      R => clear
    );
\xy_word_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(3),
      Q => xy_word(3),
      R => clear
    );
\xy_word_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(4),
      Q => xy_word(4),
      R => clear
    );
\xy_word_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(5),
      Q => xy_word(5),
      R => clear
    );
\xy_word_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(6),
      Q => xy_word(6),
      R => clear
    );
\xy_word_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(7),
      Q => xy_word(7),
      R => clear
    );
\xy_word_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(8),
      Q => xy_word(8),
      R => clear
    );
\xy_word_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => output_fifo_n_38,
      D => p_1_in(9),
      Q => xy_word(9),
      R => clear
    );
y_product_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 2,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 2,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 16) => B"00000000000000",
      A(15 downto 0) => sample_word(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_y_product_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => y_product_reg_i_1_n_0,
      B(16) => y_product_reg_i_1_n_0,
      B(15) => y_product_reg_i_1_n_0,
      B(14) => y_product_reg_i_2_n_0,
      B(13) => y_product_reg_i_3_n_0,
      B(12) => y_product_reg_i_4_n_0,
      B(11) => y_product_reg_i_5_n_0,
      B(10) => y_product_reg_i_6_n_0,
      B(9) => y_product_reg_i_7_n_0,
      B(8) => y_product_reg_i_8_n_0,
      B(7) => y_product_reg_i_9_n_0,
      B(6) => y_product_reg_i_10_n_0,
      B(5) => y_product_reg_i_11_n_0,
      B(4) => y_product_reg_i_12_n_0,
      B(3) => y_product_reg_i_13_n_0,
      B(2) => y_product_reg_i_14_n_0,
      B(1) => y_product_reg_i_15_n_0,
      B(0) => y_product_reg_i_16_n_0,
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_y_product_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_y_product_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_y_product_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => angle0,
      CEA2 => coeff1,
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => coeff1,
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => \meta2[in_range]\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_y_product_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_y_product_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 33) => NLW_y_product_reg_P_UNCONNECTED(47 downto 33),
      P(32) => RESIZE0_in(15),
      P(31) => y_product_reg_n_74,
      P(30) => y_product_reg_n_75,
      P(29) => y_product_reg_n_76,
      P(28 downto 14) => RESIZE0_in(14 downto 0),
      P(13) => y_product_reg_n_92,
      P(12) => y_product_reg_n_93,
      P(11) => y_product_reg_n_94,
      P(10) => y_product_reg_n_95,
      P(9) => y_product_reg_n_96,
      P(8) => y_product_reg_n_97,
      P(7) => y_product_reg_n_98,
      P(6) => y_product_reg_n_99,
      P(5) => y_product_reg_n_100,
      P(4) => y_product_reg_n_101,
      P(3) => y_product_reg_n_102,
      P(2) => y_product_reg_n_103,
      P(1) => y_product_reg_n_104,
      P(0) => y_product_reg_n_105,
      PATTERNBDETECT => NLW_y_product_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_y_product_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_y_product_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_y_product_reg_UNDERFLOW_UNCONNECTED
    );
y_product_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"333030308C8CCCCC"
    )
        port map (
      I0 => y_product_reg_i_17_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => \angle0_reg_n_0_[6]\,
      I3 => y_product_reg_i_18_n_0,
      I4 => \angle0_reg_n_0_[5]\,
      I5 => \angle0_reg_n_0_[7]\,
      O => y_product_reg_i_1_n_0
    );
y_product_reg_i_10: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_41_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_42_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_43_n_0,
      O => y_product_reg_i_10_n_0
    );
y_product_reg_i_100: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5613520251441145"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_100_n_0
    );
y_product_reg_i_101: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C3DABD2415968A3B"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_101_n_0
    );
y_product_reg_i_102: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5692998AB97BE444"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_102_n_0
    );
y_product_reg_i_103: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6B1E85A6B4BD2A12"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_103_n_0
    );
y_product_reg_i_104: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7CE4D671581FED88"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_104_n_0
    );
y_product_reg_i_105: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0BE86443CDFDF3EB"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_105_n_0
    );
y_product_reg_i_106: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5316555113470004"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_106_n_0
    );
y_product_reg_i_107: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4FA2902883C6B15B"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_107_n_0
    );
y_product_reg_i_108: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B1F71EBADB2A66C5"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_108_n_0
    );
y_product_reg_i_109: unisim.vcomponents.LUT6
    generic map(
      INIT => X"483A94A41701AD36"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_109_n_0
    );
y_product_reg_i_11: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_44_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_45_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_46_n_0,
      O => y_product_reg_i_11_n_0
    );
y_product_reg_i_110: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CE3210FC05C44C2"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_110_n_0
    );
y_product_reg_i_111: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2B866D2D94BEAAF8"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_111_n_0
    );
y_product_reg_i_112: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5015105455014757"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_112_n_0
    );
y_product_reg_i_113: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60629E3886812F1C"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_113_n_0
    );
y_product_reg_i_114: unisim.vcomponents.LUT6
    generic map(
      INIT => X"58B7FBEA3A7F573D"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_114_n_0
    );
y_product_reg_i_115: unisim.vcomponents.LUT6
    generic map(
      INIT => X"50158D239F312708"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_115_n_0
    );
y_product_reg_i_116: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9A7212F456097178"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_116_n_0
    );
y_product_reg_i_117: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47C5EF9785723E74"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_117_n_0
    );
y_product_reg_i_118: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4445040653150347"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_118_n_0
    );
y_product_reg_i_119: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8043A1E45DECC9E5"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_119_n_0
    );
y_product_reg_i_12: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_47_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_48_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_49_n_0,
      O => y_product_reg_i_12_n_0
    );
y_product_reg_i_120: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C589EB59DC47E892"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_120_n_0
    );
y_product_reg_i_121: unisim.vcomponents.LUT6
    generic map(
      INIT => X"293488DAC953EBD2"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_121_n_0
    );
y_product_reg_i_122: unisim.vcomponents.LUT6
    generic map(
      INIT => X"85E6DB00C019CB80"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_122_n_0
    );
y_product_reg_i_123: unisim.vcomponents.LUT6
    generic map(
      INIT => X"42856240F5E35701"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_123_n_0
    );
y_product_reg_i_124: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5103021403460451"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_124_n_0
    );
y_product_reg_i_125: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3EB51A025BF7EB7F"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_125_n_0
    );
y_product_reg_i_126: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8909C4A449B4514"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_126_n_0
    );
y_product_reg_i_127: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EB1A5BFFFEDDED84"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_127_n_0
    );
y_product_reg_i_128: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8298E6D6A1EFB0DF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_128_n_0
    );
y_product_reg_i_129: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF65DFF4BCE1BC37"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_129_n_0
    );
y_product_reg_i_13: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_50_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_51_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_52_n_0,
      O => y_product_reg_i_13_n_0
    );
y_product_reg_i_130: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0657514140160610"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_130_n_0
    );
y_product_reg_i_131: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8ED1AED75D14722D"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_131_n_0
    );
y_product_reg_i_132: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFB43E1A6B8C2B4B"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_132_n_0
    );
y_product_reg_i_133: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E6AE74EED01B17A2"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_133_n_0
    );
y_product_reg_i_134: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55D798A066EEE5FF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_134_n_0
    );
y_product_reg_i_135: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A804C0E4A98AD8B9"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_135_n_0
    );
y_product_reg_i_136: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4103440210030301"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_136_n_0
    );
y_product_reg_i_137: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DB0B010B50DB399"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_137_n_0
    );
y_product_reg_i_138: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CE6662A6300E06A"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_138_n_0
    );
y_product_reg_i_139: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0B680BA90BBA3CA0"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_139_n_0
    );
y_product_reg_i_14: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_53_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_54_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_55_n_0,
      O => y_product_reg_i_14_n_0
    );
y_product_reg_i_140: unisim.vcomponents.LUT6
    generic map(
      INIT => X"91808836A29301AC"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_140_n_0
    );
y_product_reg_i_141: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A9B9B99955555555"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_141_n_0
    );
y_product_reg_i_142: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055555777"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_142_n_0
    );
y_product_reg_i_15: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_56_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_57_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_58_n_0,
      O => y_product_reg_i_15_n_0
    );
y_product_reg_i_16: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_59_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_60_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_61_n_0,
      O => y_product_reg_i_16_n_0
    );
y_product_reg_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \angle0_reg_n_0_[3]\,
      I1 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_17_n_0
    );
y_product_reg_i_18: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FAEA0000"
    )
        port map (
      I0 => \angle0_reg_n_0_[3]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_18_n_0
    );
y_product_reg_i_19: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_19_n_0
    );
y_product_reg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"30BB308830CC30CC"
    )
        port map (
      I0 => y_product_reg_i_19_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_20_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_21_n_0,
      I5 => \angle0_reg_n_0_[6]\,
      O => y_product_reg_i_2_n_0
    );
y_product_reg_i_20: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFA800"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => y_product_reg_i_62_n_0,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[6]\,
      O => y_product_reg_i_20_n_0
    );
y_product_reg_i_21: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000200000"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_21_n_0
    );
y_product_reg_i_22: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8BBB8BBB8BBB888"
    )
        port map (
      I0 => y_product_reg_i_63_n_0,
      I1 => \angle0_reg_n_0_[7]\,
      I2 => y_product_reg_i_64_n_0,
      I3 => \angle0_reg_n_0_[6]\,
      I4 => y_product_reg_i_65_n_0,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_22_n_0
    );
y_product_reg_i_23: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022220828"
    )
        port map (
      I0 => \angle0_reg_n_0_[6]\,
      I1 => \angle0_reg_n_0_[5]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => y_product_reg_i_66_n_0,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[7]\,
      O => y_product_reg_i_23_n_0
    );
y_product_reg_i_24: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => y_product_reg_i_67_n_0,
      I1 => y_product_reg_i_68_n_0,
      I2 => \angle0_reg_n_0_[7]\,
      I3 => y_product_reg_i_64_n_0,
      I4 => \angle0_reg_n_0_[6]\,
      I5 => y_product_reg_i_69_n_0,
      O => y_product_reg_i_24_n_0
    );
y_product_reg_i_25: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000007804380"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[6]\,
      I4 => y_product_reg_i_66_n_0,
      I5 => \angle0_reg_n_0_[7]\,
      O => y_product_reg_i_25_n_0
    );
y_product_reg_i_26: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8B8BB88888888888"
    )
        port map (
      I0 => y_product_reg_i_70_n_0,
      I1 => \angle0_reg_n_0_[6]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => x_product_reg_i_61_n_0,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_26_n_0
    );
y_product_reg_i_27: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_71_n_0,
      I1 => y_product_reg_i_72_n_0,
      O => y_product_reg_i_27_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_28: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_73_n_0,
      I1 => y_product_reg_i_74_n_0,
      O => y_product_reg_i_28_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_29: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_75_n_0,
      I1 => y_product_reg_i_76_n_0,
      O => y_product_reg_i_29_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_3: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_22_n_0,
      I1 => y_product_reg_i_23_n_0,
      O => y_product_reg_i_3_n_0,
      S => \angle0_reg_n_0_[8]\
    );
y_product_reg_i_30: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_77_n_0,
      I1 => y_product_reg_i_78_n_0,
      O => y_product_reg_i_30_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_31: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_79_n_0,
      I1 => y_product_reg_i_80_n_0,
      O => y_product_reg_i_31_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_32: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_81_n_0,
      I1 => y_product_reg_i_82_n_0,
      O => y_product_reg_i_32_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_33: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_83_n_0,
      I1 => y_product_reg_i_84_n_0,
      O => y_product_reg_i_33_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_34: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_85_n_0,
      I1 => y_product_reg_i_86_n_0,
      O => y_product_reg_i_34_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_35: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_87_n_0,
      I1 => y_product_reg_i_88_n_0,
      O => y_product_reg_i_35_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_36: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_89_n_0,
      I1 => y_product_reg_i_90_n_0,
      O => y_product_reg_i_36_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_37: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_91_n_0,
      I1 => y_product_reg_i_92_n_0,
      O => y_product_reg_i_37_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_38: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_93_n_0,
      I1 => y_product_reg_i_94_n_0,
      O => y_product_reg_i_38_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_39: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_95_n_0,
      I1 => y_product_reg_i_96_n_0,
      O => y_product_reg_i_39_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_4: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_24_n_0,
      I1 => y_product_reg_i_25_n_0,
      O => y_product_reg_i_4_n_0,
      S => \angle0_reg_n_0_[8]\
    );
y_product_reg_i_40: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_97_n_0,
      I1 => y_product_reg_i_98_n_0,
      O => y_product_reg_i_40_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_41: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_99_n_0,
      I1 => y_product_reg_i_100_n_0,
      O => y_product_reg_i_41_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_42: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_101_n_0,
      I1 => y_product_reg_i_102_n_0,
      O => y_product_reg_i_42_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_43: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_103_n_0,
      I1 => y_product_reg_i_104_n_0,
      O => y_product_reg_i_43_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_44: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_105_n_0,
      I1 => y_product_reg_i_106_n_0,
      O => y_product_reg_i_44_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_45: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_107_n_0,
      I1 => y_product_reg_i_108_n_0,
      O => y_product_reg_i_45_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_46: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_109_n_0,
      I1 => y_product_reg_i_110_n_0,
      O => y_product_reg_i_46_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_47: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_111_n_0,
      I1 => y_product_reg_i_112_n_0,
      O => y_product_reg_i_47_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_48: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_113_n_0,
      I1 => y_product_reg_i_114_n_0,
      O => y_product_reg_i_48_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_49: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_115_n_0,
      I1 => y_product_reg_i_116_n_0,
      O => y_product_reg_i_49_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_26_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_27_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_28_n_0,
      O => y_product_reg_i_5_n_0
    );
y_product_reg_i_50: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_117_n_0,
      I1 => y_product_reg_i_118_n_0,
      O => y_product_reg_i_50_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_51: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_119_n_0,
      I1 => y_product_reg_i_120_n_0,
      O => y_product_reg_i_51_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_52: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_121_n_0,
      I1 => y_product_reg_i_122_n_0,
      O => y_product_reg_i_52_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_53: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_123_n_0,
      I1 => y_product_reg_i_124_n_0,
      O => y_product_reg_i_53_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_54: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_125_n_0,
      I1 => y_product_reg_i_126_n_0,
      O => y_product_reg_i_54_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_55: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_127_n_0,
      I1 => y_product_reg_i_128_n_0,
      O => y_product_reg_i_55_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_56: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_129_n_0,
      I1 => y_product_reg_i_130_n_0,
      O => y_product_reg_i_56_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_57: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_131_n_0,
      I1 => y_product_reg_i_132_n_0,
      O => y_product_reg_i_57_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_58: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_133_n_0,
      I1 => y_product_reg_i_134_n_0,
      O => y_product_reg_i_58_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_59: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_135_n_0,
      I1 => y_product_reg_i_136_n_0,
      O => y_product_reg_i_59_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_29_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_30_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_31_n_0,
      O => y_product_reg_i_6_n_0
    );
y_product_reg_i_60: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_137_n_0,
      I1 => y_product_reg_i_138_n_0,
      O => y_product_reg_i_60_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_61: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_139_n_0,
      I1 => y_product_reg_i_140_n_0,
      O => y_product_reg_i_61_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_62: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C8"
    )
        port map (
      I0 => \angle0_reg_n_0_[0]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_62_n_0
    );
y_product_reg_i_63: unisim.vcomponents.MUXF7
     port map (
      I0 => y_product_reg_i_141_n_0,
      I1 => y_product_reg_i_142_n_0,
      O => y_product_reg_i_63_n_0,
      S => \angle0_reg_n_0_[6]\
    );
y_product_reg_i_64: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFDFFFFFF"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_64_n_0
    );
y_product_reg_i_65: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \angle0_reg_n_0_[3]\,
      I1 => \angle0_reg_n_0_[2]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_65_n_0
    );
y_product_reg_i_66: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \angle0_reg_n_0_[2]\,
      I1 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_66_n_0
    );
y_product_reg_i_67: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444446434363"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_67_n_0
    );
y_product_reg_i_68: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00FF00E80A00FF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_68_n_0
    );
y_product_reg_i_69: unisim.vcomponents.LUT6
    generic map(
      INIT => X"98CCCCCCCCCCCCC4"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_69_n_0
    );
y_product_reg_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_32_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_33_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_34_n_0,
      O => y_product_reg_i_7_n_0
    );
y_product_reg_i_70: unisim.vcomponents.LUT6
    generic map(
      INIT => X"003F003F003F0F20"
    )
        port map (
      I0 => \angle0_reg_n_0_[0]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[5]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_70_n_0
    );
y_product_reg_i_71: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0057EF85FFFF0000"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_71_n_0
    );
y_product_reg_i_72: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4747474343787078"
    )
        port map (
      I0 => \angle0_reg_n_0_[4]\,
      I1 => \angle0_reg_n_0_[5]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_72_n_0
    );
y_product_reg_i_73: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AB77777760000008"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_73_n_0
    );
y_product_reg_i_74: unisim.vcomponents.LUT6
    generic map(
      INIT => X"57777737FFFFFFFF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_74_n_0
    );
y_product_reg_i_75: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8FA15EA00000000"
    )
        port map (
      I0 => \angle0_reg_n_0_[2]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[4]\,
      I5 => \angle0_reg_n_0_[5]\,
      O => y_product_reg_i_75_n_0
    );
y_product_reg_i_76: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5477002000005557"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_76_n_0
    );
y_product_reg_i_77: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FA8FB910467006E"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_77_n_0
    );
y_product_reg_i_78: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4A5F4F5D5DA028A0"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_78_n_0
    );
y_product_reg_i_79: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2F3F9777D8C86008"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_79_n_0
    );
y_product_reg_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_35_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_36_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_37_n_0,
      O => y_product_reg_i_8_n_0
    );
y_product_reg_i_80: unisim.vcomponents.LUT6
    generic map(
      INIT => X"57FFEFFFDF5A5A5A"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[0]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_80_n_0
    );
y_product_reg_i_81: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E6806822800A00AA"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[3]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[4]\,
      O => y_product_reg_i_81_n_0
    );
y_product_reg_i_82: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0100202054555753"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_82_n_0
    );
y_product_reg_i_83: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D673663E29C198C1"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_83_n_0
    );
y_product_reg_i_84: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9F7D9828E022E5D3"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[3]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_84_n_0
    );
y_product_reg_i_85: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4C4F03BFB3B0BCC0"
    )
        port map (
      I0 => \angle0_reg_n_0_[2]\,
      I1 => \angle0_reg_n_0_[5]\,
      I2 => \angle0_reg_n_0_[4]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_85_n_0
    );
y_product_reg_i_86: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FED657574F8FCFEE"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_86_n_0
    );
y_product_reg_i_87: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0B287C0882A8207F"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[1]\,
      I2 => \angle0_reg_n_0_[0]\,
      I3 => \angle0_reg_n_0_[4]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_87_n_0
    );
y_product_reg_i_88: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4445555111002226"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_88_n_0
    );
y_product_reg_i_89: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A55AE09758A759A6"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_89_n_0
    );
y_product_reg_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => y_product_reg_i_38_n_0,
      I1 => \angle0_reg_n_0_[8]\,
      I2 => y_product_reg_i_39_n_0,
      I3 => \angle0_reg_n_0_[7]\,
      I4 => y_product_reg_i_40_n_0,
      O => y_product_reg_i_9_n_0
    );
y_product_reg_i_90: unisim.vcomponents.LUT6
    generic map(
      INIT => X"20E5DF71798280A6"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_90_n_0
    );
y_product_reg_i_91: unisim.vcomponents.LUT6
    generic map(
      INIT => X"86EE5991119AEE6E"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[2]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[3]\,
      I5 => \angle0_reg_n_0_[0]\,
      O => y_product_reg_i_91_n_0
    );
y_product_reg_i_92: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ECF6C4364D76CFCF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_92_n_0
    );
y_product_reg_i_93: unisim.vcomponents.LUT6
    generic map(
      INIT => X"40C22E84E189FB29"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[1]\,
      I3 => \angle0_reg_n_0_[2]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[3]\,
      O => y_product_reg_i_93_n_0
    );
y_product_reg_i_94: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5252525250054105"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_94_n_0
    );
y_product_reg_i_95: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F8E81616AF271786"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_95_n_0
    );
y_product_reg_i_96: unisim.vcomponents.LUT6
    generic map(
      INIT => X"109A3A707827C3AF"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[1]\,
      I4 => \angle0_reg_n_0_[0]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_96_n_0
    );
y_product_reg_i_97: unisim.vcomponents.LUT6
    generic map(
      INIT => X"718DAE268706A61E"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[2]\,
      I5 => \angle0_reg_n_0_[1]\,
      O => y_product_reg_i_97_n_0
    );
y_product_reg_i_98: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7DDE676CD530EA53"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_98_n_0
    );
y_product_reg_i_99: unisim.vcomponents.LUT6
    generic map(
      INIT => X"67488D450AE322F9"
    )
        port map (
      I0 => \angle0_reg_n_0_[5]\,
      I1 => \angle0_reg_n_0_[4]\,
      I2 => \angle0_reg_n_0_[3]\,
      I3 => \angle0_reg_n_0_[0]\,
      I4 => \angle0_reg_n_0_[1]\,
      I5 => \angle0_reg_n_0_[2]\,
      O => y_product_reg_i_99_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity lidar_system_lidar_accel_0_0 is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    command_word : in STD_LOGIC_VECTOR ( 31 downto 0 );
    xy_word : out STD_LOGIC_VECTOR ( 31 downto 0 );
    status_word : out STD_LOGIC_VECTOR ( 31 downto 0 );
    obstacle_led : out STD_LOGIC;
    guidance_leds : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of lidar_system_lidar_accel_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of lidar_system_lidar_accel_0_0 : entity is "lidar_system_lidar_accel_0_0,lidar_accel,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of lidar_system_lidar_accel_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of lidar_system_lidar_accel_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of lidar_system_lidar_accel_0_0 : entity is "lidar_accel,Vivado 2023.1";
end lidar_system_lidar_accel_0_0;

architecture STRUCTURE of lidar_system_lidar_accel_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^guidance_leds\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^status_word\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN lidar_system_ps_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  guidance_leds(2 downto 0) <= \^guidance_leds\(2 downto 0);
  status_word(31 downto 26) <= \^status_word\(31 downto 26);
  status_word(25) <= \<const0>\;
  status_word(24) <= \<const0>\;
  status_word(23) <= \<const1>\;
  status_word(22) <= \<const0>\;
  status_word(21) <= \<const1>\;
  status_word(20) <= \<const0>\;
  status_word(19) <= \<const0>\;
  status_word(18) <= \<const0>\;
  status_word(17) <= \<const1>\;
  status_word(16) <= \<const0>\;
  status_word(15) <= \<const0>\;
  status_word(14) <= \<const0>\;
  status_word(13) <= \<const0>\;
  status_word(12) <= \<const0>\;
  status_word(11) <= \<const0>\;
  status_word(10) <= \<const0>\;
  status_word(9) <= \<const0>\;
  status_word(8) <= \<const0>\;
  status_word(7 downto 6) <= \^status_word\(7 downto 6);
  status_word(5) <= \<const1>\;
  status_word(4 downto 2) <= \^guidance_leds\(2 downto 0);
  status_word(1 downto 0) <= \^status_word\(1 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.lidar_system_lidar_accel_0_0_lidar_accel
     port map (
      clk => clk,
      command_word(28 downto 25) => command_word(31 downto 28),
      command_word(24 downto 0) => command_word(24 downto 0),
      obstacle_led => obstacle_led,
      reset_n => reset_n,
      scan_active_reg_0 => \^status_word\(26),
      status_word(11 downto 7) => \^status_word\(31 downto 27),
      status_word(6 downto 5) => \^status_word\(7 downto 6),
      status_word(4 downto 2) => \^guidance_leds\(2 downto 0),
      status_word(1 downto 0) => \^status_word\(1 downto 0),
      xy_word(31 downto 0) => xy_word(31 downto 0)
    );
end STRUCTURE;
