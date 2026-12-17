// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 04:57:22 2026
// Host        : DESKTOP-4CN77FB running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Admin/ECE520_LiDAR/build/vivado/lidar_advanced.gen/sources_1/bd/lidar_system/ip/lidar_system_lidar_accel_0_0/lidar_system_lidar_accel_0_0_sim_netlist.v
// Design      : lidar_system_lidar_accel_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "lidar_system_lidar_accel_0_0,lidar_accel,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "lidar_accel,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module lidar_system_lidar_accel_0_0
   (clk,
    reset_n,
    command_word,
    xy_word,
    status_word,
    obstacle_led,
    guidance_leds);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN lidar_system_ps_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input [31:0]command_word;
  output [31:0]xy_word;
  output [31:0]status_word;
  output obstacle_led;
  output [2:0]guidance_leds;

  wire \<const0> ;
  wire \<const1> ;
  wire clk;
  wire [31:0]command_word;
  wire [2:0]guidance_leds;
  wire obstacle_led;
  wire reset_n;
  wire [31:0]\^status_word ;
  wire [31:0]xy_word;

  assign status_word[31:26] = \^status_word [31:26];
  assign status_word[25] = \<const0> ;
  assign status_word[24] = \<const0> ;
  assign status_word[23] = \<const1> ;
  assign status_word[22] = \<const0> ;
  assign status_word[21] = \<const1> ;
  assign status_word[20] = \<const0> ;
  assign status_word[19] = \<const0> ;
  assign status_word[18] = \<const0> ;
  assign status_word[17] = \<const1> ;
  assign status_word[16] = \<const0> ;
  assign status_word[15] = \<const0> ;
  assign status_word[14] = \<const0> ;
  assign status_word[13] = \<const0> ;
  assign status_word[12] = \<const0> ;
  assign status_word[11] = \<const0> ;
  assign status_word[10] = \<const0> ;
  assign status_word[9] = \<const0> ;
  assign status_word[8] = \<const0> ;
  assign status_word[7:6] = \^status_word [7:6];
  assign status_word[5] = \<const1> ;
  assign status_word[4:2] = guidance_leds;
  assign status_word[1:0] = \^status_word [1:0];
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  lidar_system_lidar_accel_0_0_lidar_accel inst
       (.clk(clk),
        .command_word({command_word[31:28],command_word[24:0]}),
        .obstacle_led(obstacle_led),
        .reset_n(reset_n),
        .scan_active_reg_0(\^status_word [26]),
        .status_word({\^status_word [31:27],\^status_word [7:6],guidance_leds,\^status_word [1:0]}),
        .xy_word(xy_word));
endmodule

(* ORIG_REF_NAME = "lidar_accel" *) 
module lidar_system_lidar_accel_0_0_lidar_accel
   (scan_active_reg_0,
    status_word,
    xy_word,
    obstacle_led,
    clk,
    command_word,
    reset_n);
  output scan_active_reg_0;
  output [11:0]status_word;
  output [31:0]xy_word;
  output obstacle_led;
  input clk;
  input [28:0]command_word;
  input reset_n;

  wire [15:0]RESIZE;
  wire [15:0]RESIZE0_in;
  wire ack_i_1_n_0;
  wire angle0;
  wire angle01;
  wire \angle0_reg_n_0_[0] ;
  wire \angle0_reg_n_0_[1] ;
  wire \angle0_reg_n_0_[2] ;
  wire \angle0_reg_n_0_[3] ;
  wire \angle0_reg_n_0_[4] ;
  wire \angle0_reg_n_0_[5] ;
  wire \angle0_reg_n_0_[6] ;
  wire \angle0_reg_n_0_[7] ;
  wire \angle0_reg_n_0_[8] ;
  wire [31:0]blocked_cycles_reg;
  wire \blocked_cycles_reg[0]_i_8_n_0 ;
  wire \blocked_cycles_reg[0]_i_8_n_1 ;
  wire \blocked_cycles_reg[0]_i_8_n_2 ;
  wire \blocked_cycles_reg[0]_i_8_n_3 ;
  wire \blocked_cycles_reg[0]_i_8_n_4 ;
  wire \blocked_cycles_reg[0]_i_8_n_5 ;
  wire \blocked_cycles_reg[0]_i_8_n_6 ;
  wire \blocked_cycles_reg[0]_i_8_n_7 ;
  wire \blocked_cycles_reg[12]_i_6_n_0 ;
  wire \blocked_cycles_reg[12]_i_6_n_1 ;
  wire \blocked_cycles_reg[12]_i_6_n_2 ;
  wire \blocked_cycles_reg[12]_i_6_n_3 ;
  wire \blocked_cycles_reg[12]_i_6_n_4 ;
  wire \blocked_cycles_reg[12]_i_6_n_5 ;
  wire \blocked_cycles_reg[12]_i_6_n_6 ;
  wire \blocked_cycles_reg[12]_i_6_n_7 ;
  wire \blocked_cycles_reg[16]_i_6_n_0 ;
  wire \blocked_cycles_reg[16]_i_6_n_1 ;
  wire \blocked_cycles_reg[16]_i_6_n_2 ;
  wire \blocked_cycles_reg[16]_i_6_n_3 ;
  wire \blocked_cycles_reg[16]_i_6_n_4 ;
  wire \blocked_cycles_reg[16]_i_6_n_5 ;
  wire \blocked_cycles_reg[16]_i_6_n_6 ;
  wire \blocked_cycles_reg[16]_i_6_n_7 ;
  wire \blocked_cycles_reg[20]_i_6_n_0 ;
  wire \blocked_cycles_reg[20]_i_6_n_1 ;
  wire \blocked_cycles_reg[20]_i_6_n_2 ;
  wire \blocked_cycles_reg[20]_i_6_n_3 ;
  wire \blocked_cycles_reg[20]_i_6_n_4 ;
  wire \blocked_cycles_reg[20]_i_6_n_5 ;
  wire \blocked_cycles_reg[20]_i_6_n_6 ;
  wire \blocked_cycles_reg[20]_i_6_n_7 ;
  wire \blocked_cycles_reg[24]_i_6_n_0 ;
  wire \blocked_cycles_reg[24]_i_6_n_1 ;
  wire \blocked_cycles_reg[24]_i_6_n_2 ;
  wire \blocked_cycles_reg[24]_i_6_n_3 ;
  wire \blocked_cycles_reg[24]_i_6_n_4 ;
  wire \blocked_cycles_reg[24]_i_6_n_5 ;
  wire \blocked_cycles_reg[24]_i_6_n_6 ;
  wire \blocked_cycles_reg[24]_i_6_n_7 ;
  wire \blocked_cycles_reg[28]_i_6_n_2 ;
  wire \blocked_cycles_reg[28]_i_6_n_3 ;
  wire \blocked_cycles_reg[28]_i_6_n_5 ;
  wire \blocked_cycles_reg[28]_i_6_n_6 ;
  wire \blocked_cycles_reg[28]_i_6_n_7 ;
  wire \blocked_cycles_reg[4]_i_6_n_0 ;
  wire \blocked_cycles_reg[4]_i_6_n_1 ;
  wire \blocked_cycles_reg[4]_i_6_n_2 ;
  wire \blocked_cycles_reg[4]_i_6_n_3 ;
  wire \blocked_cycles_reg[4]_i_6_n_4 ;
  wire \blocked_cycles_reg[4]_i_6_n_5 ;
  wire \blocked_cycles_reg[4]_i_6_n_6 ;
  wire \blocked_cycles_reg[4]_i_6_n_7 ;
  wire \blocked_cycles_reg[8]_i_6_n_0 ;
  wire \blocked_cycles_reg[8]_i_6_n_1 ;
  wire \blocked_cycles_reg[8]_i_6_n_2 ;
  wire \blocked_cycles_reg[8]_i_6_n_3 ;
  wire \blocked_cycles_reg[8]_i_6_n_4 ;
  wire \blocked_cycles_reg[8]_i_6_n_5 ;
  wire \blocked_cycles_reg[8]_i_6_n_6 ;
  wire \blocked_cycles_reg[8]_i_6_n_7 ;
  wire clear;
  wire clk;
  wire coeff1;
  wire command_error114_out;
  wire command_error_i_2_n_0;
  wire command_error_i_5_n_0;
  wire command_error_i_6_n_0;
  wire [28:0]command_word;
  wire [20:0]data5;
  wire in_available;
  wire in_read;
  wire input_fifo_n_31;
  wire input_fifo_n_33;
  wire input_fifo_n_35;
  wire input_fifo_n_40;
  wire input_fifo_n_41;
  wire input_fifo_n_42;
  wire input_peak;
  wire [4:0]input_used;
  wire [15:0]\meta0_reg[distance_mm] ;
  wire \meta0_reg[in_range]__0 ;
  wire [1:0]\meta0_reg[sector] ;
  wire [15:0]\meta1_reg[distance_mm] ;
  wire \meta1_reg[in_range]__0 ;
  wire [1:0]\meta1_reg[sector] ;
  wire \meta2[in_range] ;
  wire [15:0]\meta2_reg[distance_mm] ;
  wire \meta2_reg[in_range]__0 ;
  wire \meta2_reg[sector_n_0_][0] ;
  wire \meta2_reg[sector_n_0_][1] ;
  wire [15:0]\min_distance[0]__0 ;
  wire \min_distance[2][15]_i_10_n_0 ;
  wire \min_distance[2][15]_i_11_n_0 ;
  wire \min_distance[2][15]_i_12_n_0 ;
  wire \min_distance[2][15]_i_13_n_0 ;
  wire \min_distance[2][15]_i_14_n_0 ;
  wire \min_distance[2][15]_i_15_n_0 ;
  wire \min_distance[2][15]_i_16_n_0 ;
  wire \min_distance[2][15]_i_17_n_0 ;
  wire \min_distance[2][15]_i_18_n_0 ;
  wire \min_distance[2][15]_i_19_n_0 ;
  wire \min_distance[2][15]_i_20_n_0 ;
  wire \min_distance[2][15]_i_21_n_0 ;
  wire \min_distance[2][15]_i_22_n_0 ;
  wire \min_distance[2][15]_i_7_n_0 ;
  wire \min_distance[2][15]_i_8_n_0 ;
  wire \min_distance[2][15]_i_9_n_0 ;
  wire [15:0]\min_distance[3]_1 ;
  wire \min_distance_reg[2][15]_i_5_n_0 ;
  wire \min_distance_reg[2][15]_i_5_n_1 ;
  wire \min_distance_reg[2][15]_i_5_n_2 ;
  wire \min_distance_reg[2][15]_i_5_n_3 ;
  wire \min_distance_reg[2][15]_i_6_n_0 ;
  wire \min_distance_reg[2][15]_i_6_n_1 ;
  wire \min_distance_reg[2][15]_i_6_n_2 ;
  wire \min_distance_reg[2][15]_i_6_n_3 ;
  wire [15:0]\min_distance_reg[3]_0 ;
  wire obstacle_led;
  wire obstacle_led_i_10_n_0;
  wire obstacle_led_i_11_n_0;
  wire obstacle_led_i_12_n_0;
  wire obstacle_led_i_13_n_0;
  wire obstacle_led_i_14_n_0;
  wire obstacle_led_i_15_n_0;
  wire obstacle_led_i_16_n_0;
  wire obstacle_led_i_17_n_0;
  wire obstacle_led_i_18_n_0;
  wire obstacle_led_i_19_n_0;
  wire obstacle_led_i_20_n_0;
  wire obstacle_led_i_21_n_0;
  wire obstacle_led_i_2_n_0;
  wire obstacle_led_i_6_n_0;
  wire obstacle_led_i_7_n_0;
  wire obstacle_led_i_8_n_0;
  wire obstacle_led_i_9_n_0;
  wire obstacle_led_reg_i_4_n_0;
  wire obstacle_led_reg_i_4_n_1;
  wire obstacle_led_reg_i_4_n_2;
  wire obstacle_led_reg_i_4_n_3;
  wire obstacle_led_reg_i_5_n_0;
  wire obstacle_led_reg_i_5_n_1;
  wire obstacle_led_reg_i_5_n_2;
  wire obstacle_led_reg_i_5_n_3;
  wire output_fifo_n_0;
  wire output_fifo_n_100;
  wire output_fifo_n_101;
  wire output_fifo_n_102;
  wire output_fifo_n_103;
  wire output_fifo_n_104;
  wire output_fifo_n_105;
  wire output_fifo_n_106;
  wire output_fifo_n_107;
  wire output_fifo_n_108;
  wire output_fifo_n_109;
  wire output_fifo_n_110;
  wire output_fifo_n_111;
  wire output_fifo_n_112;
  wire output_fifo_n_113;
  wire output_fifo_n_114;
  wire output_fifo_n_115;
  wire output_fifo_n_116;
  wire output_fifo_n_117;
  wire output_fifo_n_118;
  wire output_fifo_n_119;
  wire output_fifo_n_120;
  wire output_fifo_n_121;
  wire output_fifo_n_122;
  wire output_fifo_n_123;
  wire output_fifo_n_124;
  wire output_fifo_n_125;
  wire output_fifo_n_126;
  wire output_fifo_n_127;
  wire output_fifo_n_128;
  wire output_fifo_n_129;
  wire output_fifo_n_130;
  wire output_fifo_n_131;
  wire output_fifo_n_132;
  wire output_fifo_n_133;
  wire output_fifo_n_134;
  wire output_fifo_n_135;
  wire output_fifo_n_136;
  wire output_fifo_n_137;
  wire output_fifo_n_138;
  wire output_fifo_n_139;
  wire output_fifo_n_140;
  wire output_fifo_n_141;
  wire output_fifo_n_142;
  wire output_fifo_n_143;
  wire output_fifo_n_144;
  wire output_fifo_n_145;
  wire output_fifo_n_146;
  wire output_fifo_n_147;
  wire output_fifo_n_148;
  wire output_fifo_n_149;
  wire output_fifo_n_150;
  wire output_fifo_n_151;
  wire output_fifo_n_152;
  wire output_fifo_n_153;
  wire output_fifo_n_154;
  wire output_fifo_n_155;
  wire output_fifo_n_156;
  wire output_fifo_n_157;
  wire output_fifo_n_158;
  wire output_fifo_n_159;
  wire output_fifo_n_160;
  wire output_fifo_n_161;
  wire output_fifo_n_162;
  wire output_fifo_n_163;
  wire output_fifo_n_164;
  wire output_fifo_n_165;
  wire output_fifo_n_166;
  wire output_fifo_n_167;
  wire output_fifo_n_168;
  wire output_fifo_n_169;
  wire output_fifo_n_170;
  wire output_fifo_n_171;
  wire output_fifo_n_172;
  wire output_fifo_n_173;
  wire output_fifo_n_174;
  wire output_fifo_n_175;
  wire output_fifo_n_176;
  wire output_fifo_n_177;
  wire output_fifo_n_178;
  wire output_fifo_n_179;
  wire output_fifo_n_180;
  wire output_fifo_n_25;
  wire output_fifo_n_26;
  wire output_fifo_n_27;
  wire output_fifo_n_28;
  wire output_fifo_n_29;
  wire output_fifo_n_3;
  wire output_fifo_n_30;
  wire output_fifo_n_31;
  wire output_fifo_n_32;
  wire output_fifo_n_33;
  wire output_fifo_n_34;
  wire output_fifo_n_37;
  wire output_fifo_n_38;
  wire output_fifo_n_4;
  wire output_fifo_n_5;
  wire output_fifo_n_6;
  wire output_fifo_n_7;
  wire output_fifo_n_74;
  wire output_fifo_n_75;
  wire output_fifo_n_92;
  wire output_fifo_n_93;
  wire output_fifo_n_94;
  wire output_fifo_n_95;
  wire output_fifo_n_96;
  wire output_fifo_n_97;
  wire output_fifo_n_98;
  wire output_fifo_n_99;
  wire [4:4]output_used;
  wire [31:0]p_1_in;
  wire [15:0]p_2_in;
  wire [15:0]p_2_in__0;
  wire [31:0]p_3_in;
  wire pending;
  wire [15:1]plusOp;
  wire [15:0]rejected_count_reg;
  wire \rejected_count_reg[0]_i_8_n_0 ;
  wire \rejected_count_reg[0]_i_8_n_1 ;
  wire \rejected_count_reg[0]_i_8_n_2 ;
  wire \rejected_count_reg[0]_i_8_n_3 ;
  wire \rejected_count_reg[0]_i_8_n_4 ;
  wire \rejected_count_reg[0]_i_8_n_5 ;
  wire \rejected_count_reg[0]_i_8_n_6 ;
  wire \rejected_count_reg[0]_i_8_n_7 ;
  wire \rejected_count_reg[12]_i_6_n_2 ;
  wire \rejected_count_reg[12]_i_6_n_3 ;
  wire \rejected_count_reg[12]_i_6_n_5 ;
  wire \rejected_count_reg[12]_i_6_n_6 ;
  wire \rejected_count_reg[12]_i_6_n_7 ;
  wire \rejected_count_reg[4]_i_6_n_0 ;
  wire \rejected_count_reg[4]_i_6_n_1 ;
  wire \rejected_count_reg[4]_i_6_n_2 ;
  wire \rejected_count_reg[4]_i_6_n_3 ;
  wire \rejected_count_reg[4]_i_6_n_4 ;
  wire \rejected_count_reg[4]_i_6_n_5 ;
  wire \rejected_count_reg[4]_i_6_n_6 ;
  wire \rejected_count_reg[4]_i_6_n_7 ;
  wire \rejected_count_reg[8]_i_6_n_0 ;
  wire \rejected_count_reg[8]_i_6_n_1 ;
  wire \rejected_count_reg[8]_i_6_n_2 ;
  wire \rejected_count_reg[8]_i_6_n_3 ;
  wire \rejected_count_reg[8]_i_6_n_4 ;
  wire \rejected_count_reg[8]_i_6_n_5 ;
  wire \rejected_count_reg[8]_i_6_n_6 ;
  wire \rejected_count_reg[8]_i_6_n_7 ;
  wire reset_n;
  wire [24:0]sample_word;
  wire scan_active_reg_0;
  wire scan_complete;
  wire stage0_valid;
  wire stage1_valid;
  wire stage2_valid;
  wire [11:0]status_word;
  wire steering_n_5;
  wire steering_n_6;
  wire steering_n_7;
  wire threshold_mm;
  wire \threshold_mm[15]_i_10_n_0 ;
  wire \threshold_mm[15]_i_11_n_0 ;
  wire \threshold_mm[15]_i_4_n_0 ;
  wire \threshold_mm[15]_i_5_n_0 ;
  wire \threshold_mm[15]_i_6_n_0 ;
  wire \threshold_mm[15]_i_7_n_0 ;
  wire \threshold_mm[15]_i_8_n_0 ;
  wire \threshold_mm[15]_i_9_n_0 ;
  wire \threshold_mm_reg_n_0_[0] ;
  wire \threshold_mm_reg_n_0_[10] ;
  wire \threshold_mm_reg_n_0_[11] ;
  wire \threshold_mm_reg_n_0_[12] ;
  wire \threshold_mm_reg_n_0_[13] ;
  wire \threshold_mm_reg_n_0_[14] ;
  wire \threshold_mm_reg_n_0_[15] ;
  wire \threshold_mm_reg_n_0_[1] ;
  wire \threshold_mm_reg_n_0_[2] ;
  wire \threshold_mm_reg_n_0_[3] ;
  wire \threshold_mm_reg_n_0_[4] ;
  wire \threshold_mm_reg_n_0_[5] ;
  wire \threshold_mm_reg_n_0_[6] ;
  wire \threshold_mm_reg_n_0_[7] ;
  wire \threshold_mm_reg_n_0_[8] ;
  wire \threshold_mm_reg_n_0_[9] ;
  wire [15:0]valid_count__0;
  wire \valid_count_reg[12]_i_2_n_0 ;
  wire \valid_count_reg[12]_i_2_n_1 ;
  wire \valid_count_reg[12]_i_2_n_2 ;
  wire \valid_count_reg[12]_i_2_n_3 ;
  wire \valid_count_reg[15]_i_3_n_2 ;
  wire \valid_count_reg[15]_i_3_n_3 ;
  wire \valid_count_reg[4]_i_2_n_0 ;
  wire \valid_count_reg[4]_i_2_n_1 ;
  wire \valid_count_reg[4]_i_2_n_2 ;
  wire \valid_count_reg[4]_i_2_n_3 ;
  wire \valid_count_reg[8]_i_2_n_0 ;
  wire \valid_count_reg[8]_i_2_n_1 ;
  wire \valid_count_reg[8]_i_2_n_2 ;
  wire \valid_count_reg[8]_i_2_n_3 ;
  wire [31:0]work_cycles_reg;
  wire \work_cycles_reg[0]_i_9_n_0 ;
  wire \work_cycles_reg[0]_i_9_n_1 ;
  wire \work_cycles_reg[0]_i_9_n_2 ;
  wire \work_cycles_reg[0]_i_9_n_3 ;
  wire \work_cycles_reg[0]_i_9_n_4 ;
  wire \work_cycles_reg[0]_i_9_n_5 ;
  wire \work_cycles_reg[0]_i_9_n_6 ;
  wire \work_cycles_reg[0]_i_9_n_7 ;
  wire \work_cycles_reg[12]_i_6_n_0 ;
  wire \work_cycles_reg[12]_i_6_n_1 ;
  wire \work_cycles_reg[12]_i_6_n_2 ;
  wire \work_cycles_reg[12]_i_6_n_3 ;
  wire \work_cycles_reg[12]_i_6_n_4 ;
  wire \work_cycles_reg[12]_i_6_n_5 ;
  wire \work_cycles_reg[12]_i_6_n_6 ;
  wire \work_cycles_reg[12]_i_6_n_7 ;
  wire \work_cycles_reg[16]_i_6_n_0 ;
  wire \work_cycles_reg[16]_i_6_n_1 ;
  wire \work_cycles_reg[16]_i_6_n_2 ;
  wire \work_cycles_reg[16]_i_6_n_3 ;
  wire \work_cycles_reg[16]_i_6_n_4 ;
  wire \work_cycles_reg[16]_i_6_n_5 ;
  wire \work_cycles_reg[16]_i_6_n_6 ;
  wire \work_cycles_reg[16]_i_6_n_7 ;
  wire \work_cycles_reg[20]_i_6_n_0 ;
  wire \work_cycles_reg[20]_i_6_n_1 ;
  wire \work_cycles_reg[20]_i_6_n_2 ;
  wire \work_cycles_reg[20]_i_6_n_3 ;
  wire \work_cycles_reg[20]_i_6_n_4 ;
  wire \work_cycles_reg[20]_i_6_n_5 ;
  wire \work_cycles_reg[20]_i_6_n_6 ;
  wire \work_cycles_reg[20]_i_6_n_7 ;
  wire \work_cycles_reg[24]_i_6_n_0 ;
  wire \work_cycles_reg[24]_i_6_n_1 ;
  wire \work_cycles_reg[24]_i_6_n_2 ;
  wire \work_cycles_reg[24]_i_6_n_3 ;
  wire \work_cycles_reg[24]_i_6_n_4 ;
  wire \work_cycles_reg[24]_i_6_n_5 ;
  wire \work_cycles_reg[24]_i_6_n_6 ;
  wire \work_cycles_reg[24]_i_6_n_7 ;
  wire \work_cycles_reg[28]_i_6_n_2 ;
  wire \work_cycles_reg[28]_i_6_n_3 ;
  wire \work_cycles_reg[28]_i_6_n_5 ;
  wire \work_cycles_reg[28]_i_6_n_6 ;
  wire \work_cycles_reg[28]_i_6_n_7 ;
  wire \work_cycles_reg[4]_i_6_n_0 ;
  wire \work_cycles_reg[4]_i_6_n_1 ;
  wire \work_cycles_reg[4]_i_6_n_2 ;
  wire \work_cycles_reg[4]_i_6_n_3 ;
  wire \work_cycles_reg[4]_i_6_n_4 ;
  wire \work_cycles_reg[4]_i_6_n_5 ;
  wire \work_cycles_reg[4]_i_6_n_6 ;
  wire \work_cycles_reg[4]_i_6_n_7 ;
  wire \work_cycles_reg[8]_i_6_n_0 ;
  wire \work_cycles_reg[8]_i_6_n_1 ;
  wire \work_cycles_reg[8]_i_6_n_2 ;
  wire \work_cycles_reg[8]_i_6_n_3 ;
  wire \work_cycles_reg[8]_i_6_n_4 ;
  wire \work_cycles_reg[8]_i_6_n_5 ;
  wire \work_cycles_reg[8]_i_6_n_6 ;
  wire \work_cycles_reg[8]_i_6_n_7 ;
  wire x_product_reg_i_100_n_0;
  wire x_product_reg_i_101_n_0;
  wire x_product_reg_i_102_n_0;
  wire x_product_reg_i_103_n_0;
  wire x_product_reg_i_104_n_0;
  wire x_product_reg_i_105_n_0;
  wire x_product_reg_i_106_n_0;
  wire x_product_reg_i_107_n_0;
  wire x_product_reg_i_108_n_0;
  wire x_product_reg_i_109_n_0;
  wire x_product_reg_i_10_n_0;
  wire x_product_reg_i_110_n_0;
  wire x_product_reg_i_111_n_0;
  wire x_product_reg_i_112_n_0;
  wire x_product_reg_i_113_n_0;
  wire x_product_reg_i_114_n_0;
  wire x_product_reg_i_115_n_0;
  wire x_product_reg_i_116_n_0;
  wire x_product_reg_i_117_n_0;
  wire x_product_reg_i_118_n_0;
  wire x_product_reg_i_119_n_0;
  wire x_product_reg_i_11_n_0;
  wire x_product_reg_i_120_n_0;
  wire x_product_reg_i_121_n_0;
  wire x_product_reg_i_122_n_0;
  wire x_product_reg_i_123_n_0;
  wire x_product_reg_i_124_n_0;
  wire x_product_reg_i_125_n_0;
  wire x_product_reg_i_126_n_0;
  wire x_product_reg_i_127_n_0;
  wire x_product_reg_i_128_n_0;
  wire x_product_reg_i_129_n_0;
  wire x_product_reg_i_12_n_0;
  wire x_product_reg_i_130_n_0;
  wire x_product_reg_i_131_n_0;
  wire x_product_reg_i_132_n_0;
  wire x_product_reg_i_133_n_0;
  wire x_product_reg_i_134_n_0;
  wire x_product_reg_i_135_n_0;
  wire x_product_reg_i_136_n_0;
  wire x_product_reg_i_137_n_0;
  wire x_product_reg_i_138_n_0;
  wire x_product_reg_i_139_n_0;
  wire x_product_reg_i_13_n_0;
  wire x_product_reg_i_140_n_0;
  wire x_product_reg_i_14_n_0;
  wire x_product_reg_i_15_n_0;
  wire x_product_reg_i_16_n_0;
  wire x_product_reg_i_17_n_0;
  wire x_product_reg_i_18_n_0;
  wire x_product_reg_i_19_n_0;
  wire x_product_reg_i_1_n_0;
  wire x_product_reg_i_20_n_0;
  wire x_product_reg_i_21_n_0;
  wire x_product_reg_i_22_n_0;
  wire x_product_reg_i_23_n_0;
  wire x_product_reg_i_24_n_0;
  wire x_product_reg_i_25_n_0;
  wire x_product_reg_i_26_n_0;
  wire x_product_reg_i_27_n_0;
  wire x_product_reg_i_28_n_0;
  wire x_product_reg_i_29_n_0;
  wire x_product_reg_i_2_n_0;
  wire x_product_reg_i_30_n_0;
  wire x_product_reg_i_31_n_0;
  wire x_product_reg_i_32_n_0;
  wire x_product_reg_i_33_n_0;
  wire x_product_reg_i_34_n_0;
  wire x_product_reg_i_35_n_0;
  wire x_product_reg_i_36_n_0;
  wire x_product_reg_i_37_n_0;
  wire x_product_reg_i_38_n_0;
  wire x_product_reg_i_39_n_0;
  wire x_product_reg_i_3_n_0;
  wire x_product_reg_i_40_n_0;
  wire x_product_reg_i_41_n_0;
  wire x_product_reg_i_42_n_0;
  wire x_product_reg_i_43_n_0;
  wire x_product_reg_i_44_n_0;
  wire x_product_reg_i_45_n_0;
  wire x_product_reg_i_46_n_0;
  wire x_product_reg_i_47_n_0;
  wire x_product_reg_i_48_n_0;
  wire x_product_reg_i_49_n_0;
  wire x_product_reg_i_4_n_0;
  wire x_product_reg_i_50_n_0;
  wire x_product_reg_i_51_n_0;
  wire x_product_reg_i_52_n_0;
  wire x_product_reg_i_53_n_0;
  wire x_product_reg_i_54_n_0;
  wire x_product_reg_i_55_n_0;
  wire x_product_reg_i_56_n_0;
  wire x_product_reg_i_57_n_0;
  wire x_product_reg_i_58_n_0;
  wire x_product_reg_i_59_n_0;
  wire x_product_reg_i_5_n_0;
  wire x_product_reg_i_60_n_0;
  wire x_product_reg_i_61_n_0;
  wire x_product_reg_i_62_n_0;
  wire x_product_reg_i_63_n_0;
  wire x_product_reg_i_64_n_0;
  wire x_product_reg_i_65_n_0;
  wire x_product_reg_i_66_n_0;
  wire x_product_reg_i_67_n_0;
  wire x_product_reg_i_68_n_0;
  wire x_product_reg_i_69_n_0;
  wire x_product_reg_i_6_n_0;
  wire x_product_reg_i_70_n_0;
  wire x_product_reg_i_71_n_0;
  wire x_product_reg_i_72_n_0;
  wire x_product_reg_i_73_n_0;
  wire x_product_reg_i_74_n_0;
  wire x_product_reg_i_75_n_0;
  wire x_product_reg_i_76_n_0;
  wire x_product_reg_i_77_n_0;
  wire x_product_reg_i_78_n_0;
  wire x_product_reg_i_79_n_0;
  wire x_product_reg_i_7_n_0;
  wire x_product_reg_i_80_n_0;
  wire x_product_reg_i_81_n_0;
  wire x_product_reg_i_82_n_0;
  wire x_product_reg_i_83_n_0;
  wire x_product_reg_i_84_n_0;
  wire x_product_reg_i_85_n_0;
  wire x_product_reg_i_86_n_0;
  wire x_product_reg_i_87_n_0;
  wire x_product_reg_i_88_n_0;
  wire x_product_reg_i_89_n_0;
  wire x_product_reg_i_8_n_0;
  wire x_product_reg_i_90_n_0;
  wire x_product_reg_i_91_n_0;
  wire x_product_reg_i_92_n_0;
  wire x_product_reg_i_93_n_0;
  wire x_product_reg_i_94_n_0;
  wire x_product_reg_i_95_n_0;
  wire x_product_reg_i_96_n_0;
  wire x_product_reg_i_97_n_0;
  wire x_product_reg_i_98_n_0;
  wire x_product_reg_i_99_n_0;
  wire x_product_reg_i_9_n_0;
  wire x_product_reg_n_100;
  wire x_product_reg_n_101;
  wire x_product_reg_n_102;
  wire x_product_reg_n_103;
  wire x_product_reg_n_104;
  wire x_product_reg_n_105;
  wire x_product_reg_n_74;
  wire x_product_reg_n_75;
  wire x_product_reg_n_76;
  wire x_product_reg_n_92;
  wire x_product_reg_n_93;
  wire x_product_reg_n_94;
  wire x_product_reg_n_95;
  wire x_product_reg_n_96;
  wire x_product_reg_n_97;
  wire x_product_reg_n_98;
  wire x_product_reg_n_99;
  wire [31:0]xy_word;
  wire \xy_word[0]_i_2_n_0 ;
  wire \xy_word[0]_i_3_n_0 ;
  wire \xy_word[10]_i_2_n_0 ;
  wire \xy_word[11]_i_2_n_0 ;
  wire \xy_word[12]_i_2_n_0 ;
  wire \xy_word[13]_i_2_n_0 ;
  wire \xy_word[14]_i_2_n_0 ;
  wire \xy_word[15]_i_2_n_0 ;
  wire \xy_word[16]_i_2_n_0 ;
  wire \xy_word[16]_i_3_n_0 ;
  wire \xy_word[17]_i_2_n_0 ;
  wire \xy_word[17]_i_3_n_0 ;
  wire \xy_word[18]_i_2_n_0 ;
  wire \xy_word[18]_i_3_n_0 ;
  wire \xy_word[19]_i_2_n_0 ;
  wire \xy_word[19]_i_3_n_0 ;
  wire \xy_word[1]_i_2_n_0 ;
  wire \xy_word[1]_i_3_n_0 ;
  wire \xy_word[20]_i_2_n_0 ;
  wire \xy_word[20]_i_3_n_0 ;
  wire \xy_word[21]_i_2_n_0 ;
  wire \xy_word[22]_i_2_n_0 ;
  wire \xy_word[23]_i_2_n_0 ;
  wire \xy_word[24]_i_2_n_0 ;
  wire \xy_word[25]_i_2_n_0 ;
  wire \xy_word[26]_i_2_n_0 ;
  wire \xy_word[27]_i_2_n_0 ;
  wire \xy_word[28]_i_2_n_0 ;
  wire \xy_word[29]_i_2_n_0 ;
  wire \xy_word[2]_i_2_n_0 ;
  wire \xy_word[2]_i_3_n_0 ;
  wire \xy_word[30]_i_2_n_0 ;
  wire \xy_word[31]_i_6_n_0 ;
  wire \xy_word[31]_i_7_n_0 ;
  wire \xy_word[3]_i_2_n_0 ;
  wire \xy_word[3]_i_3_n_0 ;
  wire \xy_word[4]_i_2_n_0 ;
  wire \xy_word[4]_i_3_n_0 ;
  wire \xy_word[5]_i_2_n_0 ;
  wire \xy_word[6]_i_2_n_0 ;
  wire \xy_word[7]_i_2_n_0 ;
  wire \xy_word[8]_i_2_n_0 ;
  wire \xy_word[9]_i_2_n_0 ;
  wire y_product_reg_i_100_n_0;
  wire y_product_reg_i_101_n_0;
  wire y_product_reg_i_102_n_0;
  wire y_product_reg_i_103_n_0;
  wire y_product_reg_i_104_n_0;
  wire y_product_reg_i_105_n_0;
  wire y_product_reg_i_106_n_0;
  wire y_product_reg_i_107_n_0;
  wire y_product_reg_i_108_n_0;
  wire y_product_reg_i_109_n_0;
  wire y_product_reg_i_10_n_0;
  wire y_product_reg_i_110_n_0;
  wire y_product_reg_i_111_n_0;
  wire y_product_reg_i_112_n_0;
  wire y_product_reg_i_113_n_0;
  wire y_product_reg_i_114_n_0;
  wire y_product_reg_i_115_n_0;
  wire y_product_reg_i_116_n_0;
  wire y_product_reg_i_117_n_0;
  wire y_product_reg_i_118_n_0;
  wire y_product_reg_i_119_n_0;
  wire y_product_reg_i_11_n_0;
  wire y_product_reg_i_120_n_0;
  wire y_product_reg_i_121_n_0;
  wire y_product_reg_i_122_n_0;
  wire y_product_reg_i_123_n_0;
  wire y_product_reg_i_124_n_0;
  wire y_product_reg_i_125_n_0;
  wire y_product_reg_i_126_n_0;
  wire y_product_reg_i_127_n_0;
  wire y_product_reg_i_128_n_0;
  wire y_product_reg_i_129_n_0;
  wire y_product_reg_i_12_n_0;
  wire y_product_reg_i_130_n_0;
  wire y_product_reg_i_131_n_0;
  wire y_product_reg_i_132_n_0;
  wire y_product_reg_i_133_n_0;
  wire y_product_reg_i_134_n_0;
  wire y_product_reg_i_135_n_0;
  wire y_product_reg_i_136_n_0;
  wire y_product_reg_i_137_n_0;
  wire y_product_reg_i_138_n_0;
  wire y_product_reg_i_139_n_0;
  wire y_product_reg_i_13_n_0;
  wire y_product_reg_i_140_n_0;
  wire y_product_reg_i_141_n_0;
  wire y_product_reg_i_142_n_0;
  wire y_product_reg_i_14_n_0;
  wire y_product_reg_i_15_n_0;
  wire y_product_reg_i_16_n_0;
  wire y_product_reg_i_17_n_0;
  wire y_product_reg_i_18_n_0;
  wire y_product_reg_i_19_n_0;
  wire y_product_reg_i_1_n_0;
  wire y_product_reg_i_20_n_0;
  wire y_product_reg_i_21_n_0;
  wire y_product_reg_i_22_n_0;
  wire y_product_reg_i_23_n_0;
  wire y_product_reg_i_24_n_0;
  wire y_product_reg_i_25_n_0;
  wire y_product_reg_i_26_n_0;
  wire y_product_reg_i_27_n_0;
  wire y_product_reg_i_28_n_0;
  wire y_product_reg_i_29_n_0;
  wire y_product_reg_i_2_n_0;
  wire y_product_reg_i_30_n_0;
  wire y_product_reg_i_31_n_0;
  wire y_product_reg_i_32_n_0;
  wire y_product_reg_i_33_n_0;
  wire y_product_reg_i_34_n_0;
  wire y_product_reg_i_35_n_0;
  wire y_product_reg_i_36_n_0;
  wire y_product_reg_i_37_n_0;
  wire y_product_reg_i_38_n_0;
  wire y_product_reg_i_39_n_0;
  wire y_product_reg_i_3_n_0;
  wire y_product_reg_i_40_n_0;
  wire y_product_reg_i_41_n_0;
  wire y_product_reg_i_42_n_0;
  wire y_product_reg_i_43_n_0;
  wire y_product_reg_i_44_n_0;
  wire y_product_reg_i_45_n_0;
  wire y_product_reg_i_46_n_0;
  wire y_product_reg_i_47_n_0;
  wire y_product_reg_i_48_n_0;
  wire y_product_reg_i_49_n_0;
  wire y_product_reg_i_4_n_0;
  wire y_product_reg_i_50_n_0;
  wire y_product_reg_i_51_n_0;
  wire y_product_reg_i_52_n_0;
  wire y_product_reg_i_53_n_0;
  wire y_product_reg_i_54_n_0;
  wire y_product_reg_i_55_n_0;
  wire y_product_reg_i_56_n_0;
  wire y_product_reg_i_57_n_0;
  wire y_product_reg_i_58_n_0;
  wire y_product_reg_i_59_n_0;
  wire y_product_reg_i_5_n_0;
  wire y_product_reg_i_60_n_0;
  wire y_product_reg_i_61_n_0;
  wire y_product_reg_i_62_n_0;
  wire y_product_reg_i_63_n_0;
  wire y_product_reg_i_64_n_0;
  wire y_product_reg_i_65_n_0;
  wire y_product_reg_i_66_n_0;
  wire y_product_reg_i_67_n_0;
  wire y_product_reg_i_68_n_0;
  wire y_product_reg_i_69_n_0;
  wire y_product_reg_i_6_n_0;
  wire y_product_reg_i_70_n_0;
  wire y_product_reg_i_71_n_0;
  wire y_product_reg_i_72_n_0;
  wire y_product_reg_i_73_n_0;
  wire y_product_reg_i_74_n_0;
  wire y_product_reg_i_75_n_0;
  wire y_product_reg_i_76_n_0;
  wire y_product_reg_i_77_n_0;
  wire y_product_reg_i_78_n_0;
  wire y_product_reg_i_79_n_0;
  wire y_product_reg_i_7_n_0;
  wire y_product_reg_i_80_n_0;
  wire y_product_reg_i_81_n_0;
  wire y_product_reg_i_82_n_0;
  wire y_product_reg_i_83_n_0;
  wire y_product_reg_i_84_n_0;
  wire y_product_reg_i_85_n_0;
  wire y_product_reg_i_86_n_0;
  wire y_product_reg_i_87_n_0;
  wire y_product_reg_i_88_n_0;
  wire y_product_reg_i_89_n_0;
  wire y_product_reg_i_8_n_0;
  wire y_product_reg_i_90_n_0;
  wire y_product_reg_i_91_n_0;
  wire y_product_reg_i_92_n_0;
  wire y_product_reg_i_93_n_0;
  wire y_product_reg_i_94_n_0;
  wire y_product_reg_i_95_n_0;
  wire y_product_reg_i_96_n_0;
  wire y_product_reg_i_97_n_0;
  wire y_product_reg_i_98_n_0;
  wire y_product_reg_i_99_n_0;
  wire y_product_reg_i_9_n_0;
  wire y_product_reg_n_100;
  wire y_product_reg_n_101;
  wire y_product_reg_n_102;
  wire y_product_reg_n_103;
  wire y_product_reg_n_104;
  wire y_product_reg_n_105;
  wire y_product_reg_n_74;
  wire y_product_reg_n_75;
  wire y_product_reg_n_76;
  wire y_product_reg_n_92;
  wire y_product_reg_n_93;
  wire y_product_reg_n_94;
  wire y_product_reg_n_95;
  wire y_product_reg_n_96;
  wire y_product_reg_n_97;
  wire y_product_reg_n_98;
  wire y_product_reg_n_99;
  wire [3:2]\NLW_blocked_cycles_reg[28]_i_6_CO_UNCONNECTED ;
  wire [3:3]\NLW_blocked_cycles_reg[28]_i_6_O_UNCONNECTED ;
  wire [3:0]\NLW_min_distance_reg[2][15]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_min_distance_reg[2][15]_i_6_O_UNCONNECTED ;
  wire [3:0]NLW_obstacle_led_reg_i_4_O_UNCONNECTED;
  wire [3:0]NLW_obstacle_led_reg_i_5_O_UNCONNECTED;
  wire [3:2]\NLW_rejected_count_reg[12]_i_6_CO_UNCONNECTED ;
  wire [3:3]\NLW_rejected_count_reg[12]_i_6_O_UNCONNECTED ;
  wire [3:2]\NLW_valid_count_reg[15]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_valid_count_reg[15]_i_3_O_UNCONNECTED ;
  wire [3:2]\NLW_work_cycles_reg[28]_i_6_CO_UNCONNECTED ;
  wire [3:3]\NLW_work_cycles_reg[28]_i_6_O_UNCONNECTED ;
  wire NLW_x_product_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_x_product_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_x_product_reg_OVERFLOW_UNCONNECTED;
  wire NLW_x_product_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_x_product_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_x_product_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_x_product_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_x_product_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_x_product_reg_CARRYOUT_UNCONNECTED;
  wire [47:33]NLW_x_product_reg_P_UNCONNECTED;
  wire [47:0]NLW_x_product_reg_PCOUT_UNCONNECTED;
  wire NLW_y_product_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_y_product_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_y_product_reg_OVERFLOW_UNCONNECTED;
  wire NLW_y_product_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_y_product_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_y_product_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_y_product_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_y_product_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_y_product_reg_CARRYOUT_UNCONNECTED;
  wire [47:33]NLW_y_product_reg_P_UNCONNECTED;
  wire [47:0]NLW_y_product_reg_PCOUT_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    ack_i_1
       (.I0(command_word[28]),
        .I1(pending),
        .I2(status_word[11]),
        .O(ack_i_1_n_0));
  FDRE ack_reg
       (.C(clk),
        .CE(1'b1),
        .D(ack_i_1_n_0),
        .Q(status_word[11]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[0] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[16]),
        .Q(\angle0_reg_n_0_[0] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[1] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[17]),
        .Q(\angle0_reg_n_0_[1] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[2] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[18]),
        .Q(\angle0_reg_n_0_[2] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[3] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[19]),
        .Q(\angle0_reg_n_0_[3] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[4] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[20]),
        .Q(\angle0_reg_n_0_[4] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[5] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[21]),
        .Q(\angle0_reg_n_0_[5] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[6] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[22]),
        .Q(\angle0_reg_n_0_[6] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[7] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[23]),
        .Q(\angle0_reg_n_0_[7] ),
        .R(output_fifo_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \angle0_reg[8] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[24]),
        .Q(\angle0_reg_n_0_[8] ),
        .R(output_fifo_n_0));
  FDRE \blocked_cycles_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_149),
        .Q(blocked_cycles_reg[0]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[0]_i_8 
       (.CI(1'b0),
        .CO({\blocked_cycles_reg[0]_i_8_n_0 ,\blocked_cycles_reg[0]_i_8_n_1 ,\blocked_cycles_reg[0]_i_8_n_2 ,\blocked_cycles_reg[0]_i_8_n_3 }),
        .CYINIT(blocked_cycles_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[0]_i_8_n_4 ,\blocked_cycles_reg[0]_i_8_n_5 ,\blocked_cycles_reg[0]_i_8_n_6 ,\blocked_cycles_reg[0]_i_8_n_7 }),
        .S(blocked_cycles_reg[4:1]));
  FDRE \blocked_cycles_reg[10] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_155),
        .Q(blocked_cycles_reg[10]),
        .R(clear));
  FDRE \blocked_cycles_reg[11] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_154),
        .Q(blocked_cycles_reg[11]),
        .R(clear));
  FDRE \blocked_cycles_reg[12] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_161),
        .Q(blocked_cycles_reg[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[12]_i_6 
       (.CI(\blocked_cycles_reg[8]_i_6_n_0 ),
        .CO({\blocked_cycles_reg[12]_i_6_n_0 ,\blocked_cycles_reg[12]_i_6_n_1 ,\blocked_cycles_reg[12]_i_6_n_2 ,\blocked_cycles_reg[12]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[12]_i_6_n_4 ,\blocked_cycles_reg[12]_i_6_n_5 ,\blocked_cycles_reg[12]_i_6_n_6 ,\blocked_cycles_reg[12]_i_6_n_7 }),
        .S(blocked_cycles_reg[16:13]));
  FDRE \blocked_cycles_reg[13] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_160),
        .Q(blocked_cycles_reg[13]),
        .R(clear));
  FDRE \blocked_cycles_reg[14] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_159),
        .Q(blocked_cycles_reg[14]),
        .R(clear));
  FDRE \blocked_cycles_reg[15] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_158),
        .Q(blocked_cycles_reg[15]),
        .R(clear));
  FDRE \blocked_cycles_reg[16] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_165),
        .Q(blocked_cycles_reg[16]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[16]_i_6 
       (.CI(\blocked_cycles_reg[12]_i_6_n_0 ),
        .CO({\blocked_cycles_reg[16]_i_6_n_0 ,\blocked_cycles_reg[16]_i_6_n_1 ,\blocked_cycles_reg[16]_i_6_n_2 ,\blocked_cycles_reg[16]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[16]_i_6_n_4 ,\blocked_cycles_reg[16]_i_6_n_5 ,\blocked_cycles_reg[16]_i_6_n_6 ,\blocked_cycles_reg[16]_i_6_n_7 }),
        .S(blocked_cycles_reg[20:17]));
  FDRE \blocked_cycles_reg[17] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_164),
        .Q(blocked_cycles_reg[17]),
        .R(clear));
  FDRE \blocked_cycles_reg[18] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_163),
        .Q(blocked_cycles_reg[18]),
        .R(clear));
  FDRE \blocked_cycles_reg[19] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_162),
        .Q(blocked_cycles_reg[19]),
        .R(clear));
  FDRE \blocked_cycles_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_148),
        .Q(blocked_cycles_reg[1]),
        .R(clear));
  FDRE \blocked_cycles_reg[20] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_169),
        .Q(blocked_cycles_reg[20]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[20]_i_6 
       (.CI(\blocked_cycles_reg[16]_i_6_n_0 ),
        .CO({\blocked_cycles_reg[20]_i_6_n_0 ,\blocked_cycles_reg[20]_i_6_n_1 ,\blocked_cycles_reg[20]_i_6_n_2 ,\blocked_cycles_reg[20]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[20]_i_6_n_4 ,\blocked_cycles_reg[20]_i_6_n_5 ,\blocked_cycles_reg[20]_i_6_n_6 ,\blocked_cycles_reg[20]_i_6_n_7 }),
        .S(blocked_cycles_reg[24:21]));
  FDRE \blocked_cycles_reg[21] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_168),
        .Q(blocked_cycles_reg[21]),
        .R(clear));
  FDRE \blocked_cycles_reg[22] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_167),
        .Q(blocked_cycles_reg[22]),
        .R(clear));
  FDRE \blocked_cycles_reg[23] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_166),
        .Q(blocked_cycles_reg[23]),
        .R(clear));
  FDRE \blocked_cycles_reg[24] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_173),
        .Q(blocked_cycles_reg[24]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[24]_i_6 
       (.CI(\blocked_cycles_reg[20]_i_6_n_0 ),
        .CO({\blocked_cycles_reg[24]_i_6_n_0 ,\blocked_cycles_reg[24]_i_6_n_1 ,\blocked_cycles_reg[24]_i_6_n_2 ,\blocked_cycles_reg[24]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[24]_i_6_n_4 ,\blocked_cycles_reg[24]_i_6_n_5 ,\blocked_cycles_reg[24]_i_6_n_6 ,\blocked_cycles_reg[24]_i_6_n_7 }),
        .S(blocked_cycles_reg[28:25]));
  FDRE \blocked_cycles_reg[25] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_172),
        .Q(blocked_cycles_reg[25]),
        .R(clear));
  FDRE \blocked_cycles_reg[26] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_171),
        .Q(blocked_cycles_reg[26]),
        .R(clear));
  FDRE \blocked_cycles_reg[27] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_170),
        .Q(blocked_cycles_reg[27]),
        .R(clear));
  FDRE \blocked_cycles_reg[28] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_177),
        .Q(blocked_cycles_reg[28]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[28]_i_6 
       (.CI(\blocked_cycles_reg[24]_i_6_n_0 ),
        .CO({\NLW_blocked_cycles_reg[28]_i_6_CO_UNCONNECTED [3:2],\blocked_cycles_reg[28]_i_6_n_2 ,\blocked_cycles_reg[28]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_blocked_cycles_reg[28]_i_6_O_UNCONNECTED [3],\blocked_cycles_reg[28]_i_6_n_5 ,\blocked_cycles_reg[28]_i_6_n_6 ,\blocked_cycles_reg[28]_i_6_n_7 }),
        .S({1'b0,blocked_cycles_reg[31:29]}));
  FDRE \blocked_cycles_reg[29] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_176),
        .Q(blocked_cycles_reg[29]),
        .R(clear));
  FDRE \blocked_cycles_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_147),
        .Q(blocked_cycles_reg[2]),
        .R(clear));
  FDRE \blocked_cycles_reg[30] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_175),
        .Q(blocked_cycles_reg[30]),
        .R(clear));
  FDRE \blocked_cycles_reg[31] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_174),
        .Q(blocked_cycles_reg[31]),
        .R(clear));
  FDRE \blocked_cycles_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_146),
        .Q(blocked_cycles_reg[3]),
        .R(clear));
  FDRE \blocked_cycles_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_153),
        .Q(blocked_cycles_reg[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[4]_i_6 
       (.CI(\blocked_cycles_reg[0]_i_8_n_0 ),
        .CO({\blocked_cycles_reg[4]_i_6_n_0 ,\blocked_cycles_reg[4]_i_6_n_1 ,\blocked_cycles_reg[4]_i_6_n_2 ,\blocked_cycles_reg[4]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[4]_i_6_n_4 ,\blocked_cycles_reg[4]_i_6_n_5 ,\blocked_cycles_reg[4]_i_6_n_6 ,\blocked_cycles_reg[4]_i_6_n_7 }),
        .S(blocked_cycles_reg[8:5]));
  FDRE \blocked_cycles_reg[5] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_152),
        .Q(blocked_cycles_reg[5]),
        .R(clear));
  FDRE \blocked_cycles_reg[6] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_151),
        .Q(blocked_cycles_reg[6]),
        .R(clear));
  FDRE \blocked_cycles_reg[7] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_150),
        .Q(blocked_cycles_reg[7]),
        .R(clear));
  FDRE \blocked_cycles_reg[8] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_157),
        .Q(blocked_cycles_reg[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \blocked_cycles_reg[8]_i_6 
       (.CI(\blocked_cycles_reg[4]_i_6_n_0 ),
        .CO({\blocked_cycles_reg[8]_i_6_n_0 ,\blocked_cycles_reg[8]_i_6_n_1 ,\blocked_cycles_reg[8]_i_6_n_2 ,\blocked_cycles_reg[8]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\blocked_cycles_reg[8]_i_6_n_4 ,\blocked_cycles_reg[8]_i_6_n_5 ,\blocked_cycles_reg[8]_i_6_n_6 ,\blocked_cycles_reg[8]_i_6_n_7 }),
        .S(blocked_cycles_reg[12:9]));
  FDRE \blocked_cycles_reg[9] 
       (.C(clk),
        .CE(output_fifo_n_74),
        .D(output_fifo_n_156),
        .Q(blocked_cycles_reg[9]),
        .R(clear));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'hB)) 
    command_error_i_2
       (.I0(command_word[26]),
        .I1(command_word[27]),
        .O(command_error_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT5 #(
    .INIT(32'h000000E0)) 
    command_error_i_5
       (.I0(command_error_i_6_n_0),
        .I1(command_word[3]),
        .I2(command_word[27]),
        .I3(command_word[26]),
        .I4(command_word[25]),
        .O(command_error_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    command_error_i_6
       (.I0(command_word[2]),
        .I1(command_word[1]),
        .I2(scan_active_reg_0),
        .O(command_error_i_6_n_0));
  FDRE command_error_reg
       (.C(clk),
        .CE(1'b1),
        .D(input_fifo_n_40),
        .Q(status_word[7]),
        .R(clear));
  lidar_system_lidar_accel_0_0_lidar_fifo input_fifo
       (.CO(obstacle_led_reg_i_4_n_0),
        .D(\meta0_reg[sector] ),
        .O38(steering_n_5),
        .Q(data5[4:0]),
        .angle0(angle0),
        .angle01(angle01),
        .clk(clk),
        .command_error114_out(command_error114_out),
        .command_error_reg(input_fifo_n_40),
        .command_error_reg_0(command_error_i_2_n_0),
        .command_error_reg_1(output_fifo_n_37),
        .command_error_reg_2(command_error_i_5_n_0),
        .command_word(command_word),
        .\count_reg[0]_0 (output_used),
        .\count_reg[4]_0 (output_fifo_n_3),
        .in_available(in_available),
        .in_read(in_read),
        .input_peak(input_peak),
        .\meta0_reg[sector][0] (input_fifo_n_33),
        .\meta0_reg[sector][1] (input_fifo_n_35),
        .obstacle_led(obstacle_led),
        .obstacle_led_reg(input_fifo_n_42),
        .obstacle_led_reg_0(obstacle_led_i_2_n_0),
        .pending(pending),
        .\reason_reg[1] (input_fifo_n_31),
        .\reason_reg[1]_0 (steering_n_6),
        .\reason_reg[1]_1 (steering_n_7),
        .reset_n(reset_n),
        .reset_n_0(input_fifo_n_41),
        .sample_word(sample_word),
        .scan_active_reg({status_word[10],status_word[8]}),
        .scan_complete(scan_complete),
        .stage0_valid(stage0_valid),
        .stage1_valid(stage1_valid),
        .stage2_valid(stage2_valid),
        .status_word({status_word[11],status_word[9],status_word[7:6]}),
        .\status_word[30] (scan_active_reg_0),
        .used(input_used));
  FDRE #(
    .INIT(1'b0)) 
    \input_peak_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_97),
        .D(output_fifo_n_34),
        .Q(data5[0]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \input_peak_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_97),
        .D(output_fifo_n_33),
        .Q(data5[1]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \input_peak_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_97),
        .D(output_fifo_n_32),
        .Q(data5[2]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \input_peak_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_97),
        .D(output_fifo_n_31),
        .Q(data5[3]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \input_peak_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_97),
        .D(output_fifo_n_30),
        .Q(data5[4]),
        .R(clear));
  FDRE \last_flags_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(output_fifo_n_6),
        .Q(status_word[0]),
        .R(clear));
  FDRE \last_flags_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(output_fifo_n_7),
        .Q(status_word[1]),
        .R(clear));
  FDRE \meta0_reg[distance_mm][0] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[0]),
        .Q(\meta0_reg[distance_mm] [0]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][10] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[10]),
        .Q(\meta0_reg[distance_mm] [10]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][11] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[11]),
        .Q(\meta0_reg[distance_mm] [11]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][12] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[12]),
        .Q(\meta0_reg[distance_mm] [12]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][13] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[13]),
        .Q(\meta0_reg[distance_mm] [13]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][14] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[14]),
        .Q(\meta0_reg[distance_mm] [14]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][15] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[15]),
        .Q(\meta0_reg[distance_mm] [15]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][1] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[1]),
        .Q(\meta0_reg[distance_mm] [1]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][2] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[2]),
        .Q(\meta0_reg[distance_mm] [2]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][3] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[3]),
        .Q(\meta0_reg[distance_mm] [3]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][4] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[4]),
        .Q(\meta0_reg[distance_mm] [4]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][5] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[5]),
        .Q(\meta0_reg[distance_mm] [5]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][6] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[6]),
        .Q(\meta0_reg[distance_mm] [6]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][7] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[7]),
        .Q(\meta0_reg[distance_mm] [7]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][8] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[8]),
        .Q(\meta0_reg[distance_mm] [8]),
        .R(1'b0));
  FDRE \meta0_reg[distance_mm][9] 
       (.C(clk),
        .CE(angle0),
        .D(sample_word[9]),
        .Q(\meta0_reg[distance_mm] [9]),
        .R(1'b0));
  FDRE \meta0_reg[in_range] 
       (.C(clk),
        .CE(angle0),
        .D(angle01),
        .Q(\meta0_reg[in_range]__0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta0_reg[sector][0] 
       (.C(clk),
        .CE(1'b1),
        .D(input_fifo_n_33),
        .Q(\meta0_reg[sector] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta0_reg[sector][1] 
       (.C(clk),
        .CE(1'b1),
        .D(input_fifo_n_35),
        .Q(\meta0_reg[sector] [1]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][0] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [0]),
        .Q(\meta1_reg[distance_mm] [0]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][10] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [10]),
        .Q(\meta1_reg[distance_mm] [10]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][11] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [11]),
        .Q(\meta1_reg[distance_mm] [11]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][12] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [12]),
        .Q(\meta1_reg[distance_mm] [12]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][13] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [13]),
        .Q(\meta1_reg[distance_mm] [13]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][14] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [14]),
        .Q(\meta1_reg[distance_mm] [14]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][15] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [15]),
        .Q(\meta1_reg[distance_mm] [15]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][1] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [1]),
        .Q(\meta1_reg[distance_mm] [1]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][2] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [2]),
        .Q(\meta1_reg[distance_mm] [2]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][3] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [3]),
        .Q(\meta1_reg[distance_mm] [3]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][4] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [4]),
        .Q(\meta1_reg[distance_mm] [4]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][5] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [5]),
        .Q(\meta1_reg[distance_mm] [5]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][6] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [6]),
        .Q(\meta1_reg[distance_mm] [6]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][7] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [7]),
        .Q(\meta1_reg[distance_mm] [7]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][8] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [8]),
        .Q(\meta1_reg[distance_mm] [8]),
        .R(1'b0));
  FDRE \meta1_reg[distance_mm][9] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[distance_mm] [9]),
        .Q(\meta1_reg[distance_mm] [9]),
        .R(1'b0));
  FDRE \meta1_reg[in_range] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[in_range]__0 ),
        .Q(\meta1_reg[in_range]__0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta1_reg[sector][0] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[sector] [0]),
        .Q(\meta1_reg[sector] [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta1_reg[sector][1] 
       (.C(clk),
        .CE(coeff1),
        .D(\meta0_reg[sector] [1]),
        .Q(\meta1_reg[sector] [1]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][0] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [0]),
        .Q(\meta2_reg[distance_mm] [0]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][10] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [10]),
        .Q(\meta2_reg[distance_mm] [10]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][11] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [11]),
        .Q(\meta2_reg[distance_mm] [11]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][12] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [12]),
        .Q(\meta2_reg[distance_mm] [12]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][13] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [13]),
        .Q(\meta2_reg[distance_mm] [13]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][14] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [14]),
        .Q(\meta2_reg[distance_mm] [14]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][15] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [15]),
        .Q(\meta2_reg[distance_mm] [15]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][1] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [1]),
        .Q(\meta2_reg[distance_mm] [1]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][2] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [2]),
        .Q(\meta2_reg[distance_mm] [2]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][3] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [3]),
        .Q(\meta2_reg[distance_mm] [3]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][4] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [4]),
        .Q(\meta2_reg[distance_mm] [4]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][5] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [5]),
        .Q(\meta2_reg[distance_mm] [5]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][6] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [6]),
        .Q(\meta2_reg[distance_mm] [6]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][7] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [7]),
        .Q(\meta2_reg[distance_mm] [7]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][8] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [8]),
        .Q(\meta2_reg[distance_mm] [8]),
        .R(1'b0));
  FDRE \meta2_reg[distance_mm][9] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[distance_mm] [9]),
        .Q(\meta2_reg[distance_mm] [9]),
        .R(1'b0));
  FDRE \meta2_reg[in_range] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[in_range]__0 ),
        .Q(\meta2_reg[in_range]__0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta2_reg[sector][0] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[sector] [0]),
        .Q(\meta2_reg[sector_n_0_][0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meta2_reg[sector][1] 
       (.C(clk),
        .CE(\meta2[in_range] ),
        .D(\meta1_reg[sector] [1]),
        .Q(\meta2_reg[sector_n_0_][1] ),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_10 
       (.I0(\min_distance[0]__0 [8]),
        .I1(\meta2_reg[distance_mm] [8]),
        .I2(\meta2_reg[distance_mm] [9]),
        .I3(\min_distance[0]__0 [9]),
        .O(\min_distance[2][15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_11 
       (.I0(\min_distance[0]__0 [14]),
        .I1(\min_distance[0]__0 [15]),
        .I2(\meta2_reg[distance_mm] [15]),
        .I3(\meta2_reg[distance_mm] [14]),
        .O(\min_distance[2][15]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_12 
       (.I0(\min_distance[0]__0 [12]),
        .I1(\min_distance[0]__0 [13]),
        .I2(\meta2_reg[distance_mm] [13]),
        .I3(\meta2_reg[distance_mm] [12]),
        .O(\min_distance[2][15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_13 
       (.I0(\min_distance[0]__0 [10]),
        .I1(\min_distance[0]__0 [11]),
        .I2(\meta2_reg[distance_mm] [11]),
        .I3(\meta2_reg[distance_mm] [10]),
        .O(\min_distance[2][15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_14 
       (.I0(\min_distance[0]__0 [8]),
        .I1(\min_distance[0]__0 [9]),
        .I2(\meta2_reg[distance_mm] [9]),
        .I3(\meta2_reg[distance_mm] [8]),
        .O(\min_distance[2][15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_15 
       (.I0(\min_distance[0]__0 [6]),
        .I1(\meta2_reg[distance_mm] [6]),
        .I2(\meta2_reg[distance_mm] [7]),
        .I3(\min_distance[0]__0 [7]),
        .O(\min_distance[2][15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_16 
       (.I0(\min_distance[0]__0 [4]),
        .I1(\meta2_reg[distance_mm] [4]),
        .I2(\meta2_reg[distance_mm] [5]),
        .I3(\min_distance[0]__0 [5]),
        .O(\min_distance[2][15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_17 
       (.I0(\min_distance[0]__0 [2]),
        .I1(\meta2_reg[distance_mm] [2]),
        .I2(\meta2_reg[distance_mm] [3]),
        .I3(\min_distance[0]__0 [3]),
        .O(\min_distance[2][15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_18 
       (.I0(\min_distance[0]__0 [0]),
        .I1(\meta2_reg[distance_mm] [0]),
        .I2(\meta2_reg[distance_mm] [1]),
        .I3(\min_distance[0]__0 [1]),
        .O(\min_distance[2][15]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_19 
       (.I0(\min_distance[0]__0 [6]),
        .I1(\min_distance[0]__0 [7]),
        .I2(\meta2_reg[distance_mm] [7]),
        .I3(\meta2_reg[distance_mm] [6]),
        .O(\min_distance[2][15]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_20 
       (.I0(\min_distance[0]__0 [4]),
        .I1(\min_distance[0]__0 [5]),
        .I2(\meta2_reg[distance_mm] [5]),
        .I3(\meta2_reg[distance_mm] [4]),
        .O(\min_distance[2][15]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_21 
       (.I0(\min_distance[0]__0 [2]),
        .I1(\min_distance[0]__0 [3]),
        .I2(\meta2_reg[distance_mm] [3]),
        .I3(\meta2_reg[distance_mm] [2]),
        .O(\min_distance[2][15]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h8241)) 
    \min_distance[2][15]_i_22 
       (.I0(\min_distance[0]__0 [0]),
        .I1(\min_distance[0]__0 [1]),
        .I2(\meta2_reg[distance_mm] [1]),
        .I3(\meta2_reg[distance_mm] [0]),
        .O(\min_distance[2][15]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_23 
       (.I0(p_2_in[14]),
        .I1(\min_distance_reg[3]_0 [14]),
        .I2(p_3_in[14]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[30]),
        .O(\min_distance[0]__0 [14]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_24 
       (.I0(p_2_in[15]),
        .I1(\min_distance_reg[3]_0 [15]),
        .I2(p_3_in[15]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[31]),
        .O(\min_distance[0]__0 [15]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_25 
       (.I0(p_2_in[12]),
        .I1(\min_distance_reg[3]_0 [12]),
        .I2(p_3_in[12]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[28]),
        .O(\min_distance[0]__0 [12]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_26 
       (.I0(p_2_in[13]),
        .I1(\min_distance_reg[3]_0 [13]),
        .I2(p_3_in[13]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[29]),
        .O(\min_distance[0]__0 [13]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_27 
       (.I0(p_2_in[10]),
        .I1(\min_distance_reg[3]_0 [10]),
        .I2(p_3_in[10]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[26]),
        .O(\min_distance[0]__0 [10]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_28 
       (.I0(p_2_in[11]),
        .I1(\min_distance_reg[3]_0 [11]),
        .I2(p_3_in[11]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[27]),
        .O(\min_distance[0]__0 [11]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_29 
       (.I0(p_2_in[8]),
        .I1(\min_distance_reg[3]_0 [8]),
        .I2(p_3_in[8]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[24]),
        .O(\min_distance[0]__0 [8]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_30 
       (.I0(p_2_in[9]),
        .I1(\min_distance_reg[3]_0 [9]),
        .I2(p_3_in[9]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[25]),
        .O(\min_distance[0]__0 [9]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_31 
       (.I0(p_2_in[6]),
        .I1(\min_distance_reg[3]_0 [6]),
        .I2(p_3_in[6]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[22]),
        .O(\min_distance[0]__0 [6]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_32 
       (.I0(p_2_in[7]),
        .I1(\min_distance_reg[3]_0 [7]),
        .I2(p_3_in[7]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[23]),
        .O(\min_distance[0]__0 [7]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_33 
       (.I0(p_2_in[4]),
        .I1(\min_distance_reg[3]_0 [4]),
        .I2(p_3_in[4]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[20]),
        .O(\min_distance[0]__0 [4]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_34 
       (.I0(p_2_in[5]),
        .I1(\min_distance_reg[3]_0 [5]),
        .I2(p_3_in[5]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[21]),
        .O(\min_distance[0]__0 [5]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_35 
       (.I0(p_2_in[2]),
        .I1(\min_distance_reg[3]_0 [2]),
        .I2(p_3_in[2]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[18]),
        .O(\min_distance[0]__0 [2]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_36 
       (.I0(p_2_in[3]),
        .I1(\min_distance_reg[3]_0 [3]),
        .I2(p_3_in[3]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[19]),
        .O(\min_distance[0]__0 [3]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_37 
       (.I0(p_2_in[0]),
        .I1(\min_distance_reg[3]_0 [0]),
        .I2(p_3_in[0]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[16]),
        .O(\min_distance[0]__0 [0]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \min_distance[2][15]_i_38 
       (.I0(p_2_in[1]),
        .I1(\min_distance_reg[3]_0 [1]),
        .I2(p_3_in[1]),
        .I3(\meta2_reg[sector_n_0_][1] ),
        .I4(\meta2_reg[sector_n_0_][0] ),
        .I5(p_3_in[17]),
        .O(\min_distance[0]__0 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_7 
       (.I0(\min_distance[0]__0 [14]),
        .I1(\meta2_reg[distance_mm] [14]),
        .I2(\meta2_reg[distance_mm] [15]),
        .I3(\min_distance[0]__0 [15]),
        .O(\min_distance[2][15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_8 
       (.I0(\min_distance[0]__0 [12]),
        .I1(\meta2_reg[distance_mm] [12]),
        .I2(\meta2_reg[distance_mm] [13]),
        .I3(\min_distance[0]__0 [13]),
        .O(\min_distance[2][15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \min_distance[2][15]_i_9 
       (.I0(\min_distance[0]__0 [10]),
        .I1(\meta2_reg[distance_mm] [10]),
        .I2(\meta2_reg[distance_mm] [11]),
        .I3(\min_distance[0]__0 [11]),
        .O(\min_distance[2][15]_i_9_n_0 ));
  FDSE \min_distance_reg[0][0] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [0]),
        .Q(p_3_in[0]),
        .S(clear));
  FDSE \min_distance_reg[0][10] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [10]),
        .Q(p_3_in[10]),
        .S(clear));
  FDSE \min_distance_reg[0][11] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [11]),
        .Q(p_3_in[11]),
        .S(clear));
  FDSE \min_distance_reg[0][12] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [12]),
        .Q(p_3_in[12]),
        .S(clear));
  FDSE \min_distance_reg[0][13] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [13]),
        .Q(p_3_in[13]),
        .S(clear));
  FDSE \min_distance_reg[0][14] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [14]),
        .Q(p_3_in[14]),
        .S(clear));
  FDSE \min_distance_reg[0][15] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [15]),
        .Q(p_3_in[15]),
        .S(clear));
  FDSE \min_distance_reg[0][1] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [1]),
        .Q(p_3_in[1]),
        .S(clear));
  FDSE \min_distance_reg[0][2] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [2]),
        .Q(p_3_in[2]),
        .S(clear));
  FDSE \min_distance_reg[0][3] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [3]),
        .Q(p_3_in[3]),
        .S(clear));
  FDSE \min_distance_reg[0][4] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [4]),
        .Q(p_3_in[4]),
        .S(clear));
  FDSE \min_distance_reg[0][5] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [5]),
        .Q(p_3_in[5]),
        .S(clear));
  FDSE \min_distance_reg[0][6] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [6]),
        .Q(p_3_in[6]),
        .S(clear));
  FDSE \min_distance_reg[0][7] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [7]),
        .Q(p_3_in[7]),
        .S(clear));
  FDSE \min_distance_reg[0][8] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [8]),
        .Q(p_3_in[8]),
        .S(clear));
  FDSE \min_distance_reg[0][9] 
       (.C(clk),
        .CE(output_fifo_n_95),
        .D(\min_distance[3]_1 [9]),
        .Q(p_3_in[9]),
        .S(clear));
  FDSE \min_distance_reg[1][0] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [0]),
        .Q(p_3_in[16]),
        .S(clear));
  FDSE \min_distance_reg[1][10] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [10]),
        .Q(p_3_in[26]),
        .S(clear));
  FDSE \min_distance_reg[1][11] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [11]),
        .Q(p_3_in[27]),
        .S(clear));
  FDSE \min_distance_reg[1][12] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [12]),
        .Q(p_3_in[28]),
        .S(clear));
  FDSE \min_distance_reg[1][13] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [13]),
        .Q(p_3_in[29]),
        .S(clear));
  FDSE \min_distance_reg[1][14] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [14]),
        .Q(p_3_in[30]),
        .S(clear));
  FDSE \min_distance_reg[1][15] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [15]),
        .Q(p_3_in[31]),
        .S(clear));
  FDSE \min_distance_reg[1][1] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [1]),
        .Q(p_3_in[17]),
        .S(clear));
  FDSE \min_distance_reg[1][2] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [2]),
        .Q(p_3_in[18]),
        .S(clear));
  FDSE \min_distance_reg[1][3] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [3]),
        .Q(p_3_in[19]),
        .S(clear));
  FDSE \min_distance_reg[1][4] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [4]),
        .Q(p_3_in[20]),
        .S(clear));
  FDSE \min_distance_reg[1][5] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [5]),
        .Q(p_3_in[21]),
        .S(clear));
  FDSE \min_distance_reg[1][6] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [6]),
        .Q(p_3_in[22]),
        .S(clear));
  FDSE \min_distance_reg[1][7] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [7]),
        .Q(p_3_in[23]),
        .S(clear));
  FDSE \min_distance_reg[1][8] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [8]),
        .Q(p_3_in[24]),
        .S(clear));
  FDSE \min_distance_reg[1][9] 
       (.C(clk),
        .CE(output_fifo_n_75),
        .D(\min_distance[3]_1 [9]),
        .Q(p_3_in[25]),
        .S(clear));
  FDSE \min_distance_reg[2][0] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [0]),
        .Q(p_2_in[0]),
        .S(clear));
  FDSE \min_distance_reg[2][10] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [10]),
        .Q(p_2_in[10]),
        .S(clear));
  FDSE \min_distance_reg[2][11] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [11]),
        .Q(p_2_in[11]),
        .S(clear));
  FDSE \min_distance_reg[2][12] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [12]),
        .Q(p_2_in[12]),
        .S(clear));
  FDSE \min_distance_reg[2][13] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [13]),
        .Q(p_2_in[13]),
        .S(clear));
  FDSE \min_distance_reg[2][14] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [14]),
        .Q(p_2_in[14]),
        .S(clear));
  FDSE \min_distance_reg[2][15] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [15]),
        .Q(p_2_in[15]),
        .S(clear));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \min_distance_reg[2][15]_i_5 
       (.CI(\min_distance_reg[2][15]_i_6_n_0 ),
        .CO({\min_distance_reg[2][15]_i_5_n_0 ,\min_distance_reg[2][15]_i_5_n_1 ,\min_distance_reg[2][15]_i_5_n_2 ,\min_distance_reg[2][15]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({\min_distance[2][15]_i_7_n_0 ,\min_distance[2][15]_i_8_n_0 ,\min_distance[2][15]_i_9_n_0 ,\min_distance[2][15]_i_10_n_0 }),
        .O(\NLW_min_distance_reg[2][15]_i_5_O_UNCONNECTED [3:0]),
        .S({\min_distance[2][15]_i_11_n_0 ,\min_distance[2][15]_i_12_n_0 ,\min_distance[2][15]_i_13_n_0 ,\min_distance[2][15]_i_14_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \min_distance_reg[2][15]_i_6 
       (.CI(1'b0),
        .CO({\min_distance_reg[2][15]_i_6_n_0 ,\min_distance_reg[2][15]_i_6_n_1 ,\min_distance_reg[2][15]_i_6_n_2 ,\min_distance_reg[2][15]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\min_distance[2][15]_i_15_n_0 ,\min_distance[2][15]_i_16_n_0 ,\min_distance[2][15]_i_17_n_0 ,\min_distance[2][15]_i_18_n_0 }),
        .O(\NLW_min_distance_reg[2][15]_i_6_O_UNCONNECTED [3:0]),
        .S({\min_distance[2][15]_i_19_n_0 ,\min_distance[2][15]_i_20_n_0 ,\min_distance[2][15]_i_21_n_0 ,\min_distance[2][15]_i_22_n_0 }));
  FDSE \min_distance_reg[2][1] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [1]),
        .Q(p_2_in[1]),
        .S(clear));
  FDSE \min_distance_reg[2][2] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [2]),
        .Q(p_2_in[2]),
        .S(clear));
  FDSE \min_distance_reg[2][3] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [3]),
        .Q(p_2_in[3]),
        .S(clear));
  FDSE \min_distance_reg[2][4] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [4]),
        .Q(p_2_in[4]),
        .S(clear));
  FDSE \min_distance_reg[2][5] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [5]),
        .Q(p_2_in[5]),
        .S(clear));
  FDSE \min_distance_reg[2][6] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [6]),
        .Q(p_2_in[6]),
        .S(clear));
  FDSE \min_distance_reg[2][7] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [7]),
        .Q(p_2_in[7]),
        .S(clear));
  FDSE \min_distance_reg[2][8] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [8]),
        .Q(p_2_in[8]),
        .S(clear));
  FDSE \min_distance_reg[2][9] 
       (.C(clk),
        .CE(output_fifo_n_96),
        .D(\min_distance[3]_1 [9]),
        .Q(p_2_in[9]),
        .S(clear));
  FDSE \min_distance_reg[3][0] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [0]),
        .Q(\min_distance_reg[3]_0 [0]),
        .S(clear));
  FDSE \min_distance_reg[3][10] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [10]),
        .Q(\min_distance_reg[3]_0 [10]),
        .S(clear));
  FDSE \min_distance_reg[3][11] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [11]),
        .Q(\min_distance_reg[3]_0 [11]),
        .S(clear));
  FDSE \min_distance_reg[3][12] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [12]),
        .Q(\min_distance_reg[3]_0 [12]),
        .S(clear));
  FDSE \min_distance_reg[3][13] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [13]),
        .Q(\min_distance_reg[3]_0 [13]),
        .S(clear));
  FDSE \min_distance_reg[3][14] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [14]),
        .Q(\min_distance_reg[3]_0 [14]),
        .S(clear));
  FDSE \min_distance_reg[3][15] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [15]),
        .Q(\min_distance_reg[3]_0 [15]),
        .S(clear));
  FDSE \min_distance_reg[3][1] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [1]),
        .Q(\min_distance_reg[3]_0 [1]),
        .S(clear));
  FDSE \min_distance_reg[3][2] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [2]),
        .Q(\min_distance_reg[3]_0 [2]),
        .S(clear));
  FDSE \min_distance_reg[3][3] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [3]),
        .Q(\min_distance_reg[3]_0 [3]),
        .S(clear));
  FDSE \min_distance_reg[3][4] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [4]),
        .Q(\min_distance_reg[3]_0 [4]),
        .S(clear));
  FDSE \min_distance_reg[3][5] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [5]),
        .Q(\min_distance_reg[3]_0 [5]),
        .S(clear));
  FDSE \min_distance_reg[3][6] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [6]),
        .Q(\min_distance_reg[3]_0 [6]),
        .S(clear));
  FDSE \min_distance_reg[3][7] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [7]),
        .Q(\min_distance_reg[3]_0 [7]),
        .S(clear));
  FDSE \min_distance_reg[3][8] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [8]),
        .Q(\min_distance_reg[3]_0 [8]),
        .S(clear));
  FDSE \min_distance_reg[3][9] 
       (.C(clk),
        .CE(output_fifo_n_93),
        .D(\min_distance[3]_1 [9]),
        .Q(\min_distance_reg[3]_0 [9]),
        .S(clear));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_10
       (.I0(p_3_in[15]),
        .I1(\threshold_mm_reg_n_0_[15] ),
        .I2(p_3_in[14]),
        .I3(\threshold_mm_reg_n_0_[14] ),
        .O(obstacle_led_i_10_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_11
       (.I0(p_3_in[13]),
        .I1(\threshold_mm_reg_n_0_[13] ),
        .I2(p_3_in[12]),
        .I3(\threshold_mm_reg_n_0_[12] ),
        .O(obstacle_led_i_11_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_12
       (.I0(p_3_in[11]),
        .I1(\threshold_mm_reg_n_0_[11] ),
        .I2(p_3_in[10]),
        .I3(\threshold_mm_reg_n_0_[10] ),
        .O(obstacle_led_i_12_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_13
       (.I0(p_3_in[9]),
        .I1(\threshold_mm_reg_n_0_[9] ),
        .I2(p_3_in[8]),
        .I3(\threshold_mm_reg_n_0_[8] ),
        .O(obstacle_led_i_13_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_14
       (.I0(\threshold_mm_reg_n_0_[6] ),
        .I1(p_3_in[6]),
        .I2(p_3_in[7]),
        .I3(\threshold_mm_reg_n_0_[7] ),
        .O(obstacle_led_i_14_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_15
       (.I0(\threshold_mm_reg_n_0_[4] ),
        .I1(p_3_in[4]),
        .I2(p_3_in[5]),
        .I3(\threshold_mm_reg_n_0_[5] ),
        .O(obstacle_led_i_15_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_16
       (.I0(\threshold_mm_reg_n_0_[2] ),
        .I1(p_3_in[2]),
        .I2(p_3_in[3]),
        .I3(\threshold_mm_reg_n_0_[3] ),
        .O(obstacle_led_i_16_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_17
       (.I0(\threshold_mm_reg_n_0_[0] ),
        .I1(p_3_in[0]),
        .I2(p_3_in[1]),
        .I3(\threshold_mm_reg_n_0_[1] ),
        .O(obstacle_led_i_17_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_18
       (.I0(p_3_in[7]),
        .I1(\threshold_mm_reg_n_0_[7] ),
        .I2(p_3_in[6]),
        .I3(\threshold_mm_reg_n_0_[6] ),
        .O(obstacle_led_i_18_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_19
       (.I0(p_3_in[5]),
        .I1(\threshold_mm_reg_n_0_[5] ),
        .I2(p_3_in[4]),
        .I3(\threshold_mm_reg_n_0_[4] ),
        .O(obstacle_led_i_19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h08)) 
    obstacle_led_i_2
       (.I0(pending),
        .I1(command_word[25]),
        .I2(command_word[26]),
        .O(obstacle_led_i_2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_20
       (.I0(p_3_in[3]),
        .I1(\threshold_mm_reg_n_0_[3] ),
        .I2(p_3_in[2]),
        .I3(\threshold_mm_reg_n_0_[2] ),
        .O(obstacle_led_i_20_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    obstacle_led_i_21
       (.I0(p_3_in[1]),
        .I1(\threshold_mm_reg_n_0_[1] ),
        .I2(p_3_in[0]),
        .I3(\threshold_mm_reg_n_0_[0] ),
        .O(obstacle_led_i_21_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_6
       (.I0(\threshold_mm_reg_n_0_[14] ),
        .I1(p_3_in[14]),
        .I2(p_3_in[15]),
        .I3(\threshold_mm_reg_n_0_[15] ),
        .O(obstacle_led_i_6_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_7
       (.I0(\threshold_mm_reg_n_0_[12] ),
        .I1(p_3_in[12]),
        .I2(p_3_in[13]),
        .I3(\threshold_mm_reg_n_0_[13] ),
        .O(obstacle_led_i_7_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_8
       (.I0(\threshold_mm_reg_n_0_[10] ),
        .I1(p_3_in[10]),
        .I2(p_3_in[11]),
        .I3(\threshold_mm_reg_n_0_[11] ),
        .O(obstacle_led_i_8_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    obstacle_led_i_9
       (.I0(\threshold_mm_reg_n_0_[8] ),
        .I1(p_3_in[8]),
        .I2(p_3_in[9]),
        .I3(\threshold_mm_reg_n_0_[9] ),
        .O(obstacle_led_i_9_n_0));
  FDRE obstacle_led_reg
       (.C(clk),
        .CE(1'b1),
        .D(input_fifo_n_42),
        .Q(obstacle_led),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 obstacle_led_reg_i_4
       (.CI(obstacle_led_reg_i_5_n_0),
        .CO({obstacle_led_reg_i_4_n_0,obstacle_led_reg_i_4_n_1,obstacle_led_reg_i_4_n_2,obstacle_led_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({obstacle_led_i_6_n_0,obstacle_led_i_7_n_0,obstacle_led_i_8_n_0,obstacle_led_i_9_n_0}),
        .O(NLW_obstacle_led_reg_i_4_O_UNCONNECTED[3:0]),
        .S({obstacle_led_i_10_n_0,obstacle_led_i_11_n_0,obstacle_led_i_12_n_0,obstacle_led_i_13_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 obstacle_led_reg_i_5
       (.CI(1'b0),
        .CO({obstacle_led_reg_i_5_n_0,obstacle_led_reg_i_5_n_1,obstacle_led_reg_i_5_n_2,obstacle_led_reg_i_5_n_3}),
        .CYINIT(1'b1),
        .DI({obstacle_led_i_14_n_0,obstacle_led_i_15_n_0,obstacle_led_i_16_n_0,obstacle_led_i_17_n_0}),
        .O(NLW_obstacle_led_reg_i_5_O_UNCONNECTED[3:0]),
        .S({obstacle_led_i_18_n_0,obstacle_led_i_19_n_0,obstacle_led_i_20_n_0,obstacle_led_i_21_n_0}));
  lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0 output_fifo
       (.CO(\min_distance_reg[2][15]_i_5_n_0 ),
        .D(p_2_in__0),
        .E(output_fifo_n_4),
        .O({\blocked_cycles_reg[28]_i_6_n_5 ,\blocked_cycles_reg[28]_i_6_n_6 ,\blocked_cycles_reg[28]_i_6_n_7 }),
        .P(RESIZE0_in),
        .Q(valid_count__0[0]),
        .angle0(angle0),
        .angle01(angle01),
        .blocked_cycles_reg(blocked_cycles_reg),
        .\blocked_cycles_reg[0] ({output_fifo_n_146,output_fifo_n_147,output_fifo_n_148,output_fifo_n_149}),
        .\blocked_cycles_reg[11] ({output_fifo_n_154,output_fifo_n_155,output_fifo_n_156,output_fifo_n_157}),
        .\blocked_cycles_reg[11]_0 ({\blocked_cycles_reg[4]_i_6_n_4 ,\blocked_cycles_reg[4]_i_6_n_5 ,\blocked_cycles_reg[4]_i_6_n_6 ,\blocked_cycles_reg[4]_i_6_n_7 }),
        .\blocked_cycles_reg[15] ({output_fifo_n_158,output_fifo_n_159,output_fifo_n_160,output_fifo_n_161}),
        .\blocked_cycles_reg[15]_0 ({\blocked_cycles_reg[8]_i_6_n_4 ,\blocked_cycles_reg[8]_i_6_n_5 ,\blocked_cycles_reg[8]_i_6_n_6 ,\blocked_cycles_reg[8]_i_6_n_7 }),
        .\blocked_cycles_reg[19] ({output_fifo_n_162,output_fifo_n_163,output_fifo_n_164,output_fifo_n_165}),
        .\blocked_cycles_reg[19]_0 ({\blocked_cycles_reg[12]_i_6_n_4 ,\blocked_cycles_reg[12]_i_6_n_5 ,\blocked_cycles_reg[12]_i_6_n_6 ,\blocked_cycles_reg[12]_i_6_n_7 }),
        .\blocked_cycles_reg[23] ({output_fifo_n_166,output_fifo_n_167,output_fifo_n_168,output_fifo_n_169}),
        .\blocked_cycles_reg[23]_0 ({\blocked_cycles_reg[16]_i_6_n_4 ,\blocked_cycles_reg[16]_i_6_n_5 ,\blocked_cycles_reg[16]_i_6_n_6 ,\blocked_cycles_reg[16]_i_6_n_7 }),
        .\blocked_cycles_reg[27] ({output_fifo_n_170,output_fifo_n_171,output_fifo_n_172,output_fifo_n_173}),
        .\blocked_cycles_reg[27]_0 ({\blocked_cycles_reg[20]_i_6_n_4 ,\blocked_cycles_reg[20]_i_6_n_5 ,\blocked_cycles_reg[20]_i_6_n_6 ,\blocked_cycles_reg[20]_i_6_n_7 }),
        .\blocked_cycles_reg[31] ({output_fifo_n_174,output_fifo_n_175,output_fifo_n_176,output_fifo_n_177}),
        .\blocked_cycles_reg[31]_0 ({\blocked_cycles_reg[24]_i_6_n_4 ,\blocked_cycles_reg[24]_i_6_n_5 ,\blocked_cycles_reg[24]_i_6_n_6 ,\blocked_cycles_reg[24]_i_6_n_7 }),
        .\blocked_cycles_reg[7] ({output_fifo_n_150,output_fifo_n_151,output_fifo_n_152,output_fifo_n_153}),
        .\blocked_cycles_reg[7]_0 ({\blocked_cycles_reg[0]_i_8_n_4 ,\blocked_cycles_reg[0]_i_8_n_5 ,\blocked_cycles_reg[0]_i_8_n_6 ,\blocked_cycles_reg[0]_i_8_n_7 }),
        .clk(clk),
        .coeff1(coeff1),
        .command_error114_out(command_error114_out),
        .command_word({command_word[27:25],command_word[15:13],command_word[2],command_word[0]}),
        .\command_word[0] (p_1_in),
        .\command_word[29] (output_fifo_n_6),
        .\command_word[29]_0 (output_fifo_n_7),
        .\command_word[30] (output_fifo_n_3),
        .\command_word[30]_0 (threshold_mm),
        .\command_word[30]_1 (output_fifo_n_38),
        .\command_word[30]_2 (output_fifo_n_92),
        .\command_word[30]_3 (output_fifo_n_94),
        .\command_word[30]_4 (output_fifo_n_97),
        .\count_reg[3]_0 (status_word[9]),
        .\count_reg[4]_0 (output_fifo_n_5),
        .\count_reg[4]_1 ({output_fifo_n_25,output_fifo_n_26,output_fifo_n_27,output_fifo_n_28,output_fifo_n_29}),
        .\count_reg[4]_2 ({output_fifo_n_30,output_fifo_n_31,output_fifo_n_32,output_fifo_n_33,output_fifo_n_34}),
        .in_available(in_available),
        .in_read(in_read),
        .input_peak(input_peak),
        .\input_peak_reg[4] (input_used),
        .memory_reg_0_15_12_17_0(RESIZE),
        .memory_reg_0_15_30_33_i_5_0({\threshold_mm_reg_n_0_[15] ,\threshold_mm_reg_n_0_[14] ,\threshold_mm_reg_n_0_[13] ,\threshold_mm_reg_n_0_[12] ,\threshold_mm_reg_n_0_[11] ,\threshold_mm_reg_n_0_[10] ,\threshold_mm_reg_n_0_[9] ,\threshold_mm_reg_n_0_[8] ,\threshold_mm_reg_n_0_[7] ,\threshold_mm_reg_n_0_[6] ,\threshold_mm_reg_n_0_[5] ,\threshold_mm_reg_n_0_[4] ,\threshold_mm_reg_n_0_[3] ,\threshold_mm_reg_n_0_[2] ,\threshold_mm_reg_n_0_[1] ,\threshold_mm_reg_n_0_[0] }),
        .\meta2[in_range] (\meta2[in_range] ),
        .\meta2_reg[distance_mm][15] (\min_distance[3]_1 ),
        .\meta2_reg[in_range]__0 (\meta2_reg[in_range]__0 ),
        .\meta2_reg[sector][0] (output_fifo_n_96),
        .\meta2_reg[sector][1] (output_fifo_n_75),
        .\meta2_reg[sector][1]_0 (output_fifo_n_93),
        .\meta2_reg[sector][1]_1 (output_fifo_n_95),
        .\min_distance_reg[1][0] ({\meta2_reg[sector_n_0_][1] ,\meta2_reg[sector_n_0_][0] }),
        .\min_distance_reg[3][15] (\meta2_reg[distance_mm] ),
        .\output_peak_reg[0] (data5[20:16]),
        .pending(pending),
        .plusOp(plusOp),
        .rejected_count_reg(rejected_count_reg),
        .\rejected_count_reg[0] ({output_fifo_n_98,output_fifo_n_99,output_fifo_n_100,output_fifo_n_101}),
        .\rejected_count_reg[0]_0 (scan_active_reg_0),
        .\rejected_count_reg[11] ({output_fifo_n_106,output_fifo_n_107,output_fifo_n_108,output_fifo_n_109}),
        .\rejected_count_reg[11]_0 ({\rejected_count_reg[4]_i_6_n_4 ,\rejected_count_reg[4]_i_6_n_5 ,\rejected_count_reg[4]_i_6_n_6 ,\rejected_count_reg[4]_i_6_n_7 }),
        .\rejected_count_reg[15] ({output_fifo_n_110,output_fifo_n_111,output_fifo_n_112,output_fifo_n_113}),
        .\rejected_count_reg[15]_0 ({\rejected_count_reg[12]_i_6_n_5 ,\rejected_count_reg[12]_i_6_n_6 ,\rejected_count_reg[12]_i_6_n_7 }),
        .\rejected_count_reg[15]_1 ({\rejected_count_reg[8]_i_6_n_4 ,\rejected_count_reg[8]_i_6_n_5 ,\rejected_count_reg[8]_i_6_n_6 ,\rejected_count_reg[8]_i_6_n_7 }),
        .\rejected_count_reg[7] ({output_fifo_n_102,output_fifo_n_103,output_fifo_n_104,output_fifo_n_105}),
        .\rejected_count_reg[7]_0 ({\rejected_count_reg[0]_i_8_n_4 ,\rejected_count_reg[0]_i_8_n_5 ,\rejected_count_reg[0]_i_8_n_6 ,\rejected_count_reg[0]_i_8_n_7 }),
        .reset_n(reset_n),
        .scan_active_reg(output_fifo_n_37),
        .scan_active_reg_0(output_fifo_n_74),
        .scan_active_reg_1(output_fifo_n_180),
        .stage0_valid(stage0_valid),
        .stage0_valid_reg(output_fifo_n_178),
        .stage1_valid(stage1_valid),
        .stage1_valid_reg(output_fifo_n_179),
        .stage2_valid(stage2_valid),
        .stage2_valid_reg(output_fifo_n_0),
        .status_word(status_word[1:0]),
        .\threshold_mm_reg[0] (\threshold_mm[15]_i_4_n_0 ),
        .\threshold_mm_reg[0]_0 (\threshold_mm[15]_i_5_n_0 ),
        .used(output_used),
        .work_cycles_reg(work_cycles_reg),
        .\work_cycles_reg[0] ({output_fifo_n_114,output_fifo_n_115,output_fifo_n_116,output_fifo_n_117}),
        .\work_cycles_reg[11] ({output_fifo_n_122,output_fifo_n_123,output_fifo_n_124,output_fifo_n_125}),
        .\work_cycles_reg[11]_0 ({\work_cycles_reg[4]_i_6_n_4 ,\work_cycles_reg[4]_i_6_n_5 ,\work_cycles_reg[4]_i_6_n_6 ,\work_cycles_reg[4]_i_6_n_7 }),
        .\work_cycles_reg[15] ({output_fifo_n_126,output_fifo_n_127,output_fifo_n_128,output_fifo_n_129}),
        .\work_cycles_reg[15]_0 ({\work_cycles_reg[8]_i_6_n_4 ,\work_cycles_reg[8]_i_6_n_5 ,\work_cycles_reg[8]_i_6_n_6 ,\work_cycles_reg[8]_i_6_n_7 }),
        .\work_cycles_reg[19] ({output_fifo_n_130,output_fifo_n_131,output_fifo_n_132,output_fifo_n_133}),
        .\work_cycles_reg[19]_0 ({\work_cycles_reg[12]_i_6_n_4 ,\work_cycles_reg[12]_i_6_n_5 ,\work_cycles_reg[12]_i_6_n_6 ,\work_cycles_reg[12]_i_6_n_7 }),
        .\work_cycles_reg[23] ({output_fifo_n_134,output_fifo_n_135,output_fifo_n_136,output_fifo_n_137}),
        .\work_cycles_reg[23]_0 ({\work_cycles_reg[16]_i_6_n_4 ,\work_cycles_reg[16]_i_6_n_5 ,\work_cycles_reg[16]_i_6_n_6 ,\work_cycles_reg[16]_i_6_n_7 }),
        .\work_cycles_reg[27] ({output_fifo_n_138,output_fifo_n_139,output_fifo_n_140,output_fifo_n_141}),
        .\work_cycles_reg[27]_0 ({\work_cycles_reg[20]_i_6_n_4 ,\work_cycles_reg[20]_i_6_n_5 ,\work_cycles_reg[20]_i_6_n_6 ,\work_cycles_reg[20]_i_6_n_7 }),
        .\work_cycles_reg[31] ({output_fifo_n_142,output_fifo_n_143,output_fifo_n_144,output_fifo_n_145}),
        .\work_cycles_reg[31]_0 ({\work_cycles_reg[28]_i_6_n_5 ,\work_cycles_reg[28]_i_6_n_6 ,\work_cycles_reg[28]_i_6_n_7 }),
        .\work_cycles_reg[31]_1 ({\work_cycles_reg[24]_i_6_n_4 ,\work_cycles_reg[24]_i_6_n_5 ,\work_cycles_reg[24]_i_6_n_6 ,\work_cycles_reg[24]_i_6_n_7 }),
        .\work_cycles_reg[7] ({output_fifo_n_118,output_fifo_n_119,output_fifo_n_120,output_fifo_n_121}),
        .\work_cycles_reg[7]_0 ({\work_cycles_reg[0]_i_9_n_4 ,\work_cycles_reg[0]_i_9_n_5 ,\work_cycles_reg[0]_i_9_n_6 ,\work_cycles_reg[0]_i_9_n_7 }),
        .\xy_word_reg[0] (\xy_word[31]_i_6_n_0 ),
        .\xy_word_reg[0]_0 (\xy_word[0]_i_2_n_0 ),
        .\xy_word_reg[10] (\xy_word[10]_i_2_n_0 ),
        .\xy_word_reg[11] (\xy_word[11]_i_2_n_0 ),
        .\xy_word_reg[12] (\xy_word[12]_i_2_n_0 ),
        .\xy_word_reg[13] (\xy_word[13]_i_2_n_0 ),
        .\xy_word_reg[14] (\xy_word[14]_i_2_n_0 ),
        .\xy_word_reg[15] (\xy_word[15]_i_2_n_0 ),
        .\xy_word_reg[16] (\xy_word[16]_i_2_n_0 ),
        .\xy_word_reg[17] (\xy_word[17]_i_2_n_0 ),
        .\xy_word_reg[18] (\xy_word[18]_i_2_n_0 ),
        .\xy_word_reg[19] (\xy_word[19]_i_2_n_0 ),
        .\xy_word_reg[1] (\xy_word[1]_i_2_n_0 ),
        .\xy_word_reg[20] (\xy_word[20]_i_2_n_0 ),
        .\xy_word_reg[21] (\xy_word[21]_i_2_n_0 ),
        .\xy_word_reg[22] (\xy_word[22]_i_2_n_0 ),
        .\xy_word_reg[23] (\xy_word[23]_i_2_n_0 ),
        .\xy_word_reg[24] (\xy_word[24]_i_2_n_0 ),
        .\xy_word_reg[25] (\xy_word[25]_i_2_n_0 ),
        .\xy_word_reg[26] (\xy_word[26]_i_2_n_0 ),
        .\xy_word_reg[27] (\xy_word[27]_i_2_n_0 ),
        .\xy_word_reg[28] (\xy_word[28]_i_2_n_0 ),
        .\xy_word_reg[29] (\xy_word[29]_i_2_n_0 ),
        .\xy_word_reg[2] (\xy_word[2]_i_2_n_0 ),
        .\xy_word_reg[30] (\xy_word[30]_i_2_n_0 ),
        .\xy_word_reg[31] (\xy_word[31]_i_7_n_0 ),
        .\xy_word_reg[3] (\xy_word[3]_i_2_n_0 ),
        .\xy_word_reg[4] (\xy_word[4]_i_2_n_0 ),
        .\xy_word_reg[5] (\xy_word[5]_i_2_n_0 ),
        .\xy_word_reg[6] (\xy_word[6]_i_2_n_0 ),
        .\xy_word_reg[7] (\xy_word[7]_i_2_n_0 ),
        .\xy_word_reg[8] (\xy_word[8]_i_2_n_0 ),
        .\xy_word_reg[9] (\xy_word[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \output_peak_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_94),
        .D(output_fifo_n_29),
        .Q(data5[16]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \output_peak_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_94),
        .D(output_fifo_n_28),
        .Q(data5[17]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \output_peak_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_94),
        .D(output_fifo_n_27),
        .Q(data5[18]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \output_peak_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_94),
        .D(output_fifo_n_26),
        .Q(data5[19]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \output_peak_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_94),
        .D(output_fifo_n_25),
        .Q(data5[20]),
        .R(clear));
  FDRE \rejected_count_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_101),
        .Q(rejected_count_reg[0]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rejected_count_reg[0]_i_8 
       (.CI(1'b0),
        .CO({\rejected_count_reg[0]_i_8_n_0 ,\rejected_count_reg[0]_i_8_n_1 ,\rejected_count_reg[0]_i_8_n_2 ,\rejected_count_reg[0]_i_8_n_3 }),
        .CYINIT(rejected_count_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rejected_count_reg[0]_i_8_n_4 ,\rejected_count_reg[0]_i_8_n_5 ,\rejected_count_reg[0]_i_8_n_6 ,\rejected_count_reg[0]_i_8_n_7 }),
        .S(rejected_count_reg[4:1]));
  FDRE \rejected_count_reg[10] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_107),
        .Q(rejected_count_reg[10]),
        .R(clear));
  FDRE \rejected_count_reg[11] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_106),
        .Q(rejected_count_reg[11]),
        .R(clear));
  FDRE \rejected_count_reg[12] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_113),
        .Q(rejected_count_reg[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rejected_count_reg[12]_i_6 
       (.CI(\rejected_count_reg[8]_i_6_n_0 ),
        .CO({\NLW_rejected_count_reg[12]_i_6_CO_UNCONNECTED [3:2],\rejected_count_reg[12]_i_6_n_2 ,\rejected_count_reg[12]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_rejected_count_reg[12]_i_6_O_UNCONNECTED [3],\rejected_count_reg[12]_i_6_n_5 ,\rejected_count_reg[12]_i_6_n_6 ,\rejected_count_reg[12]_i_6_n_7 }),
        .S({1'b0,rejected_count_reg[15:13]}));
  FDRE \rejected_count_reg[13] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_112),
        .Q(rejected_count_reg[13]),
        .R(clear));
  FDRE \rejected_count_reg[14] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_111),
        .Q(rejected_count_reg[14]),
        .R(clear));
  FDRE \rejected_count_reg[15] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_110),
        .Q(rejected_count_reg[15]),
        .R(clear));
  FDRE \rejected_count_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_100),
        .Q(rejected_count_reg[1]),
        .R(clear));
  FDRE \rejected_count_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_99),
        .Q(rejected_count_reg[2]),
        .R(clear));
  FDRE \rejected_count_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_98),
        .Q(rejected_count_reg[3]),
        .R(clear));
  FDRE \rejected_count_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_105),
        .Q(rejected_count_reg[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rejected_count_reg[4]_i_6 
       (.CI(\rejected_count_reg[0]_i_8_n_0 ),
        .CO({\rejected_count_reg[4]_i_6_n_0 ,\rejected_count_reg[4]_i_6_n_1 ,\rejected_count_reg[4]_i_6_n_2 ,\rejected_count_reg[4]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rejected_count_reg[4]_i_6_n_4 ,\rejected_count_reg[4]_i_6_n_5 ,\rejected_count_reg[4]_i_6_n_6 ,\rejected_count_reg[4]_i_6_n_7 }),
        .S(rejected_count_reg[8:5]));
  FDRE \rejected_count_reg[5] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_104),
        .Q(rejected_count_reg[5]),
        .R(clear));
  FDRE \rejected_count_reg[6] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_103),
        .Q(rejected_count_reg[6]),
        .R(clear));
  FDRE \rejected_count_reg[7] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_102),
        .Q(rejected_count_reg[7]),
        .R(clear));
  FDRE \rejected_count_reg[8] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_109),
        .Q(rejected_count_reg[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rejected_count_reg[8]_i_6 
       (.CI(\rejected_count_reg[4]_i_6_n_0 ),
        .CO({\rejected_count_reg[8]_i_6_n_0 ,\rejected_count_reg[8]_i_6_n_1 ,\rejected_count_reg[8]_i_6_n_2 ,\rejected_count_reg[8]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rejected_count_reg[8]_i_6_n_4 ,\rejected_count_reg[8]_i_6_n_5 ,\rejected_count_reg[8]_i_6_n_6 ,\rejected_count_reg[8]_i_6_n_7 }),
        .S(rejected_count_reg[12:9]));
  FDRE \rejected_count_reg[9] 
       (.C(clk),
        .CE(output_fifo_n_5),
        .D(output_fifo_n_108),
        .Q(rejected_count_reg[9]),
        .R(clear));
  FDRE scan_active_reg
       (.C(clk),
        .CE(1'b1),
        .D(input_fifo_n_41),
        .Q(scan_active_reg_0),
        .R(1'b0));
  FDRE stage0_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(output_fifo_n_178),
        .Q(stage0_valid),
        .R(1'b0));
  FDRE stage1_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(output_fifo_n_179),
        .Q(stage1_valid),
        .R(1'b0));
  FDRE stage2_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(output_fifo_n_180),
        .Q(stage2_valid),
        .R(1'b0));
  lidar_system_lidar_accel_0_0_lidar_guidance steering
       (.O38(steering_n_5),
        .Q(p_2_in),
        .clk(clk),
        .\decision_reg[2]_0 (output_fifo_n_3),
        .\min_distance_reg[0][2] (steering_n_6),
        .p_3_in(p_3_in),
        .\reason[1]_i_18_0 (steering_n_7),
        .\reason_reg[1]_0 (input_fifo_n_31),
        .\reason_reg[1]_i_3_0 ({\threshold_mm_reg_n_0_[15] ,\threshold_mm_reg_n_0_[14] ,\threshold_mm_reg_n_0_[13] ,\threshold_mm_reg_n_0_[12] ,\threshold_mm_reg_n_0_[11] ,\threshold_mm_reg_n_0_[10] ,\threshold_mm_reg_n_0_[9] ,\threshold_mm_reg_n_0_[8] ,\threshold_mm_reg_n_0_[7] ,\threshold_mm_reg_n_0_[6] ,\threshold_mm_reg_n_0_[5] ,\threshold_mm_reg_n_0_[4] ,\threshold_mm_reg_n_0_[3] ,\threshold_mm_reg_n_0_[2] ,\threshold_mm_reg_n_0_[1] ,\threshold_mm_reg_n_0_[0] }),
        .scan_complete(scan_complete),
        .status_word(status_word[6:2]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \threshold_mm[15]_i_10 
       (.I0(command_word[7]),
        .I1(command_word[6]),
        .I2(command_word[5]),
        .O(\threshold_mm[15]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \threshold_mm[15]_i_11 
       (.I0(command_word[2]),
        .I1(command_word[4]),
        .I2(command_word[3]),
        .I3(command_word[1]),
        .I4(command_word[0]),
        .O(\threshold_mm[15]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h888888888888888F)) 
    \threshold_mm[15]_i_4 
       (.I0(command_word[12]),
        .I1(command_word[13]),
        .I2(\threshold_mm[15]_i_6_n_0 ),
        .I3(\threshold_mm[15]_i_7_n_0 ),
        .I4(\threshold_mm[15]_i_8_n_0 ),
        .I5(\threshold_mm[15]_i_9_n_0 ),
        .O(\threshold_mm[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF7FFF7FFF7F7F)) 
    \threshold_mm[15]_i_5 
       (.I0(command_word[9]),
        .I1(command_word[10]),
        .I2(command_word[11]),
        .I3(command_word[8]),
        .I4(\threshold_mm[15]_i_10_n_0 ),
        .I5(\threshold_mm[15]_i_11_n_0 ),
        .O(\threshold_mm[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \threshold_mm[15]_i_6 
       (.I0(command_word[9]),
        .I1(command_word[10]),
        .O(\threshold_mm[15]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h88888880)) 
    \threshold_mm[15]_i_7 
       (.I0(command_word[6]),
        .I1(command_word[5]),
        .I2(command_word[3]),
        .I3(command_word[4]),
        .I4(command_word[2]),
        .O(\threshold_mm[15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \threshold_mm[15]_i_8 
       (.I0(command_word[14]),
        .I1(command_word[13]),
        .I2(command_word[12]),
        .I3(command_word[11]),
        .O(\threshold_mm[15]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \threshold_mm[15]_i_9 
       (.I0(command_word[8]),
        .I1(command_word[7]),
        .I2(command_word[15]),
        .O(\threshold_mm[15]_i_9_n_0 ));
  FDRE \threshold_mm_reg[0] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[0]),
        .Q(\threshold_mm_reg_n_0_[0] ),
        .R(clear));
  FDRE \threshold_mm_reg[10] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[10]),
        .Q(\threshold_mm_reg_n_0_[10] ),
        .R(clear));
  FDRE \threshold_mm_reg[11] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[11]),
        .Q(\threshold_mm_reg_n_0_[11] ),
        .R(clear));
  FDRE \threshold_mm_reg[12] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[12]),
        .Q(\threshold_mm_reg_n_0_[12] ),
        .R(clear));
  FDRE \threshold_mm_reg[13] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[13]),
        .Q(\threshold_mm_reg_n_0_[13] ),
        .R(clear));
  FDRE \threshold_mm_reg[14] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[14]),
        .Q(\threshold_mm_reg_n_0_[14] ),
        .R(clear));
  FDRE \threshold_mm_reg[15] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[15]),
        .Q(\threshold_mm_reg_n_0_[15] ),
        .R(clear));
  FDRE \threshold_mm_reg[1] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[1]),
        .Q(\threshold_mm_reg_n_0_[1] ),
        .R(clear));
  FDSE \threshold_mm_reg[2] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[2]),
        .Q(\threshold_mm_reg_n_0_[2] ),
        .S(clear));
  FDSE \threshold_mm_reg[3] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[3]),
        .Q(\threshold_mm_reg_n_0_[3] ),
        .S(clear));
  FDSE \threshold_mm_reg[4] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[4]),
        .Q(\threshold_mm_reg_n_0_[4] ),
        .S(clear));
  FDSE \threshold_mm_reg[5] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[5]),
        .Q(\threshold_mm_reg_n_0_[5] ),
        .S(clear));
  FDRE \threshold_mm_reg[6] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[6]),
        .Q(\threshold_mm_reg_n_0_[6] ),
        .R(clear));
  FDSE \threshold_mm_reg[7] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[7]),
        .Q(\threshold_mm_reg_n_0_[7] ),
        .S(clear));
  FDRE \threshold_mm_reg[8] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[8]),
        .Q(\threshold_mm_reg_n_0_[8] ),
        .R(clear));
  FDSE \threshold_mm_reg[9] 
       (.C(clk),
        .CE(threshold_mm),
        .D(command_word[9]),
        .Q(\threshold_mm_reg_n_0_[9] ),
        .S(clear));
  FDRE \valid_count_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[0]),
        .Q(valid_count__0[0]),
        .R(clear));
  FDRE \valid_count_reg[10] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[10]),
        .Q(valid_count__0[10]),
        .R(clear));
  FDRE \valid_count_reg[11] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[11]),
        .Q(valid_count__0[11]),
        .R(clear));
  FDRE \valid_count_reg[12] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[12]),
        .Q(valid_count__0[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[12]_i_2 
       (.CI(\valid_count_reg[8]_i_2_n_0 ),
        .CO({\valid_count_reg[12]_i_2_n_0 ,\valid_count_reg[12]_i_2_n_1 ,\valid_count_reg[12]_i_2_n_2 ,\valid_count_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[12:9]),
        .S(valid_count__0[12:9]));
  FDRE \valid_count_reg[13] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[13]),
        .Q(valid_count__0[13]),
        .R(clear));
  FDRE \valid_count_reg[14] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[14]),
        .Q(valid_count__0[14]),
        .R(clear));
  FDRE \valid_count_reg[15] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[15]),
        .Q(valid_count__0[15]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[15]_i_3 
       (.CI(\valid_count_reg[12]_i_2_n_0 ),
        .CO({\NLW_valid_count_reg[15]_i_3_CO_UNCONNECTED [3:2],\valid_count_reg[15]_i_3_n_2 ,\valid_count_reg[15]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_valid_count_reg[15]_i_3_O_UNCONNECTED [3],plusOp[15:13]}),
        .S({1'b0,valid_count__0[15:13]}));
  FDRE \valid_count_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[1]),
        .Q(valid_count__0[1]),
        .R(clear));
  FDRE \valid_count_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[2]),
        .Q(valid_count__0[2]),
        .R(clear));
  FDRE \valid_count_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[3]),
        .Q(valid_count__0[3]),
        .R(clear));
  FDRE \valid_count_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[4]),
        .Q(valid_count__0[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\valid_count_reg[4]_i_2_n_0 ,\valid_count_reg[4]_i_2_n_1 ,\valid_count_reg[4]_i_2_n_2 ,\valid_count_reg[4]_i_2_n_3 }),
        .CYINIT(valid_count__0[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[4:1]),
        .S(valid_count__0[4:1]));
  FDRE \valid_count_reg[5] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[5]),
        .Q(valid_count__0[5]),
        .R(clear));
  FDRE \valid_count_reg[6] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[6]),
        .Q(valid_count__0[6]),
        .R(clear));
  FDRE \valid_count_reg[7] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[7]),
        .Q(valid_count__0[7]),
        .R(clear));
  FDRE \valid_count_reg[8] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[8]),
        .Q(valid_count__0[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[8]_i_2 
       (.CI(\valid_count_reg[4]_i_2_n_0 ),
        .CO({\valid_count_reg[8]_i_2_n_0 ,\valid_count_reg[8]_i_2_n_1 ,\valid_count_reg[8]_i_2_n_2 ,\valid_count_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[8:5]),
        .S(valid_count__0[8:5]));
  FDRE \valid_count_reg[9] 
       (.C(clk),
        .CE(output_fifo_n_4),
        .D(p_2_in__0[9]),
        .Q(valid_count__0[9]),
        .R(clear));
  FDRE \work_cycles_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_117),
        .Q(work_cycles_reg[0]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[0]_i_9 
       (.CI(1'b0),
        .CO({\work_cycles_reg[0]_i_9_n_0 ,\work_cycles_reg[0]_i_9_n_1 ,\work_cycles_reg[0]_i_9_n_2 ,\work_cycles_reg[0]_i_9_n_3 }),
        .CYINIT(work_cycles_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[0]_i_9_n_4 ,\work_cycles_reg[0]_i_9_n_5 ,\work_cycles_reg[0]_i_9_n_6 ,\work_cycles_reg[0]_i_9_n_7 }),
        .S(work_cycles_reg[4:1]));
  FDRE \work_cycles_reg[10] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_123),
        .Q(work_cycles_reg[10]),
        .R(clear));
  FDRE \work_cycles_reg[11] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_122),
        .Q(work_cycles_reg[11]),
        .R(clear));
  FDRE \work_cycles_reg[12] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_129),
        .Q(work_cycles_reg[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[12]_i_6 
       (.CI(\work_cycles_reg[8]_i_6_n_0 ),
        .CO({\work_cycles_reg[12]_i_6_n_0 ,\work_cycles_reg[12]_i_6_n_1 ,\work_cycles_reg[12]_i_6_n_2 ,\work_cycles_reg[12]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[12]_i_6_n_4 ,\work_cycles_reg[12]_i_6_n_5 ,\work_cycles_reg[12]_i_6_n_6 ,\work_cycles_reg[12]_i_6_n_7 }),
        .S(work_cycles_reg[16:13]));
  FDRE \work_cycles_reg[13] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_128),
        .Q(work_cycles_reg[13]),
        .R(clear));
  FDRE \work_cycles_reg[14] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_127),
        .Q(work_cycles_reg[14]),
        .R(clear));
  FDRE \work_cycles_reg[15] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_126),
        .Q(work_cycles_reg[15]),
        .R(clear));
  FDRE \work_cycles_reg[16] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_133),
        .Q(work_cycles_reg[16]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[16]_i_6 
       (.CI(\work_cycles_reg[12]_i_6_n_0 ),
        .CO({\work_cycles_reg[16]_i_6_n_0 ,\work_cycles_reg[16]_i_6_n_1 ,\work_cycles_reg[16]_i_6_n_2 ,\work_cycles_reg[16]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[16]_i_6_n_4 ,\work_cycles_reg[16]_i_6_n_5 ,\work_cycles_reg[16]_i_6_n_6 ,\work_cycles_reg[16]_i_6_n_7 }),
        .S(work_cycles_reg[20:17]));
  FDRE \work_cycles_reg[17] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_132),
        .Q(work_cycles_reg[17]),
        .R(clear));
  FDRE \work_cycles_reg[18] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_131),
        .Q(work_cycles_reg[18]),
        .R(clear));
  FDRE \work_cycles_reg[19] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_130),
        .Q(work_cycles_reg[19]),
        .R(clear));
  FDRE \work_cycles_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_116),
        .Q(work_cycles_reg[1]),
        .R(clear));
  FDRE \work_cycles_reg[20] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_137),
        .Q(work_cycles_reg[20]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[20]_i_6 
       (.CI(\work_cycles_reg[16]_i_6_n_0 ),
        .CO({\work_cycles_reg[20]_i_6_n_0 ,\work_cycles_reg[20]_i_6_n_1 ,\work_cycles_reg[20]_i_6_n_2 ,\work_cycles_reg[20]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[20]_i_6_n_4 ,\work_cycles_reg[20]_i_6_n_5 ,\work_cycles_reg[20]_i_6_n_6 ,\work_cycles_reg[20]_i_6_n_7 }),
        .S(work_cycles_reg[24:21]));
  FDRE \work_cycles_reg[21] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_136),
        .Q(work_cycles_reg[21]),
        .R(clear));
  FDRE \work_cycles_reg[22] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_135),
        .Q(work_cycles_reg[22]),
        .R(clear));
  FDRE \work_cycles_reg[23] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_134),
        .Q(work_cycles_reg[23]),
        .R(clear));
  FDRE \work_cycles_reg[24] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_141),
        .Q(work_cycles_reg[24]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[24]_i_6 
       (.CI(\work_cycles_reg[20]_i_6_n_0 ),
        .CO({\work_cycles_reg[24]_i_6_n_0 ,\work_cycles_reg[24]_i_6_n_1 ,\work_cycles_reg[24]_i_6_n_2 ,\work_cycles_reg[24]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[24]_i_6_n_4 ,\work_cycles_reg[24]_i_6_n_5 ,\work_cycles_reg[24]_i_6_n_6 ,\work_cycles_reg[24]_i_6_n_7 }),
        .S(work_cycles_reg[28:25]));
  FDRE \work_cycles_reg[25] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_140),
        .Q(work_cycles_reg[25]),
        .R(clear));
  FDRE \work_cycles_reg[26] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_139),
        .Q(work_cycles_reg[26]),
        .R(clear));
  FDRE \work_cycles_reg[27] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_138),
        .Q(work_cycles_reg[27]),
        .R(clear));
  FDRE \work_cycles_reg[28] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_145),
        .Q(work_cycles_reg[28]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[28]_i_6 
       (.CI(\work_cycles_reg[24]_i_6_n_0 ),
        .CO({\NLW_work_cycles_reg[28]_i_6_CO_UNCONNECTED [3:2],\work_cycles_reg[28]_i_6_n_2 ,\work_cycles_reg[28]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_work_cycles_reg[28]_i_6_O_UNCONNECTED [3],\work_cycles_reg[28]_i_6_n_5 ,\work_cycles_reg[28]_i_6_n_6 ,\work_cycles_reg[28]_i_6_n_7 }),
        .S({1'b0,work_cycles_reg[31:29]}));
  FDRE \work_cycles_reg[29] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_144),
        .Q(work_cycles_reg[29]),
        .R(clear));
  FDRE \work_cycles_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_115),
        .Q(work_cycles_reg[2]),
        .R(clear));
  FDRE \work_cycles_reg[30] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_143),
        .Q(work_cycles_reg[30]),
        .R(clear));
  FDRE \work_cycles_reg[31] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_142),
        .Q(work_cycles_reg[31]),
        .R(clear));
  FDRE \work_cycles_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_114),
        .Q(work_cycles_reg[3]),
        .R(clear));
  FDRE \work_cycles_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_121),
        .Q(work_cycles_reg[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[4]_i_6 
       (.CI(\work_cycles_reg[0]_i_9_n_0 ),
        .CO({\work_cycles_reg[4]_i_6_n_0 ,\work_cycles_reg[4]_i_6_n_1 ,\work_cycles_reg[4]_i_6_n_2 ,\work_cycles_reg[4]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[4]_i_6_n_4 ,\work_cycles_reg[4]_i_6_n_5 ,\work_cycles_reg[4]_i_6_n_6 ,\work_cycles_reg[4]_i_6_n_7 }),
        .S(work_cycles_reg[8:5]));
  FDRE \work_cycles_reg[5] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_120),
        .Q(work_cycles_reg[5]),
        .R(clear));
  FDRE \work_cycles_reg[6] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_119),
        .Q(work_cycles_reg[6]),
        .R(clear));
  FDRE \work_cycles_reg[7] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_118),
        .Q(work_cycles_reg[7]),
        .R(clear));
  FDRE \work_cycles_reg[8] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_125),
        .Q(work_cycles_reg[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \work_cycles_reg[8]_i_6 
       (.CI(\work_cycles_reg[4]_i_6_n_0 ),
        .CO({\work_cycles_reg[8]_i_6_n_0 ,\work_cycles_reg[8]_i_6_n_1 ,\work_cycles_reg[8]_i_6_n_2 ,\work_cycles_reg[8]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\work_cycles_reg[8]_i_6_n_4 ,\work_cycles_reg[8]_i_6_n_5 ,\work_cycles_reg[8]_i_6_n_6 ,\work_cycles_reg[8]_i_6_n_7 }),
        .S(work_cycles_reg[12:9]));
  FDRE \work_cycles_reg[9] 
       (.C(clk),
        .CE(output_fifo_n_92),
        .D(output_fifo_n_124),
        .Q(work_cycles_reg[9]),
        .R(clear));
  DSP48E1 #(
    .ACASCREG(2),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    x_product_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sample_word[15:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_x_product_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({x_product_reg_i_1_n_0,x_product_reg_i_1_n_0,x_product_reg_i_1_n_0,x_product_reg_i_2_n_0,x_product_reg_i_3_n_0,x_product_reg_i_4_n_0,x_product_reg_i_5_n_0,x_product_reg_i_6_n_0,x_product_reg_i_7_n_0,x_product_reg_i_8_n_0,x_product_reg_i_9_n_0,x_product_reg_i_10_n_0,x_product_reg_i_11_n_0,x_product_reg_i_12_n_0,x_product_reg_i_13_n_0,x_product_reg_i_14_n_0,x_product_reg_i_15_n_0,x_product_reg_i_16_n_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_x_product_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_x_product_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_x_product_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(angle0),
        .CEA2(coeff1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(coeff1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(\meta2[in_range] ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_x_product_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_x_product_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_x_product_reg_P_UNCONNECTED[47:33],RESIZE[15],x_product_reg_n_74,x_product_reg_n_75,x_product_reg_n_76,RESIZE[14:0],x_product_reg_n_92,x_product_reg_n_93,x_product_reg_n_94,x_product_reg_n_95,x_product_reg_n_96,x_product_reg_n_97,x_product_reg_n_98,x_product_reg_n_99,x_product_reg_n_100,x_product_reg_n_101,x_product_reg_n_102,x_product_reg_n_103,x_product_reg_n_104,x_product_reg_n_105}),
        .PATTERNBDETECT(NLW_x_product_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_x_product_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_x_product_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_x_product_reg_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'h0F0F0F0F0F200020)) 
    x_product_reg_i_1
       (.I0(x_product_reg_i_17_n_0),
        .I1(\angle0_reg_n_0_[5] ),
        .I2(\angle0_reg_n_0_[8] ),
        .I3(\angle0_reg_n_0_[6] ),
        .I4(x_product_reg_i_18_n_0),
        .I5(\angle0_reg_n_0_[7] ),
        .O(x_product_reg_i_1_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_10
       (.I0(x_product_reg_i_40_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_41_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_42_n_0),
        .O(x_product_reg_i_10_n_0));
  LUT6 #(
    .INIT(64'h0206430356155416)) 
    x_product_reg_i_100
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_100_n_0));
  LUT6 #(
    .INIT(64'h50A2B112E6F54272)) 
    x_product_reg_i_101
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_101_n_0));
  LUT6 #(
    .INIT(64'h99DE9D496A297817)) 
    x_product_reg_i_102
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_102_n_0));
  LUT6 #(
    .INIT(64'h5466750BBB85A9DA)) 
    x_product_reg_i_103
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_103_n_0));
  LUT6 #(
    .INIT(64'hC995DDBB6221EC82)) 
    x_product_reg_i_104
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_104_n_0));
  LUT6 #(
    .INIT(64'h496C314F5287D804)) 
    x_product_reg_i_105
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_105_n_0));
  LUT6 #(
    .INIT(64'h4702101303040506)) 
    x_product_reg_i_106
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_106_n_0));
  LUT6 #(
    .INIT(64'hB3C2D0762617F3FC)) 
    x_product_reg_i_107
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_107_n_0));
  LUT6 #(
    .INIT(64'hDB8D786B5D39EF47)) 
    x_product_reg_i_108
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_108_n_0));
  LUT6 #(
    .INIT(64'h2E836389401F0C50)) 
    x_product_reg_i_109
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_109_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_11
       (.I0(x_product_reg_i_43_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_44_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_45_n_0),
        .O(x_product_reg_i_11_n_0));
  LUT6 #(
    .INIT(64'hD8798FBFCA3A1C40)) 
    x_product_reg_i_110
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_110_n_0));
  LUT6 #(
    .INIT(64'h7906818D614F46C4)) 
    x_product_reg_i_111
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_111_n_0));
  LUT6 #(
    .INIT(64'h5420142244555100)) 
    x_product_reg_i_112
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_112_n_0));
  LUT6 #(
    .INIT(64'h2961B4B6D4DFF557)) 
    x_product_reg_i_113
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_113_n_0));
  LUT6 #(
    .INIT(64'hDFFE1ACC5CEDAA76)) 
    x_product_reg_i_114
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_114_n_0));
  LUT6 #(
    .INIT(64'h5A3C521190259D48)) 
    x_product_reg_i_115
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_115_n_0));
  LUT6 #(
    .INIT(64'hBF2E1AAA0DBD7A44)) 
    x_product_reg_i_116
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_116_n_0));
  LUT6 #(
    .INIT(64'hBA2785C20178357C)) 
    x_product_reg_i_117
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_117_n_0));
  LUT6 #(
    .INIT(64'h0531055101354024)) 
    x_product_reg_i_118
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_118_n_0));
  LUT6 #(
    .INIT(64'hA1A3E2E3E9F7E9CF)) 
    x_product_reg_i_119
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_119_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_12
       (.I0(x_product_reg_i_46_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_47_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_48_n_0),
        .O(x_product_reg_i_12_n_0));
  LUT6 #(
    .INIT(64'h3B9AA39291D72A74)) 
    x_product_reg_i_120
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_120_n_0));
  LUT6 #(
    .INIT(64'hC6DA23865231ABC0)) 
    x_product_reg_i_121
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_121_n_0));
  LUT6 #(
    .INIT(64'hCE70A231262FC947)) 
    x_product_reg_i_122
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_122_n_0));
  LUT6 #(
    .INIT(64'hDA407CEEAD58FA77)) 
    x_product_reg_i_123
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_123_n_0));
  LUT6 #(
    .INIT(64'h4411510571137751)) 
    x_product_reg_i_124
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_124_n_0));
  LUT6 #(
    .INIT(64'hAF0246A14201AA72)) 
    x_product_reg_i_125
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_125_n_0));
  LUT6 #(
    .INIT(64'h0399A22212578997)) 
    x_product_reg_i_126
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_126_n_0));
  LUT6 #(
    .INIT(64'hEBEAEF579A3F0E26)) 
    x_product_reg_i_127
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_127_n_0));
  LUT6 #(
    .INIT(64'hD31D5D408BE0579F)) 
    x_product_reg_i_128
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_128_n_0));
  LUT6 #(
    .INIT(64'h7528BA8B714DE3BA)) 
    x_product_reg_i_129
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_129_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_13
       (.I0(x_product_reg_i_49_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_50_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_51_n_0),
        .O(x_product_reg_i_13_n_0));
  LUT6 #(
    .INIT(64'h4154226650517711)) 
    x_product_reg_i_130
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_130_n_0));
  LUT6 #(
    .INIT(64'h3D2FFDCAFBA6DC70)) 
    x_product_reg_i_131
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_131_n_0));
  LUT6 #(
    .INIT(64'h7CFBD64631272D87)) 
    x_product_reg_i_132
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_132_n_0));
  LUT6 #(
    .INIT(64'hBF5D0DFFC9117AAA)) 
    x_product_reg_i_133
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_133_n_0));
  LUT6 #(
    .INIT(64'h16319860FDAE81BB)) 
    x_product_reg_i_134
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_134_n_0));
  LUT6 #(
    .INIT(64'hAD08B0940D0D0CD2)) 
    x_product_reg_i_135
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_135_n_0));
  LUT6 #(
    .INIT(64'h1040450411511513)) 
    x_product_reg_i_136
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_136_n_0));
  LUT6 #(
    .INIT(64'h91551027D725B305)) 
    x_product_reg_i_137
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_137_n_0));
  LUT6 #(
    .INIT(64'h070676C360574A60)) 
    x_product_reg_i_138
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_138_n_0));
  LUT6 #(
    .INIT(64'h01AE7103AE2A6AAC)) 
    x_product_reg_i_139
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_139_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_14
       (.I0(x_product_reg_i_52_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_53_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_54_n_0),
        .O(x_product_reg_i_14_n_0));
  LUT6 #(
    .INIT(64'h0480C201C4600666)) 
    x_product_reg_i_140
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_140_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_15
       (.I0(x_product_reg_i_55_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_56_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_57_n_0),
        .O(x_product_reg_i_15_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_16
       (.I0(x_product_reg_i_58_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_59_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_60_n_0),
        .O(x_product_reg_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h007F)) 
    x_product_reg_i_17
       (.I0(\angle0_reg_n_0_[3] ),
        .I1(\angle0_reg_n_0_[1] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_17_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFA8880000)) 
    x_product_reg_i_18
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(x_product_reg_i_18_n_0));
  LUT6 #(
    .INIT(64'hCCCCCCCC80800300)) 
    x_product_reg_i_19
       (.I0(x_product_reg_i_61_n_0),
        .I1(\angle0_reg_n_0_[6] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(x_product_reg_i_62_n_0),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(x_product_reg_i_19_n_0));
  LUT6 #(
    .INIT(64'h00FF00FF04FF0400)) 
    x_product_reg_i_2
       (.I0(\angle0_reg_n_0_[6] ),
        .I1(x_product_reg_i_17_n_0),
        .I2(\angle0_reg_n_0_[5] ),
        .I3(\angle0_reg_n_0_[8] ),
        .I4(x_product_reg_i_19_n_0),
        .I5(\angle0_reg_n_0_[7] ),
        .O(x_product_reg_i_2_n_0));
  LUT6 #(
    .INIT(64'h666666666B7B3B3B)) 
    x_product_reg_i_20
       (.I0(\angle0_reg_n_0_[6] ),
        .I1(\angle0_reg_n_0_[5] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_20_n_0));
  LUT6 #(
    .INIT(64'h8F800F0F8F800000)) 
    x_product_reg_i_21
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[7] ),
        .I3(x_product_reg_i_63_n_0),
        .I4(\angle0_reg_n_0_[6] ),
        .I5(x_product_reg_i_64_n_0),
        .O(x_product_reg_i_21_n_0));
  LUT6 #(
    .INIT(64'h000000002E2E2EEE)) 
    x_product_reg_i_22
       (.I0(x_product_reg_i_65_n_0),
        .I1(\angle0_reg_n_0_[6] ),
        .I2(\angle0_reg_n_0_[5] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[7] ),
        .O(x_product_reg_i_22_n_0));
  LUT6 #(
    .INIT(64'h0C0C0C0C83800303)) 
    x_product_reg_i_23
       (.I0(x_product_reg_i_66_n_0),
        .I1(\angle0_reg_n_0_[6] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(x_product_reg_i_67_n_0),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(x_product_reg_i_23_n_0));
  MUXF7 x_product_reg_i_24
       (.I0(x_product_reg_i_68_n_0),
        .I1(x_product_reg_i_69_n_0),
        .O(x_product_reg_i_24_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT6 #(
    .INIT(64'h5562FFFF55620000)) 
    x_product_reg_i_25
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[6] ),
        .I5(x_product_reg_i_70_n_0),
        .O(x_product_reg_i_25_n_0));
  MUXF7 x_product_reg_i_26
       (.I0(x_product_reg_i_71_n_0),
        .I1(x_product_reg_i_72_n_0),
        .O(x_product_reg_i_26_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_27
       (.I0(x_product_reg_i_73_n_0),
        .I1(x_product_reg_i_74_n_0),
        .O(x_product_reg_i_27_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_28
       (.I0(x_product_reg_i_75_n_0),
        .I1(x_product_reg_i_76_n_0),
        .O(x_product_reg_i_28_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_29
       (.I0(x_product_reg_i_77_n_0),
        .I1(x_product_reg_i_78_n_0),
        .O(x_product_reg_i_29_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT4 #(
    .INIT(16'h2F20)) 
    x_product_reg_i_3
       (.I0(x_product_reg_i_20_n_0),
        .I1(\angle0_reg_n_0_[7] ),
        .I2(\angle0_reg_n_0_[8] ),
        .I3(x_product_reg_i_21_n_0),
        .O(x_product_reg_i_3_n_0));
  MUXF7 x_product_reg_i_30
       (.I0(x_product_reg_i_79_n_0),
        .I1(x_product_reg_i_80_n_0),
        .O(x_product_reg_i_30_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_31
       (.I0(x_product_reg_i_81_n_0),
        .I1(x_product_reg_i_82_n_0),
        .O(x_product_reg_i_31_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_32
       (.I0(x_product_reg_i_83_n_0),
        .I1(x_product_reg_i_84_n_0),
        .O(x_product_reg_i_32_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_33
       (.I0(x_product_reg_i_85_n_0),
        .I1(x_product_reg_i_86_n_0),
        .O(x_product_reg_i_33_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_34
       (.I0(x_product_reg_i_87_n_0),
        .I1(x_product_reg_i_88_n_0),
        .O(x_product_reg_i_34_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_35
       (.I0(x_product_reg_i_89_n_0),
        .I1(x_product_reg_i_90_n_0),
        .O(x_product_reg_i_35_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_36
       (.I0(x_product_reg_i_91_n_0),
        .I1(x_product_reg_i_92_n_0),
        .O(x_product_reg_i_36_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_37
       (.I0(x_product_reg_i_93_n_0),
        .I1(x_product_reg_i_94_n_0),
        .O(x_product_reg_i_37_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_38
       (.I0(x_product_reg_i_95_n_0),
        .I1(x_product_reg_i_96_n_0),
        .O(x_product_reg_i_38_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_39
       (.I0(x_product_reg_i_97_n_0),
        .I1(x_product_reg_i_98_n_0),
        .O(x_product_reg_i_39_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    x_product_reg_i_4
       (.I0(x_product_reg_i_22_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_23_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_24_n_0),
        .O(x_product_reg_i_4_n_0));
  MUXF7 x_product_reg_i_40
       (.I0(x_product_reg_i_99_n_0),
        .I1(x_product_reg_i_100_n_0),
        .O(x_product_reg_i_40_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_41
       (.I0(x_product_reg_i_101_n_0),
        .I1(x_product_reg_i_102_n_0),
        .O(x_product_reg_i_41_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_42
       (.I0(x_product_reg_i_103_n_0),
        .I1(x_product_reg_i_104_n_0),
        .O(x_product_reg_i_42_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_43
       (.I0(x_product_reg_i_105_n_0),
        .I1(x_product_reg_i_106_n_0),
        .O(x_product_reg_i_43_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_44
       (.I0(x_product_reg_i_107_n_0),
        .I1(x_product_reg_i_108_n_0),
        .O(x_product_reg_i_44_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_45
       (.I0(x_product_reg_i_109_n_0),
        .I1(x_product_reg_i_110_n_0),
        .O(x_product_reg_i_45_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_46
       (.I0(x_product_reg_i_111_n_0),
        .I1(x_product_reg_i_112_n_0),
        .O(x_product_reg_i_46_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_47
       (.I0(x_product_reg_i_113_n_0),
        .I1(x_product_reg_i_114_n_0),
        .O(x_product_reg_i_47_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_48
       (.I0(x_product_reg_i_115_n_0),
        .I1(x_product_reg_i_116_n_0),
        .O(x_product_reg_i_48_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_49
       (.I0(x_product_reg_i_117_n_0),
        .I1(x_product_reg_i_118_n_0),
        .O(x_product_reg_i_49_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_5
       (.I0(x_product_reg_i_25_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_26_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_27_n_0),
        .O(x_product_reg_i_5_n_0));
  MUXF7 x_product_reg_i_50
       (.I0(x_product_reg_i_119_n_0),
        .I1(x_product_reg_i_120_n_0),
        .O(x_product_reg_i_50_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_51
       (.I0(x_product_reg_i_121_n_0),
        .I1(x_product_reg_i_122_n_0),
        .O(x_product_reg_i_51_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_52
       (.I0(x_product_reg_i_123_n_0),
        .I1(x_product_reg_i_124_n_0),
        .O(x_product_reg_i_52_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_53
       (.I0(x_product_reg_i_125_n_0),
        .I1(x_product_reg_i_126_n_0),
        .O(x_product_reg_i_53_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_54
       (.I0(x_product_reg_i_127_n_0),
        .I1(x_product_reg_i_128_n_0),
        .O(x_product_reg_i_54_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_55
       (.I0(x_product_reg_i_129_n_0),
        .I1(x_product_reg_i_130_n_0),
        .O(x_product_reg_i_55_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_56
       (.I0(x_product_reg_i_131_n_0),
        .I1(x_product_reg_i_132_n_0),
        .O(x_product_reg_i_56_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_57
       (.I0(x_product_reg_i_133_n_0),
        .I1(x_product_reg_i_134_n_0),
        .O(x_product_reg_i_57_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_58
       (.I0(x_product_reg_i_135_n_0),
        .I1(x_product_reg_i_136_n_0),
        .O(x_product_reg_i_58_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 x_product_reg_i_59
       (.I0(x_product_reg_i_137_n_0),
        .I1(x_product_reg_i_138_n_0),
        .O(x_product_reg_i_59_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_6
       (.I0(x_product_reg_i_28_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_29_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_30_n_0),
        .O(x_product_reg_i_6_n_0));
  MUXF7 x_product_reg_i_60
       (.I0(x_product_reg_i_139_n_0),
        .I1(x_product_reg_i_140_n_0),
        .O(x_product_reg_i_60_n_0),
        .S(\angle0_reg_n_0_[6] ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    x_product_reg_i_61
       (.I0(\angle0_reg_n_0_[1] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_61_n_0));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'h01)) 
    x_product_reg_i_62
       (.I0(\angle0_reg_n_0_[1] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_62_n_0));
  LUT6 #(
    .INIT(64'h6666622AAAAAAAAA)) 
    x_product_reg_i_63
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_63_n_0));
  LUT6 #(
    .INIT(64'h7F7F7FFFFFFFFFFE)) 
    x_product_reg_i_64
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_64_n_0));
  LUT6 #(
    .INIT(64'hD00F450F0F0F0F0F)) 
    x_product_reg_i_65
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_65_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    x_product_reg_i_66
       (.I0(\angle0_reg_n_0_[2] ),
        .I1(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_66_n_0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h07)) 
    x_product_reg_i_67
       (.I0(\angle0_reg_n_0_[1] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_67_n_0));
  LUT6 #(
    .INIT(64'hD5D5D555777F777E)) 
    x_product_reg_i_68
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_68_n_0));
  LUT6 #(
    .INIT(64'hFF0000FFE85700FF)) 
    x_product_reg_i_69
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_69_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_7
       (.I0(x_product_reg_i_31_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_32_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_33_n_0),
        .O(x_product_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'h0F9AF0F08ED0F0F0)) 
    x_product_reg_i_70
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_70_n_0));
  LUT6 #(
    .INIT(64'h0000000000FFEC01)) 
    x_product_reg_i_71
       (.I0(\angle0_reg_n_0_[0] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(x_product_reg_i_71_n_0));
  LUT6 #(
    .INIT(64'hAFFF5554AAAA0000)) 
    x_product_reg_i_72
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(x_product_reg_i_72_n_0));
  LUT6 #(
    .INIT(64'hBBB777555555DDDC)) 
    x_product_reg_i_73
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_73_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000E8A81777)) 
    x_product_reg_i_74
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[1] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_74_n_0));
  LUT6 #(
    .INIT(64'h009581DFFE6AEE20)) 
    x_product_reg_i_75
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_75_n_0));
  LUT6 #(
    .INIT(64'h4747525247465252)) 
    x_product_reg_i_76
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_76_n_0));
  LUT6 #(
    .INIT(64'h00000000FF01EA76)) 
    x_product_reg_i_77
       (.I0(\angle0_reg_n_0_[2] ),
        .I1(\angle0_reg_n_0_[1] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(x_product_reg_i_77_n_0));
  LUT6 #(
    .INIT(64'hBBFF5554AAA22004)) 
    x_product_reg_i_78
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_78_n_0));
  LUT6 #(
    .INIT(64'hDFF33311999D7776)) 
    x_product_reg_i_79
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(x_product_reg_i_79_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_8
       (.I0(x_product_reg_i_34_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_35_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_36_n_0),
        .O(x_product_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'h1115EEAA55F7A801)) 
    x_product_reg_i_80
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_80_n_0));
  LUT6 #(
    .INIT(64'h666B83319494CECE)) 
    x_product_reg_i_81
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_81_n_0));
  LUT6 #(
    .INIT(64'h5242424357571616)) 
    x_product_reg_i_82
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_82_n_0));
  LUT6 #(
    .INIT(64'h0117014712471242)) 
    x_product_reg_i_83
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_83_n_0));
  LUT6 #(
    .INIT(64'hBF47B749E902A214)) 
    x_product_reg_i_84
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_84_n_0));
  LUT6 #(
    .INIT(64'h6531DFD1D7313BDA)) 
    x_product_reg_i_85
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_85_n_0));
  LUT6 #(
    .INIT(64'h44E2BB1D44A3BD54)) 
    x_product_reg_i_86
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_86_n_0));
  LUT6 #(
    .INIT(64'h1AE9075AA55AA55A)) 
    x_product_reg_i_87
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_87_n_0));
  LUT6 #(
    .INIT(64'h4753171612034343)) 
    x_product_reg_i_88
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_88_n_0));
  LUT6 #(
    .INIT(64'h8244134550370272)) 
    x_product_reg_i_89
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_89_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    x_product_reg_i_9
       (.I0(x_product_reg_i_37_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(x_product_reg_i_38_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(x_product_reg_i_39_n_0),
        .O(x_product_reg_i_9_n_0));
  LUT6 #(
    .INIT(64'hE709F01EB44BA117)) 
    x_product_reg_i_90
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_90_n_0));
  LUT6 #(
    .INIT(64'hB341E71F4DFB0BB4)) 
    x_product_reg_i_91
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_91_n_0));
  LUT6 #(
    .INIT(64'hAA5A55A5BA4D059A)) 
    x_product_reg_i_92
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[1] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_92_n_0));
  LUT6 #(
    .INIT(64'h7A90CD5705EFA0AF)) 
    x_product_reg_i_93
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_93_n_0));
  LUT6 #(
    .INIT(64'h0316160246535740)) 
    x_product_reg_i_94
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_94_n_0));
  LUT6 #(
    .INIT(64'h13D780F472254513)) 
    x_product_reg_i_95
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_95_n_0));
  LUT6 #(
    .INIT(64'h1E0E595C085F4B32)) 
    x_product_reg_i_96
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_96_n_0));
  LUT6 #(
    .INIT(64'h7FB54D8B09E5538C)) 
    x_product_reg_i_97
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(x_product_reg_i_97_n_0));
  LUT6 #(
    .INIT(64'h1500AFFF4057F880)) 
    x_product_reg_i_98
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(x_product_reg_i_98_n_0));
  LUT6 #(
    .INIT(64'hA824C3C6BD5B169A)) 
    x_product_reg_i_99
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(x_product_reg_i_99_n_0));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[0]_i_2 
       (.I0(\xy_word[0]_i_3_n_0 ),
        .I1(blocked_cycles_reg[0]),
        .I2(data5[0]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[0]_i_3 
       (.I0(p_3_in[0]),
        .I1(work_cycles_reg[0]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[0]),
        .I5(p_2_in[0]),
        .O(\xy_word[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[10]_i_2 
       (.I0(p_3_in[10]),
        .I1(work_cycles_reg[10]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[10]),
        .I5(p_2_in[10]),
        .O(\xy_word[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[11]_i_2 
       (.I0(p_3_in[11]),
        .I1(work_cycles_reg[11]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[11]),
        .I5(p_2_in[11]),
        .O(\xy_word[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[12]_i_2 
       (.I0(p_3_in[12]),
        .I1(work_cycles_reg[12]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[12]),
        .I5(p_2_in[12]),
        .O(\xy_word[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[13]_i_2 
       (.I0(p_3_in[13]),
        .I1(work_cycles_reg[13]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[13]),
        .I5(p_2_in[13]),
        .O(\xy_word[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[14]_i_2 
       (.I0(p_3_in[14]),
        .I1(work_cycles_reg[14]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[14]),
        .I5(p_2_in[14]),
        .O(\xy_word[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[15]_i_2 
       (.I0(p_3_in[15]),
        .I1(work_cycles_reg[15]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[15]),
        .I5(p_2_in[15]),
        .O(\xy_word[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[16]_i_2 
       (.I0(\xy_word[16]_i_3_n_0 ),
        .I1(blocked_cycles_reg[16]),
        .I2(data5[16]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[16]_i_3 
       (.I0(p_3_in[16]),
        .I1(work_cycles_reg[16]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[0]),
        .I5(\min_distance_reg[3]_0 [0]),
        .O(\xy_word[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[17]_i_2 
       (.I0(\xy_word[17]_i_3_n_0 ),
        .I1(blocked_cycles_reg[17]),
        .I2(data5[17]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[17]_i_3 
       (.I0(p_3_in[17]),
        .I1(work_cycles_reg[17]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[1]),
        .I5(\min_distance_reg[3]_0 [1]),
        .O(\xy_word[17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[18]_i_2 
       (.I0(\xy_word[18]_i_3_n_0 ),
        .I1(blocked_cycles_reg[18]),
        .I2(data5[18]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[18]_i_3 
       (.I0(p_3_in[18]),
        .I1(work_cycles_reg[18]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[2]),
        .I5(\min_distance_reg[3]_0 [2]),
        .O(\xy_word[18]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[19]_i_2 
       (.I0(\xy_word[19]_i_3_n_0 ),
        .I1(blocked_cycles_reg[19]),
        .I2(data5[19]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[19]_i_3 
       (.I0(p_3_in[19]),
        .I1(work_cycles_reg[19]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[3]),
        .I5(\min_distance_reg[3]_0 [3]),
        .O(\xy_word[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[1]_i_2 
       (.I0(\xy_word[1]_i_3_n_0 ),
        .I1(blocked_cycles_reg[1]),
        .I2(data5[1]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[1]_i_3 
       (.I0(p_3_in[1]),
        .I1(work_cycles_reg[1]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[1]),
        .I5(p_2_in[1]),
        .O(\xy_word[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[20]_i_2 
       (.I0(\xy_word[20]_i_3_n_0 ),
        .I1(blocked_cycles_reg[20]),
        .I2(data5[20]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[20]_i_3 
       (.I0(p_3_in[20]),
        .I1(work_cycles_reg[20]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[4]),
        .I5(\min_distance_reg[3]_0 [4]),
        .O(\xy_word[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[21]_i_2 
       (.I0(p_3_in[21]),
        .I1(work_cycles_reg[21]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[5]),
        .I5(\min_distance_reg[3]_0 [5]),
        .O(\xy_word[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[22]_i_2 
       (.I0(p_3_in[22]),
        .I1(work_cycles_reg[22]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[6]),
        .I5(\min_distance_reg[3]_0 [6]),
        .O(\xy_word[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[23]_i_2 
       (.I0(p_3_in[23]),
        .I1(work_cycles_reg[23]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[7]),
        .I5(\min_distance_reg[3]_0 [7]),
        .O(\xy_word[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[24]_i_2 
       (.I0(p_3_in[24]),
        .I1(work_cycles_reg[24]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[8]),
        .I5(\min_distance_reg[3]_0 [8]),
        .O(\xy_word[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[25]_i_2 
       (.I0(p_3_in[25]),
        .I1(work_cycles_reg[25]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[9]),
        .I5(\min_distance_reg[3]_0 [9]),
        .O(\xy_word[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[26]_i_2 
       (.I0(p_3_in[26]),
        .I1(work_cycles_reg[26]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[10]),
        .I5(\min_distance_reg[3]_0 [10]),
        .O(\xy_word[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[27]_i_2 
       (.I0(p_3_in[27]),
        .I1(work_cycles_reg[27]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[11]),
        .I5(\min_distance_reg[3]_0 [11]),
        .O(\xy_word[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[28]_i_2 
       (.I0(p_3_in[28]),
        .I1(work_cycles_reg[28]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[12]),
        .I5(\min_distance_reg[3]_0 [12]),
        .O(\xy_word[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[29]_i_2 
       (.I0(p_3_in[29]),
        .I1(work_cycles_reg[29]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[13]),
        .I5(\min_distance_reg[3]_0 [13]),
        .O(\xy_word[29]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[2]_i_2 
       (.I0(\xy_word[2]_i_3_n_0 ),
        .I1(blocked_cycles_reg[2]),
        .I2(data5[2]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[2]_i_3 
       (.I0(p_3_in[2]),
        .I1(work_cycles_reg[2]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[2]),
        .I5(p_2_in[2]),
        .O(\xy_word[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[30]_i_2 
       (.I0(p_3_in[30]),
        .I1(work_cycles_reg[30]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[14]),
        .I5(\min_distance_reg[3]_0 [14]),
        .O(\xy_word[30]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \xy_word[31]_i_1 
       (.I0(reset_n),
        .O(clear));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT5 #(
    .INIT(32'hFFFDFDFD)) 
    \xy_word[31]_i_6 
       (.I0(command_word[27]),
        .I1(command_word[3]),
        .I2(scan_active_reg_0),
        .I3(command_word[1]),
        .I4(command_word[2]),
        .O(\xy_word[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[31]_i_7 
       (.I0(p_3_in[31]),
        .I1(work_cycles_reg[31]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(rejected_count_reg[15]),
        .I5(\min_distance_reg[3]_0 [15]),
        .O(\xy_word[31]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[3]_i_2 
       (.I0(\xy_word[3]_i_3_n_0 ),
        .I1(blocked_cycles_reg[3]),
        .I2(data5[3]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[3]_i_3 
       (.I0(p_3_in[3]),
        .I1(work_cycles_reg[3]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[3]),
        .I5(p_2_in[3]),
        .O(\xy_word[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CCAAAA)) 
    \xy_word[4]_i_2 
       (.I0(\xy_word[4]_i_3_n_0 ),
        .I1(blocked_cycles_reg[4]),
        .I2(data5[4]),
        .I3(command_word[0]),
        .I4(command_word[2]),
        .O(\xy_word[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[4]_i_3 
       (.I0(p_3_in[4]),
        .I1(work_cycles_reg[4]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[4]),
        .I5(p_2_in[4]),
        .O(\xy_word[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[5]_i_2 
       (.I0(p_3_in[5]),
        .I1(work_cycles_reg[5]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[5]),
        .I5(p_2_in[5]),
        .O(\xy_word[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[6]_i_2 
       (.I0(p_3_in[6]),
        .I1(work_cycles_reg[6]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[6]),
        .I5(p_2_in[6]),
        .O(\xy_word[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[7]_i_2 
       (.I0(p_3_in[7]),
        .I1(work_cycles_reg[7]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[7]),
        .I5(p_2_in[7]),
        .O(\xy_word[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[8]_i_2 
       (.I0(p_3_in[8]),
        .I1(work_cycles_reg[8]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[8]),
        .I5(p_2_in[8]),
        .O(\xy_word[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \xy_word[9]_i_2 
       (.I0(p_3_in[9]),
        .I1(work_cycles_reg[9]),
        .I2(command_word[1]),
        .I3(command_word[0]),
        .I4(valid_count__0[9]),
        .I5(p_2_in[9]),
        .O(\xy_word[9]_i_2_n_0 ));
  FDRE \xy_word_reg[0] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[0]),
        .Q(xy_word[0]),
        .R(clear));
  FDRE \xy_word_reg[10] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[10]),
        .Q(xy_word[10]),
        .R(clear));
  FDRE \xy_word_reg[11] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[11]),
        .Q(xy_word[11]),
        .R(clear));
  FDRE \xy_word_reg[12] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[12]),
        .Q(xy_word[12]),
        .R(clear));
  FDRE \xy_word_reg[13] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[13]),
        .Q(xy_word[13]),
        .R(clear));
  FDRE \xy_word_reg[14] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[14]),
        .Q(xy_word[14]),
        .R(clear));
  FDRE \xy_word_reg[15] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[15]),
        .Q(xy_word[15]),
        .R(clear));
  FDRE \xy_word_reg[16] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[16]),
        .Q(xy_word[16]),
        .R(clear));
  FDRE \xy_word_reg[17] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[17]),
        .Q(xy_word[17]),
        .R(clear));
  FDRE \xy_word_reg[18] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[18]),
        .Q(xy_word[18]),
        .R(clear));
  FDRE \xy_word_reg[19] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[19]),
        .Q(xy_word[19]),
        .R(clear));
  FDRE \xy_word_reg[1] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[1]),
        .Q(xy_word[1]),
        .R(clear));
  FDRE \xy_word_reg[20] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[20]),
        .Q(xy_word[20]),
        .R(clear));
  FDRE \xy_word_reg[21] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[21]),
        .Q(xy_word[21]),
        .R(clear));
  FDRE \xy_word_reg[22] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[22]),
        .Q(xy_word[22]),
        .R(clear));
  FDRE \xy_word_reg[23] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[23]),
        .Q(xy_word[23]),
        .R(clear));
  FDRE \xy_word_reg[24] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[24]),
        .Q(xy_word[24]),
        .R(clear));
  FDRE \xy_word_reg[25] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[25]),
        .Q(xy_word[25]),
        .R(clear));
  FDRE \xy_word_reg[26] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[26]),
        .Q(xy_word[26]),
        .R(clear));
  FDRE \xy_word_reg[27] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[27]),
        .Q(xy_word[27]),
        .R(clear));
  FDRE \xy_word_reg[28] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[28]),
        .Q(xy_word[28]),
        .R(clear));
  FDRE \xy_word_reg[29] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[29]),
        .Q(xy_word[29]),
        .R(clear));
  FDRE \xy_word_reg[2] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[2]),
        .Q(xy_word[2]),
        .R(clear));
  FDRE \xy_word_reg[30] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[30]),
        .Q(xy_word[30]),
        .R(clear));
  FDRE \xy_word_reg[31] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[31]),
        .Q(xy_word[31]),
        .R(clear));
  FDRE \xy_word_reg[3] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[3]),
        .Q(xy_word[3]),
        .R(clear));
  FDRE \xy_word_reg[4] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[4]),
        .Q(xy_word[4]),
        .R(clear));
  FDRE \xy_word_reg[5] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[5]),
        .Q(xy_word[5]),
        .R(clear));
  FDRE \xy_word_reg[6] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[6]),
        .Q(xy_word[6]),
        .R(clear));
  FDRE \xy_word_reg[7] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[7]),
        .Q(xy_word[7]),
        .R(clear));
  FDRE \xy_word_reg[8] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[8]),
        .Q(xy_word[8]),
        .R(clear));
  FDRE \xy_word_reg[9] 
       (.C(clk),
        .CE(output_fifo_n_38),
        .D(p_1_in[9]),
        .Q(xy_word[9]),
        .R(clear));
  DSP48E1 #(
    .ACASCREG(2),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    y_product_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sample_word[15:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_y_product_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({y_product_reg_i_1_n_0,y_product_reg_i_1_n_0,y_product_reg_i_1_n_0,y_product_reg_i_2_n_0,y_product_reg_i_3_n_0,y_product_reg_i_4_n_0,y_product_reg_i_5_n_0,y_product_reg_i_6_n_0,y_product_reg_i_7_n_0,y_product_reg_i_8_n_0,y_product_reg_i_9_n_0,y_product_reg_i_10_n_0,y_product_reg_i_11_n_0,y_product_reg_i_12_n_0,y_product_reg_i_13_n_0,y_product_reg_i_14_n_0,y_product_reg_i_15_n_0,y_product_reg_i_16_n_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_y_product_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_y_product_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_y_product_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(angle0),
        .CEA2(coeff1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(coeff1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(\meta2[in_range] ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_y_product_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_y_product_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_y_product_reg_P_UNCONNECTED[47:33],RESIZE0_in[15],y_product_reg_n_74,y_product_reg_n_75,y_product_reg_n_76,RESIZE0_in[14:0],y_product_reg_n_92,y_product_reg_n_93,y_product_reg_n_94,y_product_reg_n_95,y_product_reg_n_96,y_product_reg_n_97,y_product_reg_n_98,y_product_reg_n_99,y_product_reg_n_100,y_product_reg_n_101,y_product_reg_n_102,y_product_reg_n_103,y_product_reg_n_104,y_product_reg_n_105}),
        .PATTERNBDETECT(NLW_y_product_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_y_product_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_y_product_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_y_product_reg_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'h333030308C8CCCCC)) 
    y_product_reg_i_1
       (.I0(y_product_reg_i_17_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(\angle0_reg_n_0_[6] ),
        .I3(y_product_reg_i_18_n_0),
        .I4(\angle0_reg_n_0_[5] ),
        .I5(\angle0_reg_n_0_[7] ),
        .O(y_product_reg_i_1_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_10
       (.I0(y_product_reg_i_41_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_42_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_43_n_0),
        .O(y_product_reg_i_10_n_0));
  LUT6 #(
    .INIT(64'h5613520251441145)) 
    y_product_reg_i_100
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_100_n_0));
  LUT6 #(
    .INIT(64'hC3DABD2415968A3B)) 
    y_product_reg_i_101
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_101_n_0));
  LUT6 #(
    .INIT(64'h5692998AB97BE444)) 
    y_product_reg_i_102
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_102_n_0));
  LUT6 #(
    .INIT(64'h6B1E85A6B4BD2A12)) 
    y_product_reg_i_103
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_103_n_0));
  LUT6 #(
    .INIT(64'h7CE4D671581FED88)) 
    y_product_reg_i_104
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_104_n_0));
  LUT6 #(
    .INIT(64'h0BE86443CDFDF3EB)) 
    y_product_reg_i_105
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_105_n_0));
  LUT6 #(
    .INIT(64'h5316555113470004)) 
    y_product_reg_i_106
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_106_n_0));
  LUT6 #(
    .INIT(64'h4FA2902883C6B15B)) 
    y_product_reg_i_107
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_107_n_0));
  LUT6 #(
    .INIT(64'hB1F71EBADB2A66C5)) 
    y_product_reg_i_108
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_108_n_0));
  LUT6 #(
    .INIT(64'h483A94A41701AD36)) 
    y_product_reg_i_109
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_109_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_11
       (.I0(y_product_reg_i_44_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_45_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_46_n_0),
        .O(y_product_reg_i_11_n_0));
  LUT6 #(
    .INIT(64'h0CE3210FC05C44C2)) 
    y_product_reg_i_110
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_110_n_0));
  LUT6 #(
    .INIT(64'h2B866D2D94BEAAF8)) 
    y_product_reg_i_111
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_111_n_0));
  LUT6 #(
    .INIT(64'h5015105455014757)) 
    y_product_reg_i_112
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_112_n_0));
  LUT6 #(
    .INIT(64'h60629E3886812F1C)) 
    y_product_reg_i_113
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_113_n_0));
  LUT6 #(
    .INIT(64'h58B7FBEA3A7F573D)) 
    y_product_reg_i_114
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_114_n_0));
  LUT6 #(
    .INIT(64'h50158D239F312708)) 
    y_product_reg_i_115
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_115_n_0));
  LUT6 #(
    .INIT(64'h9A7212F456097178)) 
    y_product_reg_i_116
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_116_n_0));
  LUT6 #(
    .INIT(64'h47C5EF9785723E74)) 
    y_product_reg_i_117
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_117_n_0));
  LUT6 #(
    .INIT(64'h4445040653150347)) 
    y_product_reg_i_118
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_118_n_0));
  LUT6 #(
    .INIT(64'h8043A1E45DECC9E5)) 
    y_product_reg_i_119
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_119_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_12
       (.I0(y_product_reg_i_47_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_48_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_49_n_0),
        .O(y_product_reg_i_12_n_0));
  LUT6 #(
    .INIT(64'hC589EB59DC47E892)) 
    y_product_reg_i_120
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_120_n_0));
  LUT6 #(
    .INIT(64'h293488DAC953EBD2)) 
    y_product_reg_i_121
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_121_n_0));
  LUT6 #(
    .INIT(64'h85E6DB00C019CB80)) 
    y_product_reg_i_122
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_122_n_0));
  LUT6 #(
    .INIT(64'h42856240F5E35701)) 
    y_product_reg_i_123
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_123_n_0));
  LUT6 #(
    .INIT(64'h5103021403460451)) 
    y_product_reg_i_124
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_124_n_0));
  LUT6 #(
    .INIT(64'h3EB51A025BF7EB7F)) 
    y_product_reg_i_125
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_125_n_0));
  LUT6 #(
    .INIT(64'hA8909C4A449B4514)) 
    y_product_reg_i_126
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_126_n_0));
  LUT6 #(
    .INIT(64'hEB1A5BFFFEDDED84)) 
    y_product_reg_i_127
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_127_n_0));
  LUT6 #(
    .INIT(64'h8298E6D6A1EFB0DF)) 
    y_product_reg_i_128
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_128_n_0));
  LUT6 #(
    .INIT(64'hBF65DFF4BCE1BC37)) 
    y_product_reg_i_129
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_129_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_13
       (.I0(y_product_reg_i_50_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_51_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_52_n_0),
        .O(y_product_reg_i_13_n_0));
  LUT6 #(
    .INIT(64'h0657514140160610)) 
    y_product_reg_i_130
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_130_n_0));
  LUT6 #(
    .INIT(64'h8ED1AED75D14722D)) 
    y_product_reg_i_131
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_131_n_0));
  LUT6 #(
    .INIT(64'hDFB43E1A6B8C2B4B)) 
    y_product_reg_i_132
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_132_n_0));
  LUT6 #(
    .INIT(64'hE6AE74EED01B17A2)) 
    y_product_reg_i_133
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_133_n_0));
  LUT6 #(
    .INIT(64'h55D798A066EEE5FF)) 
    y_product_reg_i_134
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_134_n_0));
  LUT6 #(
    .INIT(64'hA804C0E4A98AD8B9)) 
    y_product_reg_i_135
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_135_n_0));
  LUT6 #(
    .INIT(64'h4103440210030301)) 
    y_product_reg_i_136
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_136_n_0));
  LUT6 #(
    .INIT(64'h0DB0B010B50DB399)) 
    y_product_reg_i_137
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_137_n_0));
  LUT6 #(
    .INIT(64'h0CE6662A6300E06A)) 
    y_product_reg_i_138
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_138_n_0));
  LUT6 #(
    .INIT(64'h0B680BA90BBA3CA0)) 
    y_product_reg_i_139
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_139_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_14
       (.I0(y_product_reg_i_53_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_54_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_55_n_0),
        .O(y_product_reg_i_14_n_0));
  LUT6 #(
    .INIT(64'h91808836A29301AC)) 
    y_product_reg_i_140
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_140_n_0));
  LUT6 #(
    .INIT(64'hA9B9B99955555555)) 
    y_product_reg_i_141
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_141_n_0));
  LUT6 #(
    .INIT(64'h0000000055555777)) 
    y_product_reg_i_142
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_142_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_15
       (.I0(y_product_reg_i_56_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_57_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_58_n_0),
        .O(y_product_reg_i_15_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_16
       (.I0(y_product_reg_i_59_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_60_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_61_n_0),
        .O(y_product_reg_i_16_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    y_product_reg_i_17
       (.I0(\angle0_reg_n_0_[3] ),
        .I1(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT5 #(
    .INIT(32'hFAEA0000)) 
    y_product_reg_i_18
       (.I0(\angle0_reg_n_0_[3] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    y_product_reg_i_19
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_19_n_0));
  LUT6 #(
    .INIT(64'h30BB308830CC30CC)) 
    y_product_reg_i_2
       (.I0(y_product_reg_i_19_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_20_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_21_n_0),
        .I5(\angle0_reg_n_0_[6] ),
        .O(y_product_reg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT5 #(
    .INIT(32'hFFFFA800)) 
    y_product_reg_i_20
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(y_product_reg_i_62_n_0),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[6] ),
        .O(y_product_reg_i_20_n_0));
  LUT6 #(
    .INIT(64'h0000000000200000)) 
    y_product_reg_i_21
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_21_n_0));
  LUT6 #(
    .INIT(64'hB8BBB8BBB8BBB888)) 
    y_product_reg_i_22
       (.I0(y_product_reg_i_63_n_0),
        .I1(\angle0_reg_n_0_[7] ),
        .I2(y_product_reg_i_64_n_0),
        .I3(\angle0_reg_n_0_[6] ),
        .I4(y_product_reg_i_65_n_0),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_22_n_0));
  LUT6 #(
    .INIT(64'h0000000022220828)) 
    y_product_reg_i_23
       (.I0(\angle0_reg_n_0_[6] ),
        .I1(\angle0_reg_n_0_[5] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(y_product_reg_i_66_n_0),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[7] ),
        .O(y_product_reg_i_23_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    y_product_reg_i_24
       (.I0(y_product_reg_i_67_n_0),
        .I1(y_product_reg_i_68_n_0),
        .I2(\angle0_reg_n_0_[7] ),
        .I3(y_product_reg_i_64_n_0),
        .I4(\angle0_reg_n_0_[6] ),
        .I5(y_product_reg_i_69_n_0),
        .O(y_product_reg_i_24_n_0));
  LUT6 #(
    .INIT(64'h0000000007804380)) 
    y_product_reg_i_25
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[6] ),
        .I4(y_product_reg_i_66_n_0),
        .I5(\angle0_reg_n_0_[7] ),
        .O(y_product_reg_i_25_n_0));
  LUT6 #(
    .INIT(64'h8B8BB88888888888)) 
    y_product_reg_i_26
       (.I0(y_product_reg_i_70_n_0),
        .I1(\angle0_reg_n_0_[6] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(x_product_reg_i_61_n_0),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_26_n_0));
  MUXF7 y_product_reg_i_27
       (.I0(y_product_reg_i_71_n_0),
        .I1(y_product_reg_i_72_n_0),
        .O(y_product_reg_i_27_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_28
       (.I0(y_product_reg_i_73_n_0),
        .I1(y_product_reg_i_74_n_0),
        .O(y_product_reg_i_28_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_29
       (.I0(y_product_reg_i_75_n_0),
        .I1(y_product_reg_i_76_n_0),
        .O(y_product_reg_i_29_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_3
       (.I0(y_product_reg_i_22_n_0),
        .I1(y_product_reg_i_23_n_0),
        .O(y_product_reg_i_3_n_0),
        .S(\angle0_reg_n_0_[8] ));
  MUXF7 y_product_reg_i_30
       (.I0(y_product_reg_i_77_n_0),
        .I1(y_product_reg_i_78_n_0),
        .O(y_product_reg_i_30_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_31
       (.I0(y_product_reg_i_79_n_0),
        .I1(y_product_reg_i_80_n_0),
        .O(y_product_reg_i_31_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_32
       (.I0(y_product_reg_i_81_n_0),
        .I1(y_product_reg_i_82_n_0),
        .O(y_product_reg_i_32_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_33
       (.I0(y_product_reg_i_83_n_0),
        .I1(y_product_reg_i_84_n_0),
        .O(y_product_reg_i_33_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_34
       (.I0(y_product_reg_i_85_n_0),
        .I1(y_product_reg_i_86_n_0),
        .O(y_product_reg_i_34_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_35
       (.I0(y_product_reg_i_87_n_0),
        .I1(y_product_reg_i_88_n_0),
        .O(y_product_reg_i_35_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_36
       (.I0(y_product_reg_i_89_n_0),
        .I1(y_product_reg_i_90_n_0),
        .O(y_product_reg_i_36_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_37
       (.I0(y_product_reg_i_91_n_0),
        .I1(y_product_reg_i_92_n_0),
        .O(y_product_reg_i_37_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_38
       (.I0(y_product_reg_i_93_n_0),
        .I1(y_product_reg_i_94_n_0),
        .O(y_product_reg_i_38_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_39
       (.I0(y_product_reg_i_95_n_0),
        .I1(y_product_reg_i_96_n_0),
        .O(y_product_reg_i_39_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_4
       (.I0(y_product_reg_i_24_n_0),
        .I1(y_product_reg_i_25_n_0),
        .O(y_product_reg_i_4_n_0),
        .S(\angle0_reg_n_0_[8] ));
  MUXF7 y_product_reg_i_40
       (.I0(y_product_reg_i_97_n_0),
        .I1(y_product_reg_i_98_n_0),
        .O(y_product_reg_i_40_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_41
       (.I0(y_product_reg_i_99_n_0),
        .I1(y_product_reg_i_100_n_0),
        .O(y_product_reg_i_41_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_42
       (.I0(y_product_reg_i_101_n_0),
        .I1(y_product_reg_i_102_n_0),
        .O(y_product_reg_i_42_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_43
       (.I0(y_product_reg_i_103_n_0),
        .I1(y_product_reg_i_104_n_0),
        .O(y_product_reg_i_43_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_44
       (.I0(y_product_reg_i_105_n_0),
        .I1(y_product_reg_i_106_n_0),
        .O(y_product_reg_i_44_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_45
       (.I0(y_product_reg_i_107_n_0),
        .I1(y_product_reg_i_108_n_0),
        .O(y_product_reg_i_45_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_46
       (.I0(y_product_reg_i_109_n_0),
        .I1(y_product_reg_i_110_n_0),
        .O(y_product_reg_i_46_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_47
       (.I0(y_product_reg_i_111_n_0),
        .I1(y_product_reg_i_112_n_0),
        .O(y_product_reg_i_47_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_48
       (.I0(y_product_reg_i_113_n_0),
        .I1(y_product_reg_i_114_n_0),
        .O(y_product_reg_i_48_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_49
       (.I0(y_product_reg_i_115_n_0),
        .I1(y_product_reg_i_116_n_0),
        .O(y_product_reg_i_49_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_5
       (.I0(y_product_reg_i_26_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_27_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_28_n_0),
        .O(y_product_reg_i_5_n_0));
  MUXF7 y_product_reg_i_50
       (.I0(y_product_reg_i_117_n_0),
        .I1(y_product_reg_i_118_n_0),
        .O(y_product_reg_i_50_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_51
       (.I0(y_product_reg_i_119_n_0),
        .I1(y_product_reg_i_120_n_0),
        .O(y_product_reg_i_51_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_52
       (.I0(y_product_reg_i_121_n_0),
        .I1(y_product_reg_i_122_n_0),
        .O(y_product_reg_i_52_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_53
       (.I0(y_product_reg_i_123_n_0),
        .I1(y_product_reg_i_124_n_0),
        .O(y_product_reg_i_53_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_54
       (.I0(y_product_reg_i_125_n_0),
        .I1(y_product_reg_i_126_n_0),
        .O(y_product_reg_i_54_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_55
       (.I0(y_product_reg_i_127_n_0),
        .I1(y_product_reg_i_128_n_0),
        .O(y_product_reg_i_55_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_56
       (.I0(y_product_reg_i_129_n_0),
        .I1(y_product_reg_i_130_n_0),
        .O(y_product_reg_i_56_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_57
       (.I0(y_product_reg_i_131_n_0),
        .I1(y_product_reg_i_132_n_0),
        .O(y_product_reg_i_57_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_58
       (.I0(y_product_reg_i_133_n_0),
        .I1(y_product_reg_i_134_n_0),
        .O(y_product_reg_i_58_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_59
       (.I0(y_product_reg_i_135_n_0),
        .I1(y_product_reg_i_136_n_0),
        .O(y_product_reg_i_59_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_6
       (.I0(y_product_reg_i_29_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_30_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_31_n_0),
        .O(y_product_reg_i_6_n_0));
  MUXF7 y_product_reg_i_60
       (.I0(y_product_reg_i_137_n_0),
        .I1(y_product_reg_i_138_n_0),
        .O(y_product_reg_i_60_n_0),
        .S(\angle0_reg_n_0_[6] ));
  MUXF7 y_product_reg_i_61
       (.I0(y_product_reg_i_139_n_0),
        .I1(y_product_reg_i_140_n_0),
        .O(y_product_reg_i_61_n_0),
        .S(\angle0_reg_n_0_[6] ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hC8)) 
    y_product_reg_i_62
       (.I0(\angle0_reg_n_0_[0] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_62_n_0));
  MUXF7 y_product_reg_i_63
       (.I0(y_product_reg_i_141_n_0),
        .I1(y_product_reg_i_142_n_0),
        .O(y_product_reg_i_63_n_0),
        .S(\angle0_reg_n_0_[6] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFDFFFFFF)) 
    y_product_reg_i_64
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_64_n_0));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    y_product_reg_i_65
       (.I0(\angle0_reg_n_0_[3] ),
        .I1(\angle0_reg_n_0_[2] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_65_n_0));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h1)) 
    y_product_reg_i_66
       (.I0(\angle0_reg_n_0_[2] ),
        .I1(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_66_n_0));
  LUT6 #(
    .INIT(64'h4444444446434363)) 
    y_product_reg_i_67
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_67_n_0));
  LUT6 #(
    .INIT(64'hFF00FF00E80A00FF)) 
    y_product_reg_i_68
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_68_n_0));
  LUT6 #(
    .INIT(64'h98CCCCCCCCCCCCC4)) 
    y_product_reg_i_69
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_69_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_7
       (.I0(y_product_reg_i_32_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_33_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_34_n_0),
        .O(y_product_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'h003F003F003F0F20)) 
    y_product_reg_i_70
       (.I0(\angle0_reg_n_0_[0] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[5] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_70_n_0));
  LUT6 #(
    .INIT(64'h0057EF85FFFF0000)) 
    y_product_reg_i_71
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_71_n_0));
  LUT6 #(
    .INIT(64'h4747474343787078)) 
    y_product_reg_i_72
       (.I0(\angle0_reg_n_0_[4] ),
        .I1(\angle0_reg_n_0_[5] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_72_n_0));
  LUT6 #(
    .INIT(64'hAB77777760000008)) 
    y_product_reg_i_73
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_73_n_0));
  LUT6 #(
    .INIT(64'h57777737FFFFFFFF)) 
    y_product_reg_i_74
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_74_n_0));
  LUT6 #(
    .INIT(64'hA8FA15EA00000000)) 
    y_product_reg_i_75
       (.I0(\angle0_reg_n_0_[2] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[4] ),
        .I5(\angle0_reg_n_0_[5] ),
        .O(y_product_reg_i_75_n_0));
  LUT6 #(
    .INIT(64'h5477002000005557)) 
    y_product_reg_i_76
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_76_n_0));
  LUT6 #(
    .INIT(64'h7FA8FB910467006E)) 
    y_product_reg_i_77
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_77_n_0));
  LUT6 #(
    .INIT(64'h4A5F4F5D5DA028A0)) 
    y_product_reg_i_78
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_78_n_0));
  LUT6 #(
    .INIT(64'h2F3F9777D8C86008)) 
    y_product_reg_i_79
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_79_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_8
       (.I0(y_product_reg_i_35_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_36_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_37_n_0),
        .O(y_product_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'h57FFEFFFDF5A5A5A)) 
    y_product_reg_i_80
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[0] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_80_n_0));
  LUT6 #(
    .INIT(64'hE6806822800A00AA)) 
    y_product_reg_i_81
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[3] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[4] ),
        .O(y_product_reg_i_81_n_0));
  LUT6 #(
    .INIT(64'h0100202054555753)) 
    y_product_reg_i_82
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_82_n_0));
  LUT6 #(
    .INIT(64'hD673663E29C198C1)) 
    y_product_reg_i_83
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_83_n_0));
  LUT6 #(
    .INIT(64'h9F7D9828E022E5D3)) 
    y_product_reg_i_84
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[3] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_84_n_0));
  LUT6 #(
    .INIT(64'h4C4F03BFB3B0BCC0)) 
    y_product_reg_i_85
       (.I0(\angle0_reg_n_0_[2] ),
        .I1(\angle0_reg_n_0_[5] ),
        .I2(\angle0_reg_n_0_[4] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_85_n_0));
  LUT6 #(
    .INIT(64'hFED657574F8FCFEE)) 
    y_product_reg_i_86
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_86_n_0));
  LUT6 #(
    .INIT(64'h0B287C0882A8207F)) 
    y_product_reg_i_87
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[1] ),
        .I2(\angle0_reg_n_0_[0] ),
        .I3(\angle0_reg_n_0_[4] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_87_n_0));
  LUT6 #(
    .INIT(64'h4445555111002226)) 
    y_product_reg_i_88
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_88_n_0));
  LUT6 #(
    .INIT(64'hA55AE09758A759A6)) 
    y_product_reg_i_89
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_89_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    y_product_reg_i_9
       (.I0(y_product_reg_i_38_n_0),
        .I1(\angle0_reg_n_0_[8] ),
        .I2(y_product_reg_i_39_n_0),
        .I3(\angle0_reg_n_0_[7] ),
        .I4(y_product_reg_i_40_n_0),
        .O(y_product_reg_i_9_n_0));
  LUT6 #(
    .INIT(64'h20E5DF71798280A6)) 
    y_product_reg_i_90
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_90_n_0));
  LUT6 #(
    .INIT(64'h86EE5991119AEE6E)) 
    y_product_reg_i_91
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[2] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[3] ),
        .I5(\angle0_reg_n_0_[0] ),
        .O(y_product_reg_i_91_n_0));
  LUT6 #(
    .INIT(64'hECF6C4364D76CFCF)) 
    y_product_reg_i_92
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_92_n_0));
  LUT6 #(
    .INIT(64'h40C22E84E189FB29)) 
    y_product_reg_i_93
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[1] ),
        .I3(\angle0_reg_n_0_[2] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[3] ),
        .O(y_product_reg_i_93_n_0));
  LUT6 #(
    .INIT(64'h5252525250054105)) 
    y_product_reg_i_94
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_94_n_0));
  LUT6 #(
    .INIT(64'hF8E81616AF271786)) 
    y_product_reg_i_95
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_95_n_0));
  LUT6 #(
    .INIT(64'h109A3A707827C3AF)) 
    y_product_reg_i_96
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[1] ),
        .I4(\angle0_reg_n_0_[0] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_96_n_0));
  LUT6 #(
    .INIT(64'h718DAE268706A61E)) 
    y_product_reg_i_97
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[2] ),
        .I5(\angle0_reg_n_0_[1] ),
        .O(y_product_reg_i_97_n_0));
  LUT6 #(
    .INIT(64'h7DDE676CD530EA53)) 
    y_product_reg_i_98
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_98_n_0));
  LUT6 #(
    .INIT(64'h67488D450AE322F9)) 
    y_product_reg_i_99
       (.I0(\angle0_reg_n_0_[5] ),
        .I1(\angle0_reg_n_0_[4] ),
        .I2(\angle0_reg_n_0_[3] ),
        .I3(\angle0_reg_n_0_[0] ),
        .I4(\angle0_reg_n_0_[1] ),
        .I5(\angle0_reg_n_0_[2] ),
        .O(y_product_reg_i_99_n_0));
endmodule

(* ORIG_REF_NAME = "lidar_fifo" *) 
module lidar_system_lidar_accel_0_0_lidar_fifo
   (sample_word,
    used,
    pending,
    \reason_reg[1] ,
    scan_complete,
    \meta0_reg[sector][0] ,
    angle01,
    \meta0_reg[sector][1] ,
    scan_active_reg,
    in_available,
    input_peak,
    command_error_reg,
    reset_n_0,
    obstacle_led_reg,
    clk,
    command_word,
    \count_reg[4]_0 ,
    reset_n,
    \reason_reg[1]_0 ,
    O38,
    \reason_reg[1]_1 ,
    status_word,
    D,
    angle0,
    in_read,
    command_error114_out,
    \status_word[30] ,
    stage2_valid,
    stage0_valid,
    stage1_valid,
    Q,
    command_error_reg_0,
    command_error_reg_1,
    command_error_reg_2,
    obstacle_led_reg_0,
    obstacle_led,
    CO,
    \count_reg[0]_0 );
  output [24:0]sample_word;
  output [4:0]used;
  output pending;
  output \reason_reg[1] ;
  output scan_complete;
  output \meta0_reg[sector][0] ;
  output angle01;
  output \meta0_reg[sector][1] ;
  output [1:0]scan_active_reg;
  output in_available;
  output input_peak;
  output command_error_reg;
  output reset_n_0;
  output obstacle_led_reg;
  input clk;
  input [28:0]command_word;
  input \count_reg[4]_0 ;
  input reset_n;
  input \reason_reg[1]_0 ;
  input [0:0]O38;
  input \reason_reg[1]_1 ;
  input [3:0]status_word;
  input [1:0]D;
  input angle0;
  input in_read;
  input command_error114_out;
  input \status_word[30] ;
  input stage2_valid;
  input stage0_valid;
  input stage1_valid;
  input [4:0]Q;
  input command_error_reg_0;
  input command_error_reg_1;
  input command_error_reg_2;
  input obstacle_led_reg_0;
  input obstacle_led;
  input [0:0]CO;
  input [0:0]\count_reg[0]_0 ;

  wire [0:0]CO;
  wire [1:0]D;
  wire [0:0]O38;
  wire [4:0]Q;
  wire angle0;
  wire angle01;
  wire clk;
  wire command_error114_out;
  wire command_error_i_3_n_0;
  wire command_error_reg;
  wire command_error_reg_0;
  wire command_error_reg_1;
  wire command_error_reg_2;
  wire [28:0]command_word;
  wire \count[0]_i_1_n_0 ;
  wire \count[1]_i_1_n_0 ;
  wire \count[2]_i_1_n_0 ;
  wire \count[3]_i_1_n_0 ;
  wire \count[4]_i_2_n_0 ;
  wire \count[4]_i_3_n_0 ;
  wire \count[4]_i_4_n_0 ;
  wire \count[4]_i_6_n_0 ;
  wire \count[4]_i_7_n_0 ;
  wire [0:0]\count_reg[0]_0 ;
  wire \count_reg[4]_0 ;
  wire do_read;
  wire do_write;
  wire in_available;
  wire in_read;
  wire in_write;
  wire input_peak;
  wire \input_peak[4]_i_5_n_0 ;
  wire memory_reg_0_15_0_5_i_1_n_0;
  wire \meta0[in_range]_i_2_n_0 ;
  wire \meta0[in_range]_i_3_n_0 ;
  wire \meta0[in_range]_i_4_n_0 ;
  wire \meta0[in_range]_i_5_n_0 ;
  wire \meta0[in_range]_i_6_n_0 ;
  wire \meta0[in_range]_i_7_n_0 ;
  wire \meta0[in_range]_i_8_n_0 ;
  wire \meta0[in_range]_i_9_n_0 ;
  wire \meta0[sector] ;
  wire \meta0[sector][1]_i_3_n_0 ;
  wire \meta0[sector][1]_i_5_n_0 ;
  wire \meta0[sector][1]_i_6_n_0 ;
  wire \meta0[sector][1]_i_7_n_0 ;
  wire \meta0[sector][1]_i_8_n_0 ;
  wire \meta0[sector][1]_i_9_n_0 ;
  wire \meta0_reg[sector][0] ;
  wire \meta0_reg[sector][1] ;
  wire obstacle_led;
  wire obstacle_led_i_3_n_0;
  wire obstacle_led_reg;
  wire obstacle_led_reg_0;
  wire pending;
  wire [3:0]pointer;
  wire \rd_pointer[0]_i_1_n_0 ;
  wire \rd_pointer[0]_i_3_n_0 ;
  wire \rd_pointer[0]_i_5_n_0 ;
  wire \rd_pointer[1]_i_1_n_0 ;
  wire \rd_pointer[2]_i_1_n_0 ;
  wire \rd_pointer[3]_i_1_n_0 ;
  wire \rd_pointer_reg_n_0_[0] ;
  wire \rd_pointer_reg_n_0_[1] ;
  wire \rd_pointer_reg_n_0_[2] ;
  wire \rd_pointer_reg_n_0_[3] ;
  wire \reason_reg[1] ;
  wire \reason_reg[1]_0 ;
  wire \reason_reg[1]_1 ;
  wire reset_n;
  wire reset_n_0;
  wire [24:0]sample_word;
  wire scan_active_i_2_n_0;
  wire [1:0]scan_active_reg;
  wire scan_complete;
  wire sector_for1;
  wire stage0_valid;
  wire stage1_valid;
  wire stage2_valid;
  wire [3:0]status_word;
  wire \status_word[30] ;
  wire [4:0]used;
  wire \wr_pointer[0]_i_1_n_0 ;
  wire \wr_pointer[1]_i_1_n_0 ;
  wire \wr_pointer[2]_i_1_n_0 ;
  wire \wr_pointer[3]_i_1_n_0 ;
  wire \wr_pointer[3]_i_3_n_0 ;
  wire \wr_pointer[3]_i_4_n_0 ;
  wire [1:0]NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED;
  wire NLW_memory_reg_0_15_24_24_SPO_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFA8FFFFFFA80000)) 
    command_error_i_1
       (.I0(command_error_reg_0),
        .I1(command_error_i_3_n_0),
        .I2(command_error_reg_1),
        .I3(command_error_reg_2),
        .I4(pending),
        .I5(status_word[1]),
        .O(command_error_reg));
  LUT6 #(
    .INIT(64'h4733470047334733)) 
    command_error_i_3
       (.I0(scan_complete),
        .I1(command_word[26]),
        .I2(command_error114_out),
        .I3(command_word[25]),
        .I4(used[4]),
        .I5(\status_word[30] ),
        .O(command_error_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(used[0]),
        .O(\count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F00F0F0F0EF0)) 
    \count[1]_i_1 
       (.I0(used[3]),
        .I1(used[2]),
        .I2(used[1]),
        .I3(in_read),
        .I4(\wr_pointer[3]_i_4_n_0 ),
        .I5(used[0]),
        .O(\count[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC03FF00FF0003EC)) 
    \count[2]_i_1 
       (.I0(used[3]),
        .I1(\wr_pointer[3]_i_4_n_0 ),
        .I2(in_read),
        .I3(used[2]),
        .I4(used[1]),
        .I5(used[0]),
        .O(\count[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE1F0F0F0F0F0F01A)) 
    \count[3]_i_1 
       (.I0(\wr_pointer[3]_i_4_n_0 ),
        .I1(in_read),
        .I2(used[3]),
        .I3(used[0]),
        .I4(used[2]),
        .I5(used[1]),
        .O(\count[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0C0CF60CF60CF60C)) 
    \count[4]_i_2 
       (.I0(\count[4]_i_4_n_0 ),
        .I1(in_write),
        .I2(used[4]),
        .I3(\status_word[30] ),
        .I4(\count_reg[0]_0 ),
        .I5(stage2_valid),
        .O(\count[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0080008033B3)) 
    \count[4]_i_3 
       (.I0(\count[4]_i_6_n_0 ),
        .I1(in_write),
        .I2(used[0]),
        .I3(\count[4]_i_7_n_0 ),
        .I4(used[4]),
        .I5(\count[4]_i_4_n_0 ),
        .O(\count[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[4]_i_4 
       (.I0(used[0]),
        .I1(used[1]),
        .I2(used[2]),
        .I3(used[3]),
        .O(\count[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h01000000)) 
    \count[4]_i_5__0 
       (.I0(command_word[26]),
        .I1(command_word[25]),
        .I2(command_word[27]),
        .I3(pending),
        .I4(\status_word[30] ),
        .O(in_write));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hA222)) 
    \count[4]_i_6 
       (.I0(used[3]),
        .I1(\status_word[30] ),
        .I2(\count_reg[0]_0 ),
        .I3(stage2_valid),
        .O(\count[4]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \count[4]_i_7 
       (.I0(used[1]),
        .I1(used[2]),
        .O(\count[4]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(clk),
        .CE(\count[4]_i_2_n_0 ),
        .D(\count[0]_i_1_n_0 ),
        .Q(used[0]),
        .R(\count_reg[4]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(clk),
        .CE(\count[4]_i_2_n_0 ),
        .D(\count[1]_i_1_n_0 ),
        .Q(used[1]),
        .R(\count_reg[4]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(clk),
        .CE(\count[4]_i_2_n_0 ),
        .D(\count[2]_i_1_n_0 ),
        .Q(used[2]),
        .R(\count_reg[4]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(clk),
        .CE(\count[4]_i_2_n_0 ),
        .D(\count[3]_i_1_n_0 ),
        .Q(used[3]),
        .R(\count_reg[4]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(clk),
        .CE(\count[4]_i_2_n_0 ),
        .D(\count[4]_i_3_n_0 ),
        .Q(used[4]),
        .R(\count_reg[4]_0 ));
  LUT6 #(
    .INIT(64'h80A80000AAAA80A8)) 
    \input_peak[4]_i_3 
       (.I0(\status_word[30] ),
        .I1(\input_peak[4]_i_5_n_0 ),
        .I2(used[3]),
        .I3(Q[3]),
        .I4(used[4]),
        .I5(Q[4]),
        .O(input_peak));
  LUT6 #(
    .INIT(64'h44D444D4D4DD44D4)) 
    \input_peak[4]_i_5 
       (.I0(Q[2]),
        .I1(used[2]),
        .I2(used[1]),
        .I3(Q[1]),
        .I4(used[0]),
        .I5(Q[0]),
        .O(\input_peak[4]_i_5_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "400" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M memory_reg_0_15_0_5
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(command_word[1:0]),
        .DIB(command_word[3:2]),
        .DIC(command_word[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(sample_word[1:0]),
        .DOB(sample_word[3:2]),
        .DOC(sample_word[5:4]),
        .DOD(NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1_n_0));
  LUT6 #(
    .INIT(64'h4044444444444444)) 
    memory_reg_0_15_0_5_i_1
       (.I0(\wr_pointer[3]_i_4_n_0 ),
        .I1(reset_n),
        .I2(command_word[26]),
        .I3(command_word[25]),
        .I4(pending),
        .I5(command_word[27]),
        .O(memory_reg_0_15_0_5_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "400" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M memory_reg_0_15_12_17
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(command_word[13:12]),
        .DIB(command_word[15:14]),
        .DIC(command_word[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(sample_word[13:12]),
        .DOB(sample_word[15:14]),
        .DOC(sample_word[17:16]),
        .DOD(NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "400" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M memory_reg_0_15_18_23
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(command_word[19:18]),
        .DIB(command_word[21:20]),
        .DIC(command_word[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(sample_word[19:18]),
        .DOB(sample_word[21:20]),
        .DOC(sample_word[23:22]),
        .DOD(NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "400" *) 
  (* RTL_RAM_NAME = "inst/input_fifo/memory_reg_0_15_24_24" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM32X1D memory_reg_0_15_24_24
       (.A0(pointer[0]),
        .A1(pointer[1]),
        .A2(pointer[2]),
        .A3(pointer[3]),
        .A4(1'b0),
        .D(command_word[24]),
        .DPO(sample_word[24]),
        .DPRA0(\rd_pointer_reg_n_0_[0] ),
        .DPRA1(\rd_pointer_reg_n_0_[1] ),
        .DPRA2(\rd_pointer_reg_n_0_[2] ),
        .DPRA3(\rd_pointer_reg_n_0_[3] ),
        .DPRA4(1'b0),
        .SPO(NLW_memory_reg_0_15_24_24_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "400" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M memory_reg_0_15_6_11
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(command_word[7:6]),
        .DIB(command_word[9:8]),
        .DIC(command_word[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(sample_word[7:6]),
        .DOB(sample_word[9:8]),
        .DOC(sample_word[11:10]),
        .DOD(NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1_n_0));
  LUT6 #(
    .INIT(64'h0002020200020002)) 
    \meta0[in_range]_i_1 
       (.I0(\meta0[in_range]_i_2_n_0 ),
        .I1(sample_word[14]),
        .I2(sample_word[15]),
        .I3(sample_word[13]),
        .I4(sample_word[12]),
        .I5(\meta0[in_range]_i_3_n_0 ),
        .O(angle01));
  LUT6 #(
    .INIT(64'hFFFEFFFF00000000)) 
    \meta0[in_range]_i_2 
       (.I0(sample_word[8]),
        .I1(sample_word[7]),
        .I2(\meta0[in_range]_i_4_n_0 ),
        .I3(\meta0[in_range]_i_5_n_0 ),
        .I4(\meta0[in_range]_i_6_n_0 ),
        .I5(\meta0[in_range]_i_7_n_0 ),
        .O(\meta0[in_range]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF7FFF7FFF7F7F)) 
    \meta0[in_range]_i_3 
       (.I0(sample_word[9]),
        .I1(sample_word[10]),
        .I2(sample_word[11]),
        .I3(sample_word[8]),
        .I4(\meta0[in_range]_i_8_n_0 ),
        .I5(\meta0[in_range]_i_9_n_0 ),
        .O(\meta0[in_range]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h88888880)) 
    \meta0[in_range]_i_4 
       (.I0(sample_word[6]),
        .I1(sample_word[5]),
        .I2(sample_word[3]),
        .I3(sample_word[4]),
        .I4(sample_word[2]),
        .O(\meta0[in_range]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \meta0[in_range]_i_5 
       (.I0(sample_word[12]),
        .I1(sample_word[11]),
        .I2(sample_word[10]),
        .I3(sample_word[9]),
        .O(\meta0[in_range]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \meta0[in_range]_i_6 
       (.I0(sample_word[14]),
        .I1(sample_word[15]),
        .I2(sample_word[13]),
        .O(\meta0[in_range]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h01555555FFFFFFFF)) 
    \meta0[in_range]_i_7 
       (.I0(sample_word[23]),
        .I1(sample_word[19]),
        .I2(sample_word[20]),
        .I3(sample_word[22]),
        .I4(sample_word[21]),
        .I5(sample_word[24]),
        .O(\meta0[in_range]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \meta0[in_range]_i_8 
       (.I0(sample_word[7]),
        .I1(sample_word[6]),
        .I2(sample_word[5]),
        .O(\meta0[in_range]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \meta0[in_range]_i_9 
       (.I0(sample_word[0]),
        .I1(sample_word[1]),
        .I2(sample_word[2]),
        .I3(sample_word[4]),
        .I4(sample_word[3]),
        .O(\meta0[in_range]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF2222E222)) 
    \meta0[sector][0]_i_1 
       (.I0(D[0]),
        .I1(angle0),
        .I2(angle01),
        .I3(\meta0[sector][1]_i_3_n_0 ),
        .I4(sector_for1),
        .I5(\meta0[sector] ),
        .O(\meta0_reg[sector][0] ));
  LUT6 #(
    .INIT(64'hFFFFFFFF222222E2)) 
    \meta0[sector][1]_i_1 
       (.I0(D[1]),
        .I1(angle0),
        .I2(angle01),
        .I3(sector_for1),
        .I4(\meta0[sector][1]_i_3_n_0 ),
        .I5(\meta0[sector] ),
        .O(\meta0_reg[sector][1] ));
  LUT6 #(
    .INIT(64'hFFAA0000AAAA1010)) 
    \meta0[sector][1]_i_2 
       (.I0(sample_word[23]),
        .I1(sample_word[21]),
        .I2(\meta0[sector][1]_i_5_n_0 ),
        .I3(\meta0[sector][1]_i_6_n_0 ),
        .I4(sample_word[24]),
        .I5(sample_word[22]),
        .O(sector_for1));
  LUT6 #(
    .INIT(64'h1111111101111111)) 
    \meta0[sector][1]_i_3 
       (.I0(sample_word[24]),
        .I1(sample_word[23]),
        .I2(sample_word[22]),
        .I3(sample_word[21]),
        .I4(sample_word[20]),
        .I5(\meta0[sector][1]_i_7_n_0 ),
        .O(\meta0[sector][1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    \meta0[sector][1]_i_4 
       (.I0(sector_for1),
        .I1(sample_word[24]),
        .I2(in_read),
        .I3(\meta0[sector][1]_i_8_n_0 ),
        .I4(\meta0[sector][1]_i_9_n_0 ),
        .I5(angle01),
        .O(\meta0[sector] ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \meta0[sector][1]_i_5 
       (.I0(sample_word[16]),
        .I1(sample_word[17]),
        .I2(sample_word[18]),
        .I3(sample_word[20]),
        .I4(sample_word[19]),
        .O(\meta0[sector][1]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFEFEFEEE)) 
    \meta0[sector][1]_i_6 
       (.I0(sample_word[21]),
        .I1(sample_word[20]),
        .I2(sample_word[19]),
        .I3(sample_word[17]),
        .I4(sample_word[18]),
        .O(\meta0[sector][1]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h01FF)) 
    \meta0[sector][1]_i_7 
       (.I0(sample_word[16]),
        .I1(sample_word[17]),
        .I2(sample_word[18]),
        .I3(sample_word[19]),
        .O(\meta0[sector][1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF8000)) 
    \meta0[sector][1]_i_8 
       (.I0(sample_word[21]),
        .I1(sample_word[22]),
        .I2(sample_word[20]),
        .I3(sample_word[23]),
        .I4(\meta0[sector][1]_i_3_n_0 ),
        .O(\meta0[sector][1]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFE)) 
    \meta0[sector][1]_i_9 
       (.I0(used[4]),
        .I1(used[0]),
        .I2(used[1]),
        .I3(used[2]),
        .I4(used[3]),
        .I5(\count_reg[4]_0 ),
        .O(\meta0[sector][1]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0F2A002A00000000)) 
    obstacle_led_i_1
       (.I0(obstacle_led),
        .I1(obstacle_led_reg_0),
        .I2(command_word[27]),
        .I3(obstacle_led_i_3_n_0),
        .I4(CO),
        .I5(reset_n),
        .O(obstacle_led_reg));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    obstacle_led_i_3
       (.I0(command_word[25]),
        .I1(command_word[26]),
        .I2(\status_word[30] ),
        .I3(pending),
        .I4(scan_active_reg[0]),
        .I5(command_word[27]),
        .O(obstacle_led_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFFF0080)) 
    \rd_pointer[0]_i_1 
       (.I0(in_available),
        .I1(in_read),
        .I2(\rd_pointer_reg_n_0_[3] ),
        .I3(\rd_pointer[0]_i_5_n_0 ),
        .I4(\count_reg[4]_0 ),
        .O(\rd_pointer[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    \rd_pointer[0]_i_2 
       (.I0(used[4]),
        .I1(used[0]),
        .I2(used[1]),
        .I3(used[2]),
        .I4(used[3]),
        .I5(in_read),
        .O(do_read));
  LUT1 #(
    .INIT(2'h1)) 
    \rd_pointer[0]_i_3 
       (.I0(\rd_pointer_reg_n_0_[0] ),
        .O(\rd_pointer[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \rd_pointer[0]_i_5 
       (.I0(\rd_pointer_reg_n_0_[1] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[2] ),
        .O(\rd_pointer[0]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_pointer[1]_i_1 
       (.I0(\rd_pointer_reg_n_0_[0] ),
        .I1(\rd_pointer_reg_n_0_[1] ),
        .O(\rd_pointer[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rd_pointer[2]_i_1 
       (.I0(\rd_pointer_reg_n_0_[1] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[2] ),
        .O(\rd_pointer[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rd_pointer[3]_i_1 
       (.I0(\rd_pointer_reg_n_0_[2] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[1] ),
        .I3(\rd_pointer_reg_n_0_[3] ),
        .O(\rd_pointer[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[0] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[0]_i_3_n_0 ),
        .Q(\rd_pointer_reg_n_0_[0] ),
        .R(\rd_pointer[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[1] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[1]_i_1_n_0 ),
        .Q(\rd_pointer_reg_n_0_[1] ),
        .R(\rd_pointer[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[2] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[2]_i_1_n_0 ),
        .Q(\rd_pointer_reg_n_0_[2] ),
        .R(\rd_pointer[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[3] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[3]_i_1_n_0 ),
        .Q(\rd_pointer_reg_n_0_[3] ),
        .R(\rd_pointer[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000BAFF0000BA00)) 
    \reason[1]_i_1 
       (.I0(\reason_reg[1]_0 ),
        .I1(O38),
        .I2(\reason_reg[1]_1 ),
        .I3(scan_complete),
        .I4(\count_reg[4]_0 ),
        .I5(status_word[0]),
        .O(\reason_reg[1] ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \reason[1]_i_5 
       (.I0(command_word[26]),
        .I1(command_word[25]),
        .I2(\status_word[30] ),
        .I3(pending),
        .I4(scan_active_reg[0]),
        .I5(command_word[27]),
        .O(scan_complete));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    scan_active_i_1
       (.I0(scan_active_i_2_n_0),
        .I1(reset_n),
        .O(reset_n_0));
  LUT6 #(
    .INIT(64'h0503373305000400)) 
    scan_active_i_2
       (.I0(command_word[26]),
        .I1(obstacle_led_i_3_n_0),
        .I2(command_word[27]),
        .I3(command_error114_out),
        .I4(obstacle_led_reg_0),
        .I5(\status_word[30] ),
        .O(scan_active_i_2_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    \status_word[28]_INST_0 
       (.I0(in_available),
        .I1(stage2_valid),
        .I2(stage0_valid),
        .I3(stage1_valid),
        .I4(status_word[2]),
        .O(scan_active_reg[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \status_word[28]_INST_0_i_1 
       (.I0(used[3]),
        .I1(used[2]),
        .I2(used[1]),
        .I3(used[0]),
        .I4(used[4]),
        .O(in_available));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \status_word[30]_INST_0 
       (.I0(\status_word[30] ),
        .I1(used[4]),
        .O(scan_active_reg[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_pointer[0]_i_1 
       (.I0(pointer[0]),
        .O(\wr_pointer[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_pointer[1]_i_1 
       (.I0(pointer[0]),
        .I1(pointer[1]),
        .O(\wr_pointer[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_pointer[2]_i_1 
       (.I0(pointer[1]),
        .I1(pointer[0]),
        .I2(pointer[2]),
        .O(\wr_pointer[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00008000)) 
    \wr_pointer[3]_i_1 
       (.I0(pointer[1]),
        .I1(pointer[0]),
        .I2(pointer[2]),
        .I3(pointer[3]),
        .I4(\wr_pointer[3]_i_4_n_0 ),
        .I5(\count_reg[4]_0 ),
        .O(\wr_pointer[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001000000)) 
    \wr_pointer[3]_i_2 
       (.I0(command_word[26]),
        .I1(command_word[25]),
        .I2(command_word[27]),
        .I3(pending),
        .I4(\status_word[30] ),
        .I5(used[4]),
        .O(do_write));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \wr_pointer[3]_i_3 
       (.I0(pointer[2]),
        .I1(pointer[0]),
        .I2(pointer[1]),
        .I3(pointer[3]),
        .O(\wr_pointer[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFBF)) 
    \wr_pointer[3]_i_4 
       (.I0(used[4]),
        .I1(\status_word[30] ),
        .I2(pending),
        .I3(command_word[27]),
        .I4(command_word[25]),
        .I5(command_word[26]),
        .O(\wr_pointer[3]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[0] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[0]_i_1_n_0 ),
        .Q(pointer[0]),
        .R(\wr_pointer[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[1] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[1]_i_1_n_0 ),
        .Q(pointer[1]),
        .R(\wr_pointer[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[2] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[2]_i_1_n_0 ),
        .Q(pointer[2]),
        .R(\wr_pointer[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[3] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[3]_i_3_n_0 ),
        .Q(pointer[3]),
        .R(\wr_pointer[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \xy_word[31]_i_5 
       (.I0(command_word[28]),
        .I1(status_word[3]),
        .I2(reset_n),
        .O(pending));
endmodule

(* ORIG_REF_NAME = "lidar_fifo" *) 
module lidar_system_lidar_accel_0_0_lidar_fifo__parameterized0
   (stage2_valid_reg,
    angle0,
    used,
    \command_word[30] ,
    E,
    \count_reg[4]_0 ,
    \command_word[29] ,
    \command_word[29]_0 ,
    command_error114_out,
    D,
    \count_reg[4]_1 ,
    \count_reg[4]_2 ,
    \command_word[30]_0 ,
    \count_reg[3]_0 ,
    scan_active_reg,
    \command_word[30]_1 ,
    \meta2[in_range] ,
    coeff1,
    in_read,
    \command_word[0] ,
    scan_active_reg_0,
    \meta2_reg[sector][1] ,
    \meta2_reg[distance_mm][15] ,
    \command_word[30]_2 ,
    \meta2_reg[sector][1]_0 ,
    \command_word[30]_3 ,
    \meta2_reg[sector][1]_1 ,
    \meta2_reg[sector][0] ,
    \command_word[30]_4 ,
    \rejected_count_reg[0] ,
    \rejected_count_reg[7] ,
    \rejected_count_reg[11] ,
    \rejected_count_reg[15] ,
    \work_cycles_reg[0] ,
    \work_cycles_reg[7] ,
    \work_cycles_reg[11] ,
    \work_cycles_reg[15] ,
    \work_cycles_reg[19] ,
    \work_cycles_reg[23] ,
    \work_cycles_reg[27] ,
    \work_cycles_reg[31] ,
    \blocked_cycles_reg[0] ,
    \blocked_cycles_reg[7] ,
    \blocked_cycles_reg[11] ,
    \blocked_cycles_reg[15] ,
    \blocked_cycles_reg[19] ,
    \blocked_cycles_reg[23] ,
    \blocked_cycles_reg[27] ,
    \blocked_cycles_reg[31] ,
    stage0_valid_reg,
    stage1_valid_reg,
    scan_active_reg_1,
    blocked_cycles_reg,
    pending,
    work_cycles_reg,
    rejected_count_reg,
    angle01,
    \rejected_count_reg[0]_0 ,
    stage2_valid,
    \meta2_reg[in_range]__0 ,
    command_word,
    status_word,
    in_available,
    stage0_valid,
    stage1_valid,
    Q,
    plusOp,
    \input_peak_reg[4] ,
    O,
    \blocked_cycles_reg[31]_0 ,
    \blocked_cycles_reg[27]_0 ,
    \blocked_cycles_reg[23]_0 ,
    \blocked_cycles_reg[19]_0 ,
    \blocked_cycles_reg[15]_0 ,
    \blocked_cycles_reg[11]_0 ,
    \blocked_cycles_reg[7]_0 ,
    \work_cycles_reg[31]_0 ,
    \work_cycles_reg[31]_1 ,
    \work_cycles_reg[27]_0 ,
    \work_cycles_reg[23]_0 ,
    \work_cycles_reg[19]_0 ,
    \work_cycles_reg[15]_0 ,
    \work_cycles_reg[11]_0 ,
    \work_cycles_reg[7]_0 ,
    \rejected_count_reg[15]_0 ,
    \rejected_count_reg[15]_1 ,
    \rejected_count_reg[11]_0 ,
    \rejected_count_reg[7]_0 ,
    \threshold_mm_reg[0] ,
    \threshold_mm_reg[0]_0 ,
    \xy_word_reg[0] ,
    \xy_word_reg[0]_0 ,
    \xy_word_reg[1] ,
    \xy_word_reg[2] ,
    \xy_word_reg[3] ,
    \xy_word_reg[4] ,
    \xy_word_reg[5] ,
    \xy_word_reg[6] ,
    \xy_word_reg[7] ,
    \xy_word_reg[8] ,
    \xy_word_reg[9] ,
    \xy_word_reg[10] ,
    \xy_word_reg[11] ,
    \xy_word_reg[12] ,
    \xy_word_reg[13] ,
    \xy_word_reg[14] ,
    \xy_word_reg[15] ,
    \xy_word_reg[16] ,
    \xy_word_reg[17] ,
    \xy_word_reg[18] ,
    \xy_word_reg[19] ,
    \xy_word_reg[20] ,
    \xy_word_reg[21] ,
    \xy_word_reg[22] ,
    \xy_word_reg[23] ,
    \xy_word_reg[24] ,
    \xy_word_reg[25] ,
    \xy_word_reg[26] ,
    \xy_word_reg[27] ,
    \xy_word_reg[28] ,
    \xy_word_reg[29] ,
    \xy_word_reg[30] ,
    \xy_word_reg[31] ,
    \min_distance_reg[1][0] ,
    P,
    memory_reg_0_15_12_17_0,
    memory_reg_0_15_30_33_i_5_0,
    \min_distance_reg[3][15] ,
    CO,
    \output_peak_reg[0] ,
    input_peak,
    reset_n,
    clk);
  output stage2_valid_reg;
  output angle0;
  output [0:0]used;
  output \command_word[30] ;
  output [0:0]E;
  output \count_reg[4]_0 ;
  output \command_word[29] ;
  output \command_word[29]_0 ;
  output command_error114_out;
  output [15:0]D;
  output [4:0]\count_reg[4]_1 ;
  output [4:0]\count_reg[4]_2 ;
  output [0:0]\command_word[30]_0 ;
  output [0:0]\count_reg[3]_0 ;
  output scan_active_reg;
  output [0:0]\command_word[30]_1 ;
  output \meta2[in_range] ;
  output coeff1;
  output in_read;
  output [31:0]\command_word[0] ;
  output scan_active_reg_0;
  output [0:0]\meta2_reg[sector][1] ;
  output [15:0]\meta2_reg[distance_mm][15] ;
  output \command_word[30]_2 ;
  output [0:0]\meta2_reg[sector][1]_0 ;
  output [0:0]\command_word[30]_3 ;
  output [0:0]\meta2_reg[sector][1]_1 ;
  output [0:0]\meta2_reg[sector][0] ;
  output [0:0]\command_word[30]_4 ;
  output [3:0]\rejected_count_reg[0] ;
  output [3:0]\rejected_count_reg[7] ;
  output [3:0]\rejected_count_reg[11] ;
  output [3:0]\rejected_count_reg[15] ;
  output [3:0]\work_cycles_reg[0] ;
  output [3:0]\work_cycles_reg[7] ;
  output [3:0]\work_cycles_reg[11] ;
  output [3:0]\work_cycles_reg[15] ;
  output [3:0]\work_cycles_reg[19] ;
  output [3:0]\work_cycles_reg[23] ;
  output [3:0]\work_cycles_reg[27] ;
  output [3:0]\work_cycles_reg[31] ;
  output [3:0]\blocked_cycles_reg[0] ;
  output [3:0]\blocked_cycles_reg[7] ;
  output [3:0]\blocked_cycles_reg[11] ;
  output [3:0]\blocked_cycles_reg[15] ;
  output [3:0]\blocked_cycles_reg[19] ;
  output [3:0]\blocked_cycles_reg[23] ;
  output [3:0]\blocked_cycles_reg[27] ;
  output [3:0]\blocked_cycles_reg[31] ;
  output stage0_valid_reg;
  output stage1_valid_reg;
  output scan_active_reg_1;
  input [31:0]blocked_cycles_reg;
  input pending;
  input [31:0]work_cycles_reg;
  input [15:0]rejected_count_reg;
  input angle01;
  input \rejected_count_reg[0]_0 ;
  input stage2_valid;
  input \meta2_reg[in_range]__0 ;
  input [7:0]command_word;
  input [1:0]status_word;
  input in_available;
  input stage0_valid;
  input stage1_valid;
  input [0:0]Q;
  input [14:0]plusOp;
  input [4:0]\input_peak_reg[4] ;
  input [2:0]O;
  input [3:0]\blocked_cycles_reg[31]_0 ;
  input [3:0]\blocked_cycles_reg[27]_0 ;
  input [3:0]\blocked_cycles_reg[23]_0 ;
  input [3:0]\blocked_cycles_reg[19]_0 ;
  input [3:0]\blocked_cycles_reg[15]_0 ;
  input [3:0]\blocked_cycles_reg[11]_0 ;
  input [3:0]\blocked_cycles_reg[7]_0 ;
  input [2:0]\work_cycles_reg[31]_0 ;
  input [3:0]\work_cycles_reg[31]_1 ;
  input [3:0]\work_cycles_reg[27]_0 ;
  input [3:0]\work_cycles_reg[23]_0 ;
  input [3:0]\work_cycles_reg[19]_0 ;
  input [3:0]\work_cycles_reg[15]_0 ;
  input [3:0]\work_cycles_reg[11]_0 ;
  input [3:0]\work_cycles_reg[7]_0 ;
  input [2:0]\rejected_count_reg[15]_0 ;
  input [3:0]\rejected_count_reg[15]_1 ;
  input [3:0]\rejected_count_reg[11]_0 ;
  input [3:0]\rejected_count_reg[7]_0 ;
  input \threshold_mm_reg[0] ;
  input \threshold_mm_reg[0]_0 ;
  input \xy_word_reg[0] ;
  input \xy_word_reg[0]_0 ;
  input \xy_word_reg[1] ;
  input \xy_word_reg[2] ;
  input \xy_word_reg[3] ;
  input \xy_word_reg[4] ;
  input \xy_word_reg[5] ;
  input \xy_word_reg[6] ;
  input \xy_word_reg[7] ;
  input \xy_word_reg[8] ;
  input \xy_word_reg[9] ;
  input \xy_word_reg[10] ;
  input \xy_word_reg[11] ;
  input \xy_word_reg[12] ;
  input \xy_word_reg[13] ;
  input \xy_word_reg[14] ;
  input \xy_word_reg[15] ;
  input \xy_word_reg[16] ;
  input \xy_word_reg[17] ;
  input \xy_word_reg[18] ;
  input \xy_word_reg[19] ;
  input \xy_word_reg[20] ;
  input \xy_word_reg[21] ;
  input \xy_word_reg[22] ;
  input \xy_word_reg[23] ;
  input \xy_word_reg[24] ;
  input \xy_word_reg[25] ;
  input \xy_word_reg[26] ;
  input \xy_word_reg[27] ;
  input \xy_word_reg[28] ;
  input \xy_word_reg[29] ;
  input \xy_word_reg[30] ;
  input \xy_word_reg[31] ;
  input [1:0]\min_distance_reg[1][0] ;
  input [15:0]P;
  input [15:0]memory_reg_0_15_12_17_0;
  input [15:0]memory_reg_0_15_30_33_i_5_0;
  input [15:0]\min_distance_reg[3][15] ;
  input [0:0]CO;
  input [4:0]\output_peak_reg[0] ;
  input input_peak;
  input reset_n;
  input clk;

  wire [0:0]CO;
  wire [15:0]D;
  wire [0:0]E;
  wire [2:0]O;
  wire [15:0]P;
  wire [0:0]Q;
  wire angle0;
  wire angle01;
  wire \blocked_cycles[0]_i_3_n_0 ;
  wire \blocked_cycles[0]_i_4_n_0 ;
  wire \blocked_cycles[0]_i_5_n_0 ;
  wire \blocked_cycles[0]_i_6_n_0 ;
  wire \blocked_cycles[0]_i_7_n_0 ;
  wire \blocked_cycles[12]_i_2_n_0 ;
  wire \blocked_cycles[12]_i_3_n_0 ;
  wire \blocked_cycles[12]_i_4_n_0 ;
  wire \blocked_cycles[12]_i_5_n_0 ;
  wire \blocked_cycles[16]_i_2_n_0 ;
  wire \blocked_cycles[16]_i_3_n_0 ;
  wire \blocked_cycles[16]_i_4_n_0 ;
  wire \blocked_cycles[16]_i_5_n_0 ;
  wire \blocked_cycles[20]_i_2_n_0 ;
  wire \blocked_cycles[20]_i_3_n_0 ;
  wire \blocked_cycles[20]_i_4_n_0 ;
  wire \blocked_cycles[20]_i_5_n_0 ;
  wire \blocked_cycles[24]_i_2_n_0 ;
  wire \blocked_cycles[24]_i_3_n_0 ;
  wire \blocked_cycles[24]_i_4_n_0 ;
  wire \blocked_cycles[24]_i_5_n_0 ;
  wire \blocked_cycles[28]_i_2_n_0 ;
  wire \blocked_cycles[28]_i_3_n_0 ;
  wire \blocked_cycles[28]_i_4_n_0 ;
  wire \blocked_cycles[28]_i_5_n_0 ;
  wire \blocked_cycles[4]_i_2_n_0 ;
  wire \blocked_cycles[4]_i_3_n_0 ;
  wire \blocked_cycles[4]_i_4_n_0 ;
  wire \blocked_cycles[4]_i_5_n_0 ;
  wire \blocked_cycles[8]_i_2_n_0 ;
  wire \blocked_cycles[8]_i_3_n_0 ;
  wire \blocked_cycles[8]_i_4_n_0 ;
  wire \blocked_cycles[8]_i_5_n_0 ;
  wire [31:0]blocked_cycles_reg;
  wire [3:0]\blocked_cycles_reg[0] ;
  wire \blocked_cycles_reg[0]_i_2_n_0 ;
  wire \blocked_cycles_reg[0]_i_2_n_1 ;
  wire \blocked_cycles_reg[0]_i_2_n_2 ;
  wire \blocked_cycles_reg[0]_i_2_n_3 ;
  wire [3:0]\blocked_cycles_reg[11] ;
  wire [3:0]\blocked_cycles_reg[11]_0 ;
  wire \blocked_cycles_reg[12]_i_1_n_0 ;
  wire \blocked_cycles_reg[12]_i_1_n_1 ;
  wire \blocked_cycles_reg[12]_i_1_n_2 ;
  wire \blocked_cycles_reg[12]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[15] ;
  wire [3:0]\blocked_cycles_reg[15]_0 ;
  wire \blocked_cycles_reg[16]_i_1_n_0 ;
  wire \blocked_cycles_reg[16]_i_1_n_1 ;
  wire \blocked_cycles_reg[16]_i_1_n_2 ;
  wire \blocked_cycles_reg[16]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[19] ;
  wire [3:0]\blocked_cycles_reg[19]_0 ;
  wire \blocked_cycles_reg[20]_i_1_n_0 ;
  wire \blocked_cycles_reg[20]_i_1_n_1 ;
  wire \blocked_cycles_reg[20]_i_1_n_2 ;
  wire \blocked_cycles_reg[20]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[23] ;
  wire [3:0]\blocked_cycles_reg[23]_0 ;
  wire \blocked_cycles_reg[24]_i_1_n_0 ;
  wire \blocked_cycles_reg[24]_i_1_n_1 ;
  wire \blocked_cycles_reg[24]_i_1_n_2 ;
  wire \blocked_cycles_reg[24]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[27] ;
  wire [3:0]\blocked_cycles_reg[27]_0 ;
  wire \blocked_cycles_reg[28]_i_1_n_1 ;
  wire \blocked_cycles_reg[28]_i_1_n_2 ;
  wire \blocked_cycles_reg[28]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[31] ;
  wire [3:0]\blocked_cycles_reg[31]_0 ;
  wire \blocked_cycles_reg[4]_i_1_n_0 ;
  wire \blocked_cycles_reg[4]_i_1_n_1 ;
  wire \blocked_cycles_reg[4]_i_1_n_2 ;
  wire \blocked_cycles_reg[4]_i_1_n_3 ;
  wire [3:0]\blocked_cycles_reg[7] ;
  wire [3:0]\blocked_cycles_reg[7]_0 ;
  wire \blocked_cycles_reg[8]_i_1_n_0 ;
  wire \blocked_cycles_reg[8]_i_1_n_1 ;
  wire \blocked_cycles_reg[8]_i_1_n_2 ;
  wire \blocked_cycles_reg[8]_i_1_n_3 ;
  wire clk;
  wire coeff1;
  wire command_error1;
  wire command_error114_out;
  wire [7:0]command_word;
  wire [31:0]\command_word[0] ;
  wire \command_word[29] ;
  wire \command_word[29]_0 ;
  wire \command_word[30] ;
  wire [0:0]\command_word[30]_0 ;
  wire [0:0]\command_word[30]_1 ;
  wire \command_word[30]_2 ;
  wire [0:0]\command_word[30]_3 ;
  wire [0:0]\command_word[30]_4 ;
  wire \count[0]_i_1__0_n_0 ;
  wire \count[1]_i_1__0_n_0 ;
  wire \count[2]_i_1__0_n_0 ;
  wire \count[3]_i_1__0_n_0 ;
  wire \count[4]_i_1_n_0 ;
  wire \count[4]_i_2__0_n_0 ;
  wire \count[4]_i_3__0_n_0 ;
  wire \count[4]_i_4__0_n_0 ;
  wire \count[4]_i_5_n_0 ;
  wire [0:0]\count_reg[3]_0 ;
  wire \count_reg[4]_0 ;
  wire [4:0]\count_reg[4]_1 ;
  wire [4:0]\count_reg[4]_2 ;
  wire do_read;
  wire do_write;
  wire in_available;
  wire in_read;
  wire input_peak;
  wire \input_peak[4]_i_4_n_0 ;
  wire [4:0]\input_peak_reg[4] ;
  wire \last_flags[1]_i_2_n_0 ;
  wire \last_flags[1]_i_3_n_0 ;
  wire memory_reg_0_15_0_5_i_1__0_n_0;
  wire [15:0]memory_reg_0_15_12_17_0;
  wire memory_reg_0_15_30_33_i_10_n_0;
  wire memory_reg_0_15_30_33_i_11_n_0;
  wire memory_reg_0_15_30_33_i_12_n_0;
  wire memory_reg_0_15_30_33_i_13_n_0;
  wire memory_reg_0_15_30_33_i_14_n_0;
  wire memory_reg_0_15_30_33_i_15_n_0;
  wire memory_reg_0_15_30_33_i_16_n_0;
  wire memory_reg_0_15_30_33_i_17_n_0;
  wire memory_reg_0_15_30_33_i_18_n_0;
  wire memory_reg_0_15_30_33_i_19_n_0;
  wire memory_reg_0_15_30_33_i_20_n_0;
  wire memory_reg_0_15_30_33_i_21_n_0;
  wire memory_reg_0_15_30_33_i_22_n_0;
  wire [15:0]memory_reg_0_15_30_33_i_5_0;
  wire memory_reg_0_15_30_33_i_5_n_1;
  wire memory_reg_0_15_30_33_i_5_n_2;
  wire memory_reg_0_15_30_33_i_5_n_3;
  wire memory_reg_0_15_30_33_i_6_n_0;
  wire memory_reg_0_15_30_33_i_6_n_1;
  wire memory_reg_0_15_30_33_i_6_n_2;
  wire memory_reg_0_15_30_33_i_6_n_3;
  wire memory_reg_0_15_30_33_i_7_n_0;
  wire memory_reg_0_15_30_33_i_8_n_0;
  wire memory_reg_0_15_30_33_i_9_n_0;
  wire \meta2[in_range] ;
  wire [15:0]\meta2_reg[distance_mm][15] ;
  wire \meta2_reg[in_range]__0 ;
  wire [0:0]\meta2_reg[sector][0] ;
  wire [0:0]\meta2_reg[sector][1] ;
  wire [0:0]\meta2_reg[sector][1]_0 ;
  wire [0:0]\meta2_reg[sector][1]_1 ;
  wire \min_distance[2][15]_i_3_n_0 ;
  wire \min_distance[2][15]_i_4_n_0 ;
  wire [1:0]\min_distance_reg[1][0] ;
  wire [15:0]\min_distance_reg[3][15] ;
  wire [33:0]oldest_result;
  wire out_read;
  wire output_peak;
  wire \output_peak[4]_i_4_n_0 ;
  wire [4:0]\output_peak_reg[0] ;
  wire [3:0]output_used;
  wire packed1;
  wire packed120_out;
  wire pending;
  wire [14:0]plusOp;
  wire [3:0]pointer;
  wire \rd_pointer[0]_i_1__0_n_0 ;
  wire \rd_pointer[0]_i_3__0_n_0 ;
  wire \rd_pointer[0]_i_5__0_n_0 ;
  wire \rd_pointer[1]_i_1__0_n_0 ;
  wire \rd_pointer[2]_i_1__0_n_0 ;
  wire \rd_pointer[3]_i_1__0_n_0 ;
  wire \rd_pointer_reg_n_0_[0] ;
  wire \rd_pointer_reg_n_0_[1] ;
  wire \rd_pointer_reg_n_0_[2] ;
  wire \rd_pointer_reg_n_0_[3] ;
  wire \rejected_count[0]_i_3_n_0 ;
  wire \rejected_count[0]_i_4_n_0 ;
  wire \rejected_count[0]_i_5_n_0 ;
  wire \rejected_count[0]_i_6_n_0 ;
  wire \rejected_count[0]_i_7_n_0 ;
  wire \rejected_count[12]_i_2_n_0 ;
  wire \rejected_count[12]_i_3_n_0 ;
  wire \rejected_count[12]_i_4_n_0 ;
  wire \rejected_count[12]_i_5_n_0 ;
  wire \rejected_count[4]_i_2_n_0 ;
  wire \rejected_count[4]_i_3_n_0 ;
  wire \rejected_count[4]_i_4_n_0 ;
  wire \rejected_count[4]_i_5_n_0 ;
  wire \rejected_count[8]_i_2_n_0 ;
  wire \rejected_count[8]_i_3_n_0 ;
  wire \rejected_count[8]_i_4_n_0 ;
  wire \rejected_count[8]_i_5_n_0 ;
  wire [15:0]rejected_count_reg;
  wire [3:0]\rejected_count_reg[0] ;
  wire \rejected_count_reg[0]_0 ;
  wire \rejected_count_reg[0]_i_2_n_0 ;
  wire \rejected_count_reg[0]_i_2_n_1 ;
  wire \rejected_count_reg[0]_i_2_n_2 ;
  wire \rejected_count_reg[0]_i_2_n_3 ;
  wire [3:0]\rejected_count_reg[11] ;
  wire [3:0]\rejected_count_reg[11]_0 ;
  wire \rejected_count_reg[12]_i_1_n_1 ;
  wire \rejected_count_reg[12]_i_1_n_2 ;
  wire \rejected_count_reg[12]_i_1_n_3 ;
  wire [3:0]\rejected_count_reg[15] ;
  wire [2:0]\rejected_count_reg[15]_0 ;
  wire [3:0]\rejected_count_reg[15]_1 ;
  wire \rejected_count_reg[4]_i_1_n_0 ;
  wire \rejected_count_reg[4]_i_1_n_1 ;
  wire \rejected_count_reg[4]_i_1_n_2 ;
  wire \rejected_count_reg[4]_i_1_n_3 ;
  wire [3:0]\rejected_count_reg[7] ;
  wire [3:0]\rejected_count_reg[7]_0 ;
  wire \rejected_count_reg[8]_i_1_n_0 ;
  wire \rejected_count_reg[8]_i_1_n_1 ;
  wire \rejected_count_reg[8]_i_1_n_2 ;
  wire \rejected_count_reg[8]_i_1_n_3 ;
  wire reset_n;
  wire [33:0]result_word;
  wire scan_active_reg;
  wire scan_active_reg_0;
  wire scan_active_reg_1;
  wire stage0_valid;
  wire stage0_valid_reg;
  wire stage1_valid;
  wire stage1_valid_reg;
  wire stage2_valid;
  wire stage2_valid_reg;
  wire [1:0]status_word;
  wire \threshold_mm[15]_i_3_n_0 ;
  wire \threshold_mm_reg[0] ;
  wire \threshold_mm_reg[0]_0 ;
  wire [0:0]used;
  wire work_cycles;
  wire \work_cycles[0]_i_4_n_0 ;
  wire \work_cycles[0]_i_5_n_0 ;
  wire \work_cycles[0]_i_6_n_0 ;
  wire \work_cycles[0]_i_7_n_0 ;
  wire \work_cycles[0]_i_8_n_0 ;
  wire \work_cycles[12]_i_2_n_0 ;
  wire \work_cycles[12]_i_3_n_0 ;
  wire \work_cycles[12]_i_4_n_0 ;
  wire \work_cycles[12]_i_5_n_0 ;
  wire \work_cycles[16]_i_2_n_0 ;
  wire \work_cycles[16]_i_3_n_0 ;
  wire \work_cycles[16]_i_4_n_0 ;
  wire \work_cycles[16]_i_5_n_0 ;
  wire \work_cycles[20]_i_2_n_0 ;
  wire \work_cycles[20]_i_3_n_0 ;
  wire \work_cycles[20]_i_4_n_0 ;
  wire \work_cycles[20]_i_5_n_0 ;
  wire \work_cycles[24]_i_2_n_0 ;
  wire \work_cycles[24]_i_3_n_0 ;
  wire \work_cycles[24]_i_4_n_0 ;
  wire \work_cycles[24]_i_5_n_0 ;
  wire \work_cycles[28]_i_2_n_0 ;
  wire \work_cycles[28]_i_3_n_0 ;
  wire \work_cycles[28]_i_4_n_0 ;
  wire \work_cycles[28]_i_5_n_0 ;
  wire \work_cycles[4]_i_2_n_0 ;
  wire \work_cycles[4]_i_3_n_0 ;
  wire \work_cycles[4]_i_4_n_0 ;
  wire \work_cycles[4]_i_5_n_0 ;
  wire \work_cycles[8]_i_2_n_0 ;
  wire \work_cycles[8]_i_3_n_0 ;
  wire \work_cycles[8]_i_4_n_0 ;
  wire \work_cycles[8]_i_5_n_0 ;
  wire [31:0]work_cycles_reg;
  wire [3:0]\work_cycles_reg[0] ;
  wire \work_cycles_reg[0]_i_2_n_0 ;
  wire \work_cycles_reg[0]_i_2_n_1 ;
  wire \work_cycles_reg[0]_i_2_n_2 ;
  wire \work_cycles_reg[0]_i_2_n_3 ;
  wire [3:0]\work_cycles_reg[11] ;
  wire [3:0]\work_cycles_reg[11]_0 ;
  wire \work_cycles_reg[12]_i_1_n_0 ;
  wire \work_cycles_reg[12]_i_1_n_1 ;
  wire \work_cycles_reg[12]_i_1_n_2 ;
  wire \work_cycles_reg[12]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[15] ;
  wire [3:0]\work_cycles_reg[15]_0 ;
  wire \work_cycles_reg[16]_i_1_n_0 ;
  wire \work_cycles_reg[16]_i_1_n_1 ;
  wire \work_cycles_reg[16]_i_1_n_2 ;
  wire \work_cycles_reg[16]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[19] ;
  wire [3:0]\work_cycles_reg[19]_0 ;
  wire \work_cycles_reg[20]_i_1_n_0 ;
  wire \work_cycles_reg[20]_i_1_n_1 ;
  wire \work_cycles_reg[20]_i_1_n_2 ;
  wire \work_cycles_reg[20]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[23] ;
  wire [3:0]\work_cycles_reg[23]_0 ;
  wire \work_cycles_reg[24]_i_1_n_0 ;
  wire \work_cycles_reg[24]_i_1_n_1 ;
  wire \work_cycles_reg[24]_i_1_n_2 ;
  wire \work_cycles_reg[24]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[27] ;
  wire [3:0]\work_cycles_reg[27]_0 ;
  wire \work_cycles_reg[28]_i_1_n_1 ;
  wire \work_cycles_reg[28]_i_1_n_2 ;
  wire \work_cycles_reg[28]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[31] ;
  wire [2:0]\work_cycles_reg[31]_0 ;
  wire [3:0]\work_cycles_reg[31]_1 ;
  wire \work_cycles_reg[4]_i_1_n_0 ;
  wire \work_cycles_reg[4]_i_1_n_1 ;
  wire \work_cycles_reg[4]_i_1_n_2 ;
  wire \work_cycles_reg[4]_i_1_n_3 ;
  wire [3:0]\work_cycles_reg[7] ;
  wire [3:0]\work_cycles_reg[7]_0 ;
  wire \work_cycles_reg[8]_i_1_n_0 ;
  wire \work_cycles_reg[8]_i_1_n_1 ;
  wire \work_cycles_reg[8]_i_1_n_2 ;
  wire \work_cycles_reg[8]_i_1_n_3 ;
  wire \wr_pointer[0]_i_1__0_n_0 ;
  wire \wr_pointer[1]_i_1__0_n_0 ;
  wire \wr_pointer[2]_i_1__0_n_0 ;
  wire \wr_pointer[3]_i_1__0_n_0 ;
  wire \wr_pointer[3]_i_3__0_n_0 ;
  wire \wr_pointer[3]_i_4__0_n_0 ;
  wire \xy_word_reg[0] ;
  wire \xy_word_reg[0]_0 ;
  wire \xy_word_reg[10] ;
  wire \xy_word_reg[11] ;
  wire \xy_word_reg[12] ;
  wire \xy_word_reg[13] ;
  wire \xy_word_reg[14] ;
  wire \xy_word_reg[15] ;
  wire \xy_word_reg[16] ;
  wire \xy_word_reg[17] ;
  wire \xy_word_reg[18] ;
  wire \xy_word_reg[19] ;
  wire \xy_word_reg[1] ;
  wire \xy_word_reg[20] ;
  wire \xy_word_reg[21] ;
  wire \xy_word_reg[22] ;
  wire \xy_word_reg[23] ;
  wire \xy_word_reg[24] ;
  wire \xy_word_reg[25] ;
  wire \xy_word_reg[26] ;
  wire \xy_word_reg[27] ;
  wire \xy_word_reg[28] ;
  wire \xy_word_reg[29] ;
  wire \xy_word_reg[2] ;
  wire \xy_word_reg[30] ;
  wire \xy_word_reg[31] ;
  wire \xy_word_reg[3] ;
  wire \xy_word_reg[4] ;
  wire \xy_word_reg[5] ;
  wire \xy_word_reg[6] ;
  wire \xy_word_reg[7] ;
  wire \xy_word_reg[8] ;
  wire \xy_word_reg[9] ;
  wire [3:3]\NLW_blocked_cycles_reg[28]_i_1_CO_UNCONNECTED ;
  wire [1:0]NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_30_33_DOC_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_30_33_DOD_UNCONNECTED;
  wire [3:0]NLW_memory_reg_0_15_30_33_i_5_O_UNCONNECTED;
  wire [3:0]NLW_memory_reg_0_15_30_33_i_6_O_UNCONNECTED;
  wire [1:0]NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED;
  wire [3:3]\NLW_rejected_count_reg[12]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_work_cycles_reg[28]_i_1_CO_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h2)) 
    \angle0[8]_i_1 
       (.I0(angle0),
        .I1(angle01),
        .O(stage2_valid_reg));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hF8888888)) 
    \blocked_cycles[0]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\rejected_count_reg[0]_0 ),
        .I3(stage2_valid),
        .I4(used),
        .O(scan_active_reg_0));
  LUT3 #(
    .INIT(8'h38)) 
    \blocked_cycles[0]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(blocked_cycles_reg[0]),
        .O(\blocked_cycles[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[0]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[7]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[3]),
        .O(\blocked_cycles[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[0]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[7]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[2]),
        .O(\blocked_cycles[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[0]_i_6 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[7]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[1]),
        .O(\blocked_cycles[0]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h45)) 
    \blocked_cycles[0]_i_7 
       (.I0(blocked_cycles_reg[0]),
        .I1(\input_peak[4]_i_4_n_0 ),
        .I2(pending),
        .O(\blocked_cycles[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[12]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[19]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[15]),
        .O(\blocked_cycles[12]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[12]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[19]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[14]),
        .O(\blocked_cycles[12]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[12]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[19]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[13]),
        .O(\blocked_cycles[12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[12]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[15]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[12]),
        .O(\blocked_cycles[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[16]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[23]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[19]),
        .O(\blocked_cycles[16]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[16]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[23]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[18]),
        .O(\blocked_cycles[16]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[16]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[23]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[17]),
        .O(\blocked_cycles[16]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[16]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[19]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[16]),
        .O(\blocked_cycles[16]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[20]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[27]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[23]),
        .O(\blocked_cycles[20]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[20]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[27]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[22]),
        .O(\blocked_cycles[20]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[20]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[27]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[21]),
        .O(\blocked_cycles[20]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[20]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[23]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[20]),
        .O(\blocked_cycles[20]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[24]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[31]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[27]),
        .O(\blocked_cycles[24]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[24]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[31]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[26]),
        .O(\blocked_cycles[24]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[24]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[31]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[25]),
        .O(\blocked_cycles[24]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[24]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[27]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[24]),
        .O(\blocked_cycles[24]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[28]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(O[2]),
        .I2(pending),
        .I3(blocked_cycles_reg[31]),
        .O(\blocked_cycles[28]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[28]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(O[1]),
        .I2(pending),
        .I3(blocked_cycles_reg[30]),
        .O(\blocked_cycles[28]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[28]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(O[0]),
        .I2(pending),
        .I3(blocked_cycles_reg[29]),
        .O(\blocked_cycles[28]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[28]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[31]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[28]),
        .O(\blocked_cycles[28]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[4]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[11]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[7]),
        .O(\blocked_cycles[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[4]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[11]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[6]),
        .O(\blocked_cycles[4]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[4]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[11]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[5]),
        .O(\blocked_cycles[4]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[4]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[7]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[4]),
        .O(\blocked_cycles[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[8]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[15]_0 [2]),
        .I2(pending),
        .I3(blocked_cycles_reg[11]),
        .O(\blocked_cycles[8]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[8]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[15]_0 [1]),
        .I2(pending),
        .I3(blocked_cycles_reg[10]),
        .O(\blocked_cycles[8]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[8]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[15]_0 [0]),
        .I2(pending),
        .I3(blocked_cycles_reg[9]),
        .O(\blocked_cycles[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \blocked_cycles[8]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\blocked_cycles_reg[11]_0 [3]),
        .I2(pending),
        .I3(blocked_cycles_reg[8]),
        .O(\blocked_cycles[8]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\blocked_cycles_reg[0]_i_2_n_0 ,\blocked_cycles_reg[0]_i_2_n_1 ,\blocked_cycles_reg[0]_i_2_n_2 ,\blocked_cycles_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\blocked_cycles[0]_i_3_n_0 }),
        .O(\blocked_cycles_reg[0] ),
        .S({\blocked_cycles[0]_i_4_n_0 ,\blocked_cycles[0]_i_5_n_0 ,\blocked_cycles[0]_i_6_n_0 ,\blocked_cycles[0]_i_7_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[12]_i_1 
       (.CI(\blocked_cycles_reg[8]_i_1_n_0 ),
        .CO({\blocked_cycles_reg[12]_i_1_n_0 ,\blocked_cycles_reg[12]_i_1_n_1 ,\blocked_cycles_reg[12]_i_1_n_2 ,\blocked_cycles_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[15] ),
        .S({\blocked_cycles[12]_i_2_n_0 ,\blocked_cycles[12]_i_3_n_0 ,\blocked_cycles[12]_i_4_n_0 ,\blocked_cycles[12]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[16]_i_1 
       (.CI(\blocked_cycles_reg[12]_i_1_n_0 ),
        .CO({\blocked_cycles_reg[16]_i_1_n_0 ,\blocked_cycles_reg[16]_i_1_n_1 ,\blocked_cycles_reg[16]_i_1_n_2 ,\blocked_cycles_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[19] ),
        .S({\blocked_cycles[16]_i_2_n_0 ,\blocked_cycles[16]_i_3_n_0 ,\blocked_cycles[16]_i_4_n_0 ,\blocked_cycles[16]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[20]_i_1 
       (.CI(\blocked_cycles_reg[16]_i_1_n_0 ),
        .CO({\blocked_cycles_reg[20]_i_1_n_0 ,\blocked_cycles_reg[20]_i_1_n_1 ,\blocked_cycles_reg[20]_i_1_n_2 ,\blocked_cycles_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[23] ),
        .S({\blocked_cycles[20]_i_2_n_0 ,\blocked_cycles[20]_i_3_n_0 ,\blocked_cycles[20]_i_4_n_0 ,\blocked_cycles[20]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[24]_i_1 
       (.CI(\blocked_cycles_reg[20]_i_1_n_0 ),
        .CO({\blocked_cycles_reg[24]_i_1_n_0 ,\blocked_cycles_reg[24]_i_1_n_1 ,\blocked_cycles_reg[24]_i_1_n_2 ,\blocked_cycles_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[27] ),
        .S({\blocked_cycles[24]_i_2_n_0 ,\blocked_cycles[24]_i_3_n_0 ,\blocked_cycles[24]_i_4_n_0 ,\blocked_cycles[24]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[28]_i_1 
       (.CI(\blocked_cycles_reg[24]_i_1_n_0 ),
        .CO({\NLW_blocked_cycles_reg[28]_i_1_CO_UNCONNECTED [3],\blocked_cycles_reg[28]_i_1_n_1 ,\blocked_cycles_reg[28]_i_1_n_2 ,\blocked_cycles_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[31] ),
        .S({\blocked_cycles[28]_i_2_n_0 ,\blocked_cycles[28]_i_3_n_0 ,\blocked_cycles[28]_i_4_n_0 ,\blocked_cycles[28]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[4]_i_1 
       (.CI(\blocked_cycles_reg[0]_i_2_n_0 ),
        .CO({\blocked_cycles_reg[4]_i_1_n_0 ,\blocked_cycles_reg[4]_i_1_n_1 ,\blocked_cycles_reg[4]_i_1_n_2 ,\blocked_cycles_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[7] ),
        .S({\blocked_cycles[4]_i_2_n_0 ,\blocked_cycles[4]_i_3_n_0 ,\blocked_cycles[4]_i_4_n_0 ,\blocked_cycles[4]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \blocked_cycles_reg[8]_i_1 
       (.CI(\blocked_cycles_reg[4]_i_1_n_0 ),
        .CO({\blocked_cycles_reg[8]_i_1_n_0 ,\blocked_cycles_reg[8]_i_1_n_1 ,\blocked_cycles_reg[8]_i_1_n_2 ,\blocked_cycles_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\blocked_cycles_reg[11] ),
        .S({\blocked_cycles[8]_i_2_n_0 ,\blocked_cycles[8]_i_3_n_0 ,\blocked_cycles[8]_i_4_n_0 ,\blocked_cycles[8]_i_5_n_0 }));
  LUT5 #(
    .INIT(32'hF000F7F0)) 
    command_error_i_4
       (.I0(\count_reg[3]_0 ),
        .I1(\rejected_count_reg[0]_0 ),
        .I2(command_word[7]),
        .I3(command_word[6]),
        .I4(command_word[5]),
        .O(scan_active_reg));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1__0 
       (.I0(output_used[0]),
        .O(\count[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F00F0F0F0EF0)) 
    \count[1]_i_1__0 
       (.I0(output_used[3]),
        .I1(output_used[2]),
        .I2(output_used[1]),
        .I3(out_read),
        .I4(\wr_pointer[3]_i_4__0_n_0 ),
        .I5(output_used[0]),
        .O(\count[1]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFC03FF00FF0003EC)) 
    \count[2]_i_1__0 
       (.I0(output_used[3]),
        .I1(\wr_pointer[3]_i_4__0_n_0 ),
        .I2(out_read),
        .I3(output_used[2]),
        .I4(output_used[1]),
        .I5(output_used[0]),
        .O(\count[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hE1F0F0F0F0F0F01A)) 
    \count[3]_i_1__0 
       (.I0(\wr_pointer[3]_i_4__0_n_0 ),
        .I1(out_read),
        .I2(output_used[3]),
        .I3(output_used[0]),
        .I4(output_used[2]),
        .I5(output_used[1]),
        .O(\count[3]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'hFF6A00C0)) 
    \count[4]_i_1 
       (.I0(\count[4]_i_3__0_n_0 ),
        .I1(\rejected_count_reg[0]_0 ),
        .I2(stage2_valid),
        .I3(used),
        .I4(out_read),
        .O(\count[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0080FFFF)) 
    \count[4]_i_1__0 
       (.I0(command_word[7]),
        .I1(pending),
        .I2(command_word[5]),
        .I3(command_word[6]),
        .I4(reset_n),
        .O(\command_word[30] ));
  LUT5 #(
    .INIT(32'hEAEBEBEB)) 
    \count[4]_i_2__0 
       (.I0(\count[4]_i_4__0_n_0 ),
        .I1(used),
        .I2(\count[4]_i_3__0_n_0 ),
        .I3(stage2_valid),
        .I4(\rejected_count_reg[0]_0 ),
        .O(\count[4]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[4]_i_3__0 
       (.I0(output_used[0]),
        .I1(output_used[1]),
        .I2(output_used[2]),
        .I3(output_used[3]),
        .O(\count[4]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'h0000000020000000)) 
    \count[4]_i_4__0 
       (.I0(output_used[3]),
        .I1(out_read),
        .I2(stage2_valid),
        .I3(\rejected_count_reg[0]_0 ),
        .I4(output_used[0]),
        .I5(\count[4]_i_5_n_0 ),
        .O(\count[4]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \count[4]_i_5 
       (.I0(output_used[1]),
        .I1(output_used[2]),
        .O(\count[4]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(clk),
        .CE(\count[4]_i_1_n_0 ),
        .D(\count[0]_i_1__0_n_0 ),
        .Q(output_used[0]),
        .R(\command_word[30] ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(clk),
        .CE(\count[4]_i_1_n_0 ),
        .D(\count[1]_i_1__0_n_0 ),
        .Q(output_used[1]),
        .R(\command_word[30] ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(clk),
        .CE(\count[4]_i_1_n_0 ),
        .D(\count[2]_i_1__0_n_0 ),
        .Q(output_used[2]),
        .R(\command_word[30] ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(clk),
        .CE(\count[4]_i_1_n_0 ),
        .D(\count[3]_i_1__0_n_0 ),
        .Q(output_used[3]),
        .R(\command_word[30] ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(clk),
        .CE(\count[4]_i_1_n_0 ),
        .D(\count[4]_i_2__0_n_0 ),
        .Q(used),
        .R(\command_word[30] ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \input_peak[0]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(\input_peak_reg[4] [0]),
        .O(\count_reg[4]_2 [0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \input_peak[1]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(\input_peak_reg[4] [1]),
        .O(\count_reg[4]_2 [1]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \input_peak[2]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(\input_peak_reg[4] [2]),
        .O(\count_reg[4]_2 [2]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \input_peak[3]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(\input_peak_reg[4] [3]),
        .O(\count_reg[4]_2 [3]));
  LUT3 #(
    .INIT(8'hF8)) 
    \input_peak[4]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(input_peak),
        .O(\command_word[30]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \input_peak[4]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(\input_peak_reg[4] [4]),
        .O(\count_reg[4]_2 [4]));
  LUT4 #(
    .INIT(16'hEFFF)) 
    \input_peak[4]_i_4 
       (.I0(command_word[6]),
        .I1(command_word[7]),
        .I2(command_word[5]),
        .I3(command_error114_out),
        .O(\input_peak[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h888F8880)) 
    \last_flags[0]_i_1 
       (.I0(command_word[6]),
        .I1(oldest_result[32]),
        .I2(\last_flags[1]_i_2_n_0 ),
        .I3(\last_flags[1]_i_3_n_0 ),
        .I4(status_word[0]),
        .O(\command_word[29] ));
  LUT5 #(
    .INIT(32'h888F8880)) 
    \last_flags[1]_i_1 
       (.I0(command_word[6]),
        .I1(oldest_result[33]),
        .I2(\last_flags[1]_i_2_n_0 ),
        .I3(\last_flags[1]_i_3_n_0 ),
        .I4(status_word[1]),
        .O(\command_word[29]_0 ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \last_flags[1]_i_2 
       (.I0(\count_reg[3]_0 ),
        .I1(\rejected_count_reg[0]_0 ),
        .I2(command_word[7]),
        .I3(command_word[5]),
        .I4(command_word[6]),
        .I5(pending),
        .O(\last_flags[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h40404000)) 
    \last_flags[1]_i_3 
       (.I0(command_word[6]),
        .I1(command_word[5]),
        .I2(pending),
        .I3(command_error114_out),
        .I4(command_word[7]),
        .O(\last_flags[1]_i_3_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M memory_reg_0_15_0_5
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[1:0]),
        .DIB(result_word[3:2]),
        .DIC(result_word[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[1:0]),
        .DOB(oldest_result[3:2]),
        .DOC(oldest_result[5:4]),
        .DOD(NLW_memory_reg_0_15_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT4 #(
    .INIT(16'h0008)) 
    memory_reg_0_15_0_5_i_1__0
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(stage2_valid),
        .I2(used),
        .I3(\command_word[30] ),
        .O(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[1]),
        .O(result_word[1]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_3
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[0]),
        .O(result_word[0]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_4
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[3]),
        .O(result_word[3]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_5
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[2]),
        .O(result_word[2]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_6
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[5]),
        .O(result_word[5]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_0_5_i_7
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[4]),
        .O(result_word[4]));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M memory_reg_0_15_12_17
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[13:12]),
        .DIB(result_word[15:14]),
        .DIC(result_word[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[13:12]),
        .DOB(oldest_result[15:14]),
        .DOC(oldest_result[17:16]),
        .DOD(NLW_memory_reg_0_15_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_1
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[13]),
        .O(result_word[13]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[12]),
        .O(result_word[12]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_3
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[15]),
        .O(result_word[15]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_4
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[14]),
        .O(result_word[14]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_5
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[1]),
        .O(result_word[17]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_12_17_i_6
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[0]),
        .O(result_word[16]));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M memory_reg_0_15_18_23
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[19:18]),
        .DIB(result_word[21:20]),
        .DIC(result_word[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[19:18]),
        .DOB(oldest_result[21:20]),
        .DOC(oldest_result[23:22]),
        .DOD(NLW_memory_reg_0_15_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_1
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[3]),
        .O(result_word[19]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[2]),
        .O(result_word[18]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_3
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[5]),
        .O(result_word[21]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_4
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[4]),
        .O(result_word[20]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_5
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[7]),
        .O(result_word[23]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_18_23_i_6
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[6]),
        .O(result_word[22]));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_24_29" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M memory_reg_0_15_24_29
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[25:24]),
        .DIB(result_word[27:26]),
        .DIC(result_word[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[25:24]),
        .DOB(oldest_result[27:26]),
        .DOC(oldest_result[29:28]),
        .DOD(NLW_memory_reg_0_15_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_1
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[9]),
        .O(result_word[25]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[8]),
        .O(result_word[24]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_3
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[11]),
        .O(result_word[27]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_4
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[10]),
        .O(result_word[26]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_5
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[13]),
        .O(result_word[29]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_24_29_i_6
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[12]),
        .O(result_word[28]));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_30_33" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "33" *) 
  RAM32M memory_reg_0_15_30_33
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[31:30]),
        .DIB({result_word[33],packed120_out}),
        .DIC({1'b0,1'b0}),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[31:30]),
        .DOB(oldest_result[33:32]),
        .DOC(NLW_memory_reg_0_15_30_33_DOC_UNCONNECTED[1:0]),
        .DOD(NLW_memory_reg_0_15_30_33_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_30_33_i_1
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[15]),
        .O(result_word[31]));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_10
       (.I0(memory_reg_0_15_30_33_i_5_0[8]),
        .I1(\min_distance_reg[3][15] [8]),
        .I2(\min_distance_reg[3][15] [9]),
        .I3(memory_reg_0_15_30_33_i_5_0[9]),
        .O(memory_reg_0_15_30_33_i_10_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_11
       (.I0(\min_distance_reg[3][15] [15]),
        .I1(memory_reg_0_15_30_33_i_5_0[15]),
        .I2(memory_reg_0_15_30_33_i_5_0[14]),
        .I3(\min_distance_reg[3][15] [14]),
        .O(memory_reg_0_15_30_33_i_11_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_12
       (.I0(\min_distance_reg[3][15] [13]),
        .I1(memory_reg_0_15_30_33_i_5_0[13]),
        .I2(memory_reg_0_15_30_33_i_5_0[12]),
        .I3(\min_distance_reg[3][15] [12]),
        .O(memory_reg_0_15_30_33_i_12_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_13
       (.I0(\min_distance_reg[3][15] [11]),
        .I1(memory_reg_0_15_30_33_i_5_0[11]),
        .I2(memory_reg_0_15_30_33_i_5_0[10]),
        .I3(\min_distance_reg[3][15] [10]),
        .O(memory_reg_0_15_30_33_i_13_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_14
       (.I0(\min_distance_reg[3][15] [9]),
        .I1(memory_reg_0_15_30_33_i_5_0[9]),
        .I2(memory_reg_0_15_30_33_i_5_0[8]),
        .I3(\min_distance_reg[3][15] [8]),
        .O(memory_reg_0_15_30_33_i_14_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_15
       (.I0(memory_reg_0_15_30_33_i_5_0[6]),
        .I1(\min_distance_reg[3][15] [6]),
        .I2(\min_distance_reg[3][15] [7]),
        .I3(memory_reg_0_15_30_33_i_5_0[7]),
        .O(memory_reg_0_15_30_33_i_15_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_16
       (.I0(memory_reg_0_15_30_33_i_5_0[4]),
        .I1(\min_distance_reg[3][15] [4]),
        .I2(\min_distance_reg[3][15] [5]),
        .I3(memory_reg_0_15_30_33_i_5_0[5]),
        .O(memory_reg_0_15_30_33_i_16_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_17
       (.I0(memory_reg_0_15_30_33_i_5_0[2]),
        .I1(\min_distance_reg[3][15] [2]),
        .I2(\min_distance_reg[3][15] [3]),
        .I3(memory_reg_0_15_30_33_i_5_0[3]),
        .O(memory_reg_0_15_30_33_i_17_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_18
       (.I0(memory_reg_0_15_30_33_i_5_0[0]),
        .I1(\min_distance_reg[3][15] [0]),
        .I2(\min_distance_reg[3][15] [1]),
        .I3(memory_reg_0_15_30_33_i_5_0[1]),
        .O(memory_reg_0_15_30_33_i_18_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_19
       (.I0(\min_distance_reg[3][15] [7]),
        .I1(memory_reg_0_15_30_33_i_5_0[7]),
        .I2(memory_reg_0_15_30_33_i_5_0[6]),
        .I3(\min_distance_reg[3][15] [6]),
        .O(memory_reg_0_15_30_33_i_19_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_30_33_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(P[14]),
        .O(result_word[30]));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_20
       (.I0(\min_distance_reg[3][15] [5]),
        .I1(memory_reg_0_15_30_33_i_5_0[5]),
        .I2(memory_reg_0_15_30_33_i_5_0[4]),
        .I3(\min_distance_reg[3][15] [4]),
        .O(memory_reg_0_15_30_33_i_20_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_21
       (.I0(\min_distance_reg[3][15] [3]),
        .I1(memory_reg_0_15_30_33_i_5_0[3]),
        .I2(memory_reg_0_15_30_33_i_5_0[2]),
        .I3(\min_distance_reg[3][15] [2]),
        .O(memory_reg_0_15_30_33_i_21_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    memory_reg_0_15_30_33_i_22
       (.I0(\min_distance_reg[3][15] [1]),
        .I1(memory_reg_0_15_30_33_i_5_0[1]),
        .I2(memory_reg_0_15_30_33_i_5_0[0]),
        .I3(\min_distance_reg[3][15] [0]),
        .O(memory_reg_0_15_30_33_i_22_n_0));
  LUT5 #(
    .INIT(32'h00000080)) 
    memory_reg_0_15_30_33_i_3
       (.I0(packed1),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(stage2_valid),
        .I3(\min_distance_reg[1][0] [1]),
        .I4(\min_distance_reg[1][0] [0]),
        .O(result_word[33]));
  LUT2 #(
    .INIT(4'h8)) 
    memory_reg_0_15_30_33_i_4
       (.I0(\meta2_reg[in_range]__0 ),
        .I1(stage2_valid),
        .O(packed120_out));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 memory_reg_0_15_30_33_i_5
       (.CI(memory_reg_0_15_30_33_i_6_n_0),
        .CO({packed1,memory_reg_0_15_30_33_i_5_n_1,memory_reg_0_15_30_33_i_5_n_2,memory_reg_0_15_30_33_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({memory_reg_0_15_30_33_i_7_n_0,memory_reg_0_15_30_33_i_8_n_0,memory_reg_0_15_30_33_i_9_n_0,memory_reg_0_15_30_33_i_10_n_0}),
        .O(NLW_memory_reg_0_15_30_33_i_5_O_UNCONNECTED[3:0]),
        .S({memory_reg_0_15_30_33_i_11_n_0,memory_reg_0_15_30_33_i_12_n_0,memory_reg_0_15_30_33_i_13_n_0,memory_reg_0_15_30_33_i_14_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 memory_reg_0_15_30_33_i_6
       (.CI(1'b0),
        .CO({memory_reg_0_15_30_33_i_6_n_0,memory_reg_0_15_30_33_i_6_n_1,memory_reg_0_15_30_33_i_6_n_2,memory_reg_0_15_30_33_i_6_n_3}),
        .CYINIT(1'b1),
        .DI({memory_reg_0_15_30_33_i_15_n_0,memory_reg_0_15_30_33_i_16_n_0,memory_reg_0_15_30_33_i_17_n_0,memory_reg_0_15_30_33_i_18_n_0}),
        .O(NLW_memory_reg_0_15_30_33_i_6_O_UNCONNECTED[3:0]),
        .S({memory_reg_0_15_30_33_i_19_n_0,memory_reg_0_15_30_33_i_20_n_0,memory_reg_0_15_30_33_i_21_n_0,memory_reg_0_15_30_33_i_22_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_7
       (.I0(memory_reg_0_15_30_33_i_5_0[14]),
        .I1(\min_distance_reg[3][15] [14]),
        .I2(\min_distance_reg[3][15] [15]),
        .I3(memory_reg_0_15_30_33_i_5_0[15]),
        .O(memory_reg_0_15_30_33_i_7_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_8
       (.I0(memory_reg_0_15_30_33_i_5_0[12]),
        .I1(\min_distance_reg[3][15] [12]),
        .I2(\min_distance_reg[3][15] [13]),
        .I3(memory_reg_0_15_30_33_i_5_0[13]),
        .O(memory_reg_0_15_30_33_i_8_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    memory_reg_0_15_30_33_i_9
       (.I0(memory_reg_0_15_30_33_i_5_0[10]),
        .I1(\min_distance_reg[3][15] [10]),
        .I2(\min_distance_reg[3][15] [11]),
        .I3(memory_reg_0_15_30_33_i_5_0[11]),
        .O(memory_reg_0_15_30_33_i_9_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "544" *) 
  (* RTL_RAM_NAME = "memory_reg_0_15_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M memory_reg_0_15_6_11
       (.ADDRA({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRB({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRC({1'b0,\rd_pointer_reg_n_0_[3] ,\rd_pointer_reg_n_0_[2] ,\rd_pointer_reg_n_0_[1] ,\rd_pointer_reg_n_0_[0] }),
        .ADDRD({1'b0,pointer}),
        .DIA(result_word[7:6]),
        .DIB(result_word[9:8]),
        .DIC(result_word[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(oldest_result[7:6]),
        .DOB(oldest_result[9:8]),
        .DOC(oldest_result[11:10]),
        .DOD(NLW_memory_reg_0_15_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(memory_reg_0_15_0_5_i_1__0_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_1
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[7]),
        .O(result_word[7]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_2
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[6]),
        .O(result_word[6]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_3
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[9]),
        .O(result_word[9]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_4
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[8]),
        .O(result_word[8]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_5
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[11]),
        .O(result_word[11]));
  LUT3 #(
    .INIT(8'h80)) 
    memory_reg_0_15_6_11_i_6
       (.I0(stage2_valid),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(memory_reg_0_15_12_17_0[10]),
        .O(result_word[10]));
  LUT5 #(
    .INIT(32'h15000000)) 
    \meta0[distance_mm][15]_i_1 
       (.I0(\command_word[30] ),
        .I1(stage2_valid),
        .I2(used),
        .I3(\rejected_count_reg[0]_0 ),
        .I4(in_available),
        .O(angle0));
  LUT5 #(
    .INIT(32'h15000000)) 
    \meta1[sector][1]_i_1 
       (.I0(\command_word[30] ),
        .I1(stage2_valid),
        .I2(used),
        .I3(\rejected_count_reg[0]_0 ),
        .I4(stage0_valid),
        .O(coeff1));
  LUT5 #(
    .INIT(32'h15000000)) 
    \meta2[sector][1]_i_1 
       (.I0(\command_word[30] ),
        .I1(stage2_valid),
        .I2(used),
        .I3(\rejected_count_reg[0]_0 ),
        .I4(stage1_valid),
        .O(\meta2[in_range] ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h888888F8)) 
    \min_distance[0][15]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance[2][15]_i_4_n_0 ),
        .I3(\min_distance_reg[1][0] [1]),
        .I4(\min_distance_reg[1][0] [0]),
        .O(\meta2_reg[sector][1]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h8F888888)) 
    \min_distance[1][15]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[1][0] [1]),
        .I3(\min_distance_reg[1][0] [0]),
        .I4(\min_distance[2][15]_i_4_n_0 ),
        .O(\meta2_reg[sector][1] ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][0]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [0]),
        .O(\meta2_reg[distance_mm][15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][10]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [10]),
        .O(\meta2_reg[distance_mm][15] [10]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][11]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [11]),
        .O(\meta2_reg[distance_mm][15] [11]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][12]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [12]),
        .O(\meta2_reg[distance_mm][15] [12]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][13]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [13]),
        .O(\meta2_reg[distance_mm][15] [13]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][14]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [14]),
        .O(\meta2_reg[distance_mm][15] [14]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h8F888888)) 
    \min_distance[2][15]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[1][0] [0]),
        .I3(\min_distance_reg[1][0] [1]),
        .I4(\min_distance[2][15]_i_4_n_0 ),
        .O(\meta2_reg[sector][0] ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][15]_i_2 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [15]),
        .O(\meta2_reg[distance_mm][15] [15]));
  LUT4 #(
    .INIT(16'h1000)) 
    \min_distance[2][15]_i_3 
       (.I0(command_word[7]),
        .I1(command_word[6]),
        .I2(command_word[5]),
        .I3(command_error114_out),
        .O(\min_distance[2][15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h20000000)) 
    \min_distance[2][15]_i_4 
       (.I0(stage2_valid),
        .I1(used),
        .I2(\meta2_reg[in_range]__0 ),
        .I3(\rejected_count_reg[0]_0 ),
        .I4(CO),
        .O(\min_distance[2][15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][1]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [1]),
        .O(\meta2_reg[distance_mm][15] [1]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][2]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [2]),
        .O(\meta2_reg[distance_mm][15] [2]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][3]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [3]),
        .O(\meta2_reg[distance_mm][15] [3]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][4]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [4]),
        .O(\meta2_reg[distance_mm][15] [4]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][5]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [5]),
        .O(\meta2_reg[distance_mm][15] [5]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][6]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [6]),
        .O(\meta2_reg[distance_mm][15] [6]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][7]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [7]),
        .O(\meta2_reg[distance_mm][15] [7]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][8]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [8]),
        .O(\meta2_reg[distance_mm][15] [8]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \min_distance[2][9]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance_reg[3][15] [9]),
        .O(\meta2_reg[distance_mm][15] [9]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'hF8888888)) 
    \min_distance[3][15]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(\min_distance[2][15]_i_4_n_0 ),
        .I3(\min_distance_reg[1][0] [1]),
        .I4(\min_distance_reg[1][0] [0]),
        .O(\meta2_reg[sector][1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \output_peak[0]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(output_used[0]),
        .O(\count_reg[4]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \output_peak[1]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(output_used[1]),
        .O(\count_reg[4]_1 [1]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \output_peak[2]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(output_used[2]),
        .O(\count_reg[4]_1 [2]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \output_peak[3]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(output_used[3]),
        .O(\count_reg[4]_1 [3]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \output_peak[4]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(output_peak),
        .O(\command_word[30]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \output_peak[4]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(used),
        .O(\count_reg[4]_1 [4]));
  LUT6 #(
    .INIT(64'h80A80000AAAA80A8)) 
    \output_peak[4]_i_3 
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(\output_peak[4]_i_4_n_0 ),
        .I2(output_used[3]),
        .I3(\output_peak_reg[0] [3]),
        .I4(used),
        .I5(\output_peak_reg[0] [4]),
        .O(output_peak));
  LUT6 #(
    .INIT(64'h44D444D4D4DD44D4)) 
    \output_peak[4]_i_4 
       (.I0(\output_peak_reg[0] [2]),
        .I1(output_used[2]),
        .I2(output_used[1]),
        .I3(\output_peak_reg[0] [1]),
        .I4(output_used[0]),
        .I5(\output_peak_reg[0] [0]),
        .O(\output_peak[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF0080)) 
    \rd_pointer[0]_i_1__0 
       (.I0(\count_reg[3]_0 ),
        .I1(out_read),
        .I2(\rd_pointer_reg_n_0_[3] ),
        .I3(\rd_pointer[0]_i_5__0_n_0 ),
        .I4(\command_word[30] ),
        .O(\rd_pointer[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    \rd_pointer[0]_i_2__0 
       (.I0(used),
        .I1(output_used[0]),
        .I2(output_used[1]),
        .I3(output_used[2]),
        .I4(output_used[3]),
        .I5(out_read),
        .O(do_read));
  LUT1 #(
    .INIT(2'h1)) 
    \rd_pointer[0]_i_3__0 
       (.I0(\rd_pointer_reg_n_0_[0] ),
        .O(\rd_pointer[0]_i_3__0_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \rd_pointer[0]_i_4 
       (.I0(command_word[6]),
        .I1(command_word[5]),
        .I2(command_word[7]),
        .I3(pending),
        .I4(\rejected_count_reg[0]_0 ),
        .O(out_read));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h70)) 
    \rd_pointer[0]_i_4__0 
       (.I0(stage2_valid),
        .I1(used),
        .I2(\rejected_count_reg[0]_0 ),
        .O(in_read));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \rd_pointer[0]_i_5__0 
       (.I0(\rd_pointer_reg_n_0_[1] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[2] ),
        .O(\rd_pointer[0]_i_5__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_pointer[1]_i_1__0 
       (.I0(\rd_pointer_reg_n_0_[0] ),
        .I1(\rd_pointer_reg_n_0_[1] ),
        .O(\rd_pointer[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rd_pointer[2]_i_1__0 
       (.I0(\rd_pointer_reg_n_0_[1] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[2] ),
        .O(\rd_pointer[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rd_pointer[3]_i_1__0 
       (.I0(\rd_pointer_reg_n_0_[2] ),
        .I1(\rd_pointer_reg_n_0_[0] ),
        .I2(\rd_pointer_reg_n_0_[1] ),
        .I3(\rd_pointer_reg_n_0_[3] ),
        .O(\rd_pointer[3]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[0] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[0]_i_3__0_n_0 ),
        .Q(\rd_pointer_reg_n_0_[0] ),
        .R(\rd_pointer[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[1] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[1]_i_1__0_n_0 ),
        .Q(\rd_pointer_reg_n_0_[1] ),
        .R(\rd_pointer[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[2] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[2]_i_1__0_n_0 ),
        .Q(\rd_pointer_reg_n_0_[2] ),
        .R(\rd_pointer[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_pointer_reg[3] 
       (.C(clk),
        .CE(do_read),
        .D(\rd_pointer[3]_i_1__0_n_0 ),
        .Q(\rd_pointer_reg_n_0_[3] ),
        .R(\rd_pointer[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF100010001000)) 
    \rejected_count[0]_i_1 
       (.I0(used),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(\rejected_count_reg[0]_0 ),
        .I3(stage2_valid),
        .I4(\min_distance[2][15]_i_3_n_0 ),
        .I5(pending),
        .O(\count_reg[4]_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \rejected_count[0]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(rejected_count_reg[0]),
        .O(\rejected_count[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[0]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[7]_0 [2]),
        .I2(pending),
        .I3(rejected_count_reg[3]),
        .O(\rejected_count[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[0]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[7]_0 [1]),
        .I2(pending),
        .I3(rejected_count_reg[2]),
        .O(\rejected_count[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[0]_i_6 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[7]_0 [0]),
        .I2(pending),
        .I3(rejected_count_reg[1]),
        .O(\rejected_count[0]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h45)) 
    \rejected_count[0]_i_7 
       (.I0(rejected_count_reg[0]),
        .I1(\input_peak[4]_i_4_n_0 ),
        .I2(pending),
        .O(\rejected_count[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[12]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_0 [2]),
        .I2(pending),
        .I3(rejected_count_reg[15]),
        .O(\rejected_count[12]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[12]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_0 [1]),
        .I2(pending),
        .I3(rejected_count_reg[14]),
        .O(\rejected_count[12]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[12]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_0 [0]),
        .I2(pending),
        .I3(rejected_count_reg[13]),
        .O(\rejected_count[12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[12]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_1 [3]),
        .I2(pending),
        .I3(rejected_count_reg[12]),
        .O(\rejected_count[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[4]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[11]_0 [2]),
        .I2(pending),
        .I3(rejected_count_reg[7]),
        .O(\rejected_count[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[4]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[11]_0 [1]),
        .I2(pending),
        .I3(rejected_count_reg[6]),
        .O(\rejected_count[4]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[4]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[11]_0 [0]),
        .I2(pending),
        .I3(rejected_count_reg[5]),
        .O(\rejected_count[4]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[4]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[7]_0 [3]),
        .I2(pending),
        .I3(rejected_count_reg[4]),
        .O(\rejected_count[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[8]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_1 [2]),
        .I2(pending),
        .I3(rejected_count_reg[11]),
        .O(\rejected_count[8]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[8]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_1 [1]),
        .I2(pending),
        .I3(rejected_count_reg[10]),
        .O(\rejected_count[8]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[8]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[15]_1 [0]),
        .I2(pending),
        .I3(rejected_count_reg[9]),
        .O(\rejected_count[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \rejected_count[8]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\rejected_count_reg[11]_0 [3]),
        .I2(pending),
        .I3(rejected_count_reg[8]),
        .O(\rejected_count[8]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rejected_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\rejected_count_reg[0]_i_2_n_0 ,\rejected_count_reg[0]_i_2_n_1 ,\rejected_count_reg[0]_i_2_n_2 ,\rejected_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\rejected_count[0]_i_3_n_0 }),
        .O(\rejected_count_reg[0] ),
        .S({\rejected_count[0]_i_4_n_0 ,\rejected_count[0]_i_5_n_0 ,\rejected_count[0]_i_6_n_0 ,\rejected_count[0]_i_7_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rejected_count_reg[12]_i_1 
       (.CI(\rejected_count_reg[8]_i_1_n_0 ),
        .CO({\NLW_rejected_count_reg[12]_i_1_CO_UNCONNECTED [3],\rejected_count_reg[12]_i_1_n_1 ,\rejected_count_reg[12]_i_1_n_2 ,\rejected_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\rejected_count_reg[15] ),
        .S({\rejected_count[12]_i_2_n_0 ,\rejected_count[12]_i_3_n_0 ,\rejected_count[12]_i_4_n_0 ,\rejected_count[12]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rejected_count_reg[4]_i_1 
       (.CI(\rejected_count_reg[0]_i_2_n_0 ),
        .CO({\rejected_count_reg[4]_i_1_n_0 ,\rejected_count_reg[4]_i_1_n_1 ,\rejected_count_reg[4]_i_1_n_2 ,\rejected_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\rejected_count_reg[7] ),
        .S({\rejected_count[4]_i_2_n_0 ,\rejected_count[4]_i_3_n_0 ,\rejected_count[4]_i_4_n_0 ,\rejected_count[4]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rejected_count_reg[8]_i_1 
       (.CI(\rejected_count_reg[4]_i_1_n_0 ),
        .CO({\rejected_count_reg[8]_i_1_n_0 ,\rejected_count_reg[8]_i_1_n_1 ,\rejected_count_reg[8]_i_1_n_2 ,\rejected_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\rejected_count_reg[11] ),
        .S({\rejected_count[8]_i_2_n_0 ,\rejected_count[8]_i_3_n_0 ,\rejected_count[8]_i_4_n_0 ,\rejected_count[8]_i_5_n_0 }));
  LUT6 #(
    .INIT(64'h00000000AEEEA222)) 
    stage0_valid_i_1
       (.I0(stage0_valid),
        .I1(\rejected_count_reg[0]_0 ),
        .I2(used),
        .I3(stage2_valid),
        .I4(in_available),
        .I5(\command_word[30] ),
        .O(stage0_valid_reg));
  LUT6 #(
    .INIT(64'h00000000AEEEA222)) 
    stage1_valid_i_1
       (.I0(stage1_valid),
        .I1(\rejected_count_reg[0]_0 ),
        .I2(used),
        .I3(stage2_valid),
        .I4(stage0_valid),
        .I5(\command_word[30] ),
        .O(stage1_valid_reg));
  LUT5 #(
    .INIT(32'h0000FAD0)) 
    stage2_valid_i_1
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(used),
        .I2(stage2_valid),
        .I3(stage1_valid),
        .I4(\command_word[30] ),
        .O(scan_active_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \status_word[29]_INST_0 
       (.I0(output_used[3]),
        .I1(output_used[2]),
        .I2(output_used[1]),
        .I3(output_used[0]),
        .I4(used),
        .O(\count_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h00400000)) 
    \threshold_mm[15]_i_1 
       (.I0(command_word[7]),
        .I1(pending),
        .I2(command_word[5]),
        .I3(command_word[6]),
        .I4(command_error114_out),
        .O(\command_word[30]_0 ));
  LUT6 #(
    .INIT(64'h0002000000020002)) 
    \threshold_mm[15]_i_2 
       (.I0(\threshold_mm[15]_i_3_n_0 ),
        .I1(\threshold_mm_reg[0] ),
        .I2(command_word[4]),
        .I3(command_word[3]),
        .I4(\threshold_mm_reg[0]_0 ),
        .I5(command_word[2]),
        .O(command_error114_out));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \threshold_mm[15]_i_3 
       (.I0(\count_reg[3]_0 ),
        .I1(stage1_valid),
        .I2(stage0_valid),
        .I3(stage2_valid),
        .I4(in_available),
        .I5(\rejected_count_reg[0]_0 ),
        .O(\threshold_mm[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h0B)) 
    \valid_count[0]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(Q),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[10]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[9]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[11]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[10]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[12]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[11]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[13]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[12]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[14]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[13]),
        .O(D[14]));
  LUT6 #(
    .INIT(64'hFFFF080008000800)) 
    \valid_count[15]_i_1 
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(\meta2_reg[in_range]__0 ),
        .I2(used),
        .I3(stage2_valid),
        .I4(\min_distance[2][15]_i_3_n_0 ),
        .I5(pending),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[15]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[14]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[1]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[2]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[3]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[4]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[3]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[5]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[4]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[6]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[5]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[7]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[8]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[7]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \valid_count[9]_i_1 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(plusOp[8]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \work_cycles[0]_i_1 
       (.I0(\min_distance[2][15]_i_3_n_0 ),
        .I1(pending),
        .I2(work_cycles),
        .O(\command_word[30]_2 ));
  LUT6 #(
    .INIT(64'h22AA22AA22AA22A0)) 
    \work_cycles[0]_i_3 
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(used),
        .I2(in_available),
        .I3(stage2_valid),
        .I4(stage0_valid),
        .I5(stage1_valid),
        .O(work_cycles));
  LUT3 #(
    .INIT(8'h38)) 
    \work_cycles[0]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(pending),
        .I2(work_cycles_reg[0]),
        .O(\work_cycles[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[0]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[7]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[3]),
        .O(\work_cycles[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[0]_i_6 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[7]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[2]),
        .O(\work_cycles[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[0]_i_7 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[7]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[1]),
        .O(\work_cycles[0]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h45)) 
    \work_cycles[0]_i_8 
       (.I0(work_cycles_reg[0]),
        .I1(\input_peak[4]_i_4_n_0 ),
        .I2(pending),
        .O(\work_cycles[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[12]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[19]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[15]),
        .O(\work_cycles[12]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[12]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[19]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[14]),
        .O(\work_cycles[12]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[12]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[19]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[13]),
        .O(\work_cycles[12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[12]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[15]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[12]),
        .O(\work_cycles[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[16]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[23]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[19]),
        .O(\work_cycles[16]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[16]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[23]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[18]),
        .O(\work_cycles[16]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[16]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[23]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[17]),
        .O(\work_cycles[16]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[16]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[19]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[16]),
        .O(\work_cycles[16]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[20]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[27]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[23]),
        .O(\work_cycles[20]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[20]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[27]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[22]),
        .O(\work_cycles[20]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[20]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[27]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[21]),
        .O(\work_cycles[20]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[20]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[23]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[20]),
        .O(\work_cycles[20]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[24]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_1 [2]),
        .I2(pending),
        .I3(work_cycles_reg[27]),
        .O(\work_cycles[24]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[24]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_1 [1]),
        .I2(pending),
        .I3(work_cycles_reg[26]),
        .O(\work_cycles[24]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[24]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_1 [0]),
        .I2(pending),
        .I3(work_cycles_reg[25]),
        .O(\work_cycles[24]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[24]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[27]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[24]),
        .O(\work_cycles[24]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[28]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[31]),
        .O(\work_cycles[28]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[28]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[30]),
        .O(\work_cycles[28]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[28]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[29]),
        .O(\work_cycles[28]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[28]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[31]_1 [3]),
        .I2(pending),
        .I3(work_cycles_reg[28]),
        .O(\work_cycles[28]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[4]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[11]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[7]),
        .O(\work_cycles[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[4]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[11]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[6]),
        .O(\work_cycles[4]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[4]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[11]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[5]),
        .O(\work_cycles[4]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[4]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[7]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[4]),
        .O(\work_cycles[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[8]_i_2 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[15]_0 [2]),
        .I2(pending),
        .I3(work_cycles_reg[11]),
        .O(\work_cycles[8]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[8]_i_3 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[15]_0 [1]),
        .I2(pending),
        .I3(work_cycles_reg[10]),
        .O(\work_cycles[8]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[8]_i_4 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[15]_0 [0]),
        .I2(pending),
        .I3(work_cycles_reg[9]),
        .O(\work_cycles[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \work_cycles[8]_i_5 
       (.I0(\input_peak[4]_i_4_n_0 ),
        .I1(\work_cycles_reg[11]_0 [3]),
        .I2(pending),
        .I3(work_cycles_reg[8]),
        .O(\work_cycles[8]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\work_cycles_reg[0]_i_2_n_0 ,\work_cycles_reg[0]_i_2_n_1 ,\work_cycles_reg[0]_i_2_n_2 ,\work_cycles_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\work_cycles[0]_i_4_n_0 }),
        .O(\work_cycles_reg[0] ),
        .S({\work_cycles[0]_i_5_n_0 ,\work_cycles[0]_i_6_n_0 ,\work_cycles[0]_i_7_n_0 ,\work_cycles[0]_i_8_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[12]_i_1 
       (.CI(\work_cycles_reg[8]_i_1_n_0 ),
        .CO({\work_cycles_reg[12]_i_1_n_0 ,\work_cycles_reg[12]_i_1_n_1 ,\work_cycles_reg[12]_i_1_n_2 ,\work_cycles_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[15] ),
        .S({\work_cycles[12]_i_2_n_0 ,\work_cycles[12]_i_3_n_0 ,\work_cycles[12]_i_4_n_0 ,\work_cycles[12]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[16]_i_1 
       (.CI(\work_cycles_reg[12]_i_1_n_0 ),
        .CO({\work_cycles_reg[16]_i_1_n_0 ,\work_cycles_reg[16]_i_1_n_1 ,\work_cycles_reg[16]_i_1_n_2 ,\work_cycles_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[19] ),
        .S({\work_cycles[16]_i_2_n_0 ,\work_cycles[16]_i_3_n_0 ,\work_cycles[16]_i_4_n_0 ,\work_cycles[16]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[20]_i_1 
       (.CI(\work_cycles_reg[16]_i_1_n_0 ),
        .CO({\work_cycles_reg[20]_i_1_n_0 ,\work_cycles_reg[20]_i_1_n_1 ,\work_cycles_reg[20]_i_1_n_2 ,\work_cycles_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[23] ),
        .S({\work_cycles[20]_i_2_n_0 ,\work_cycles[20]_i_3_n_0 ,\work_cycles[20]_i_4_n_0 ,\work_cycles[20]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[24]_i_1 
       (.CI(\work_cycles_reg[20]_i_1_n_0 ),
        .CO({\work_cycles_reg[24]_i_1_n_0 ,\work_cycles_reg[24]_i_1_n_1 ,\work_cycles_reg[24]_i_1_n_2 ,\work_cycles_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[27] ),
        .S({\work_cycles[24]_i_2_n_0 ,\work_cycles[24]_i_3_n_0 ,\work_cycles[24]_i_4_n_0 ,\work_cycles[24]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[28]_i_1 
       (.CI(\work_cycles_reg[24]_i_1_n_0 ),
        .CO({\NLW_work_cycles_reg[28]_i_1_CO_UNCONNECTED [3],\work_cycles_reg[28]_i_1_n_1 ,\work_cycles_reg[28]_i_1_n_2 ,\work_cycles_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[31] ),
        .S({\work_cycles[28]_i_2_n_0 ,\work_cycles[28]_i_3_n_0 ,\work_cycles[28]_i_4_n_0 ,\work_cycles[28]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[4]_i_1 
       (.CI(\work_cycles_reg[0]_i_2_n_0 ),
        .CO({\work_cycles_reg[4]_i_1_n_0 ,\work_cycles_reg[4]_i_1_n_1 ,\work_cycles_reg[4]_i_1_n_2 ,\work_cycles_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[7] ),
        .S({\work_cycles[4]_i_2_n_0 ,\work_cycles[4]_i_3_n_0 ,\work_cycles[4]_i_4_n_0 ,\work_cycles[4]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \work_cycles_reg[8]_i_1 
       (.CI(\work_cycles_reg[4]_i_1_n_0 ),
        .CO({\work_cycles_reg[8]_i_1_n_0 ,\work_cycles_reg[8]_i_1_n_1 ,\work_cycles_reg[8]_i_1_n_2 ,\work_cycles_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\work_cycles_reg[11] ),
        .S({\work_cycles[8]_i_2_n_0 ,\work_cycles[8]_i_3_n_0 ,\work_cycles[8]_i_4_n_0 ,\work_cycles[8]_i_5_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_pointer[0]_i_1__0 
       (.I0(pointer[0]),
        .O(\wr_pointer[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_pointer[1]_i_1__0 
       (.I0(pointer[0]),
        .I1(pointer[1]),
        .O(\wr_pointer[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_pointer[2]_i_1__0 
       (.I0(pointer[1]),
        .I1(pointer[0]),
        .I2(pointer[2]),
        .O(\wr_pointer[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00008000)) 
    \wr_pointer[3]_i_1__0 
       (.I0(pointer[1]),
        .I1(pointer[0]),
        .I2(pointer[2]),
        .I3(pointer[3]),
        .I4(\wr_pointer[3]_i_4__0_n_0 ),
        .I5(\command_word[30] ),
        .O(\wr_pointer[3]_i_1__0_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \wr_pointer[3]_i_2__0 
       (.I0(\rejected_count_reg[0]_0 ),
        .I1(stage2_valid),
        .I2(used),
        .O(do_write));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \wr_pointer[3]_i_3__0 
       (.I0(pointer[2]),
        .I1(pointer[0]),
        .I2(pointer[1]),
        .I3(pointer[3]),
        .O(\wr_pointer[3]_i_3__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hBF)) 
    \wr_pointer[3]_i_4__0 
       (.I0(used),
        .I1(stage2_valid),
        .I2(\rejected_count_reg[0]_0 ),
        .O(\wr_pointer[3]_i_4__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[0] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[0]_i_1__0_n_0 ),
        .Q(pointer[0]),
        .R(\wr_pointer[3]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[1] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[1]_i_1__0_n_0 ),
        .Q(pointer[1]),
        .R(\wr_pointer[3]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[2] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[2]_i_1__0_n_0 ),
        .Q(pointer[2]),
        .R(\wr_pointer[3]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_pointer_reg[3] 
       (.C(clk),
        .CE(do_write),
        .D(\wr_pointer[3]_i_3__0_n_0 ),
        .Q(pointer[3]),
        .R(\wr_pointer[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[0]_i_1 
       (.I0(\xy_word_reg[0]_0 ),
        .I1(command_word[7]),
        .I2(oldest_result[0]),
        .O(\command_word[0] [0]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[10]_i_1 
       (.I0(oldest_result[10]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[10]),
        .I3(\xy_word_reg[10] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [10]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[11]_i_1 
       (.I0(oldest_result[11]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[11]),
        .I3(\xy_word_reg[11] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [11]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[12]_i_1 
       (.I0(oldest_result[12]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[12]),
        .I3(\xy_word_reg[12] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [12]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[13]_i_1 
       (.I0(oldest_result[13]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[13]),
        .I3(\xy_word_reg[13] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [13]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[14]_i_1 
       (.I0(oldest_result[14]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[14]),
        .I3(\xy_word_reg[14] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [14]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[15]_i_1 
       (.I0(oldest_result[15]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[15]),
        .I3(\xy_word_reg[15] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [15]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[16]_i_1 
       (.I0(\xy_word_reg[16] ),
        .I1(command_word[7]),
        .I2(oldest_result[16]),
        .O(\command_word[0] [16]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[17]_i_1 
       (.I0(\xy_word_reg[17] ),
        .I1(command_word[7]),
        .I2(oldest_result[17]),
        .O(\command_word[0] [17]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[18]_i_1 
       (.I0(\xy_word_reg[18] ),
        .I1(command_word[7]),
        .I2(oldest_result[18]),
        .O(\command_word[0] [18]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[19]_i_1 
       (.I0(\xy_word_reg[19] ),
        .I1(command_word[7]),
        .I2(oldest_result[19]),
        .O(\command_word[0] [19]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[1]_i_1 
       (.I0(\xy_word_reg[1] ),
        .I1(command_word[7]),
        .I2(oldest_result[1]),
        .O(\command_word[0] [1]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[20]_i_1 
       (.I0(\xy_word_reg[20] ),
        .I1(command_word[7]),
        .I2(oldest_result[20]),
        .O(\command_word[0] [20]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[21]_i_1 
       (.I0(oldest_result[21]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[21]),
        .I3(\xy_word_reg[21] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [21]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[22]_i_1 
       (.I0(oldest_result[22]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[22]),
        .I3(\xy_word_reg[22] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [22]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[23]_i_1 
       (.I0(oldest_result[23]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[23]),
        .I3(\xy_word_reg[23] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [23]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[24]_i_1 
       (.I0(oldest_result[24]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[24]),
        .I3(\xy_word_reg[24] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [24]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[25]_i_1 
       (.I0(oldest_result[25]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[25]),
        .I3(\xy_word_reg[25] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [25]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[26]_i_1 
       (.I0(oldest_result[26]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[26]),
        .I3(\xy_word_reg[26] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [26]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[27]_i_1 
       (.I0(oldest_result[27]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[27]),
        .I3(\xy_word_reg[27] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [27]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[28]_i_1 
       (.I0(oldest_result[28]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[28]),
        .I3(\xy_word_reg[28] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [28]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[29]_i_1 
       (.I0(oldest_result[29]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[29]),
        .I3(\xy_word_reg[29] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [29]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[2]_i_1 
       (.I0(\xy_word_reg[2] ),
        .I1(command_word[7]),
        .I2(oldest_result[2]),
        .O(\command_word[0] [2]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[30]_i_1 
       (.I0(oldest_result[30]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[30]),
        .I3(\xy_word_reg[30] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [30]));
  LUT6 #(
    .INIT(64'h00004000000040F0)) 
    \xy_word[31]_i_2 
       (.I0(command_word[7]),
        .I1(command_error1),
        .I2(pending),
        .I3(command_word[6]),
        .I4(command_word[5]),
        .I5(\xy_word_reg[0] ),
        .O(\command_word[30]_1 ));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[31]_i_3 
       (.I0(oldest_result[31]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[31]),
        .I3(\xy_word_reg[31] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [31]));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    \xy_word[31]_i_4 
       (.I0(used),
        .I1(output_used[0]),
        .I2(output_used[1]),
        .I3(output_used[2]),
        .I4(output_used[3]),
        .I5(\rejected_count_reg[0]_0 ),
        .O(command_error1));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[3]_i_1 
       (.I0(\xy_word_reg[3] ),
        .I1(command_word[7]),
        .I2(oldest_result[3]),
        .O(\command_word[0] [3]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \xy_word[4]_i_1 
       (.I0(\xy_word_reg[4] ),
        .I1(command_word[7]),
        .I2(oldest_result[4]),
        .O(\command_word[0] [4]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[5]_i_1 
       (.I0(oldest_result[5]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[5]),
        .I3(\xy_word_reg[5] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [5]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[6]_i_1 
       (.I0(oldest_result[6]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[6]),
        .I3(\xy_word_reg[6] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [6]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[7]_i_1 
       (.I0(oldest_result[7]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[7]),
        .I3(\xy_word_reg[7] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [7]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[8]_i_1 
       (.I0(oldest_result[8]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[8]),
        .I3(\xy_word_reg[8] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [8]));
  LUT6 #(
    .INIT(64'h3030AAAAFF00AAAA)) 
    \xy_word[9]_i_1 
       (.I0(oldest_result[9]),
        .I1(command_word[0]),
        .I2(blocked_cycles_reg[9]),
        .I3(\xy_word_reg[9] ),
        .I4(command_word[7]),
        .I5(command_word[1]),
        .O(\command_word[0] [9]));
endmodule

(* ORIG_REF_NAME = "lidar_guidance" *) 
module lidar_system_lidar_accel_0_0_lidar_guidance
   (status_word,
    O38,
    \min_distance_reg[0][2] ,
    \reason[1]_i_18_0 ,
    \reason_reg[1]_0 ,
    clk,
    Q,
    p_3_in,
    scan_complete,
    \decision_reg[2]_0 ,
    \reason_reg[1]_i_3_0 );
  output [4:0]status_word;
  output [0:0]O38;
  output \min_distance_reg[0][2] ;
  output \reason[1]_i_18_0 ;
  input \reason_reg[1]_0 ;
  input clk;
  input [15:0]Q;
  input [31:0]p_3_in;
  input scan_complete;
  input \decision_reg[2]_0 ;
  input [15:0]\reason_reg[1]_i_3_0 ;

  wire [0:0]O38;
  wire [15:0]Q;
  wire clk;
  wire decision1__0;
  wire decision3;
  wire decision37_in;
  wire \decision[0]_i_1_n_0 ;
  wire \decision[1]_i_1_n_0 ;
  wire \decision[1]_i_2_n_0 ;
  wire \decision[2]_i_10_n_0 ;
  wire \decision[2]_i_11_n_0 ;
  wire \decision[2]_i_12_n_0 ;
  wire \decision[2]_i_13_n_0 ;
  wire \decision[2]_i_14_n_0 ;
  wire \decision[2]_i_15_n_0 ;
  wire \decision[2]_i_16_n_0 ;
  wire \decision[2]_i_17_n_0 ;
  wire \decision[2]_i_19_n_0 ;
  wire \decision[2]_i_1_n_0 ;
  wire \decision[2]_i_20_n_0 ;
  wire \decision[2]_i_21_n_0 ;
  wire \decision[2]_i_22_n_0 ;
  wire \decision[2]_i_23_n_0 ;
  wire \decision[2]_i_24_n_0 ;
  wire \decision[2]_i_25_n_0 ;
  wire \decision[2]_i_26_n_0 ;
  wire \decision[2]_i_27_n_0 ;
  wire \decision[2]_i_28_n_0 ;
  wire \decision[2]_i_29_n_0 ;
  wire \decision[2]_i_2_n_0 ;
  wire \decision[2]_i_30_n_0 ;
  wire \decision[2]_i_31_n_0 ;
  wire \decision[2]_i_32_n_0 ;
  wire \decision[2]_i_33_n_0 ;
  wire \decision[2]_i_34_n_0 ;
  wire \decision[2]_i_36_n_0 ;
  wire \decision[2]_i_37_n_0 ;
  wire \decision[2]_i_38_n_0 ;
  wire \decision[2]_i_39_n_0 ;
  wire \decision[2]_i_3_n_0 ;
  wire \decision[2]_i_40_n_0 ;
  wire \decision[2]_i_41_n_0 ;
  wire \decision[2]_i_42_n_0 ;
  wire \decision[2]_i_43_n_0 ;
  wire \decision[2]_i_45_n_0 ;
  wire \decision[2]_i_46_n_0 ;
  wire \decision[2]_i_47_n_0 ;
  wire \decision[2]_i_48_n_0 ;
  wire \decision[2]_i_49_n_0 ;
  wire \decision[2]_i_4_n_0 ;
  wire \decision[2]_i_50_n_0 ;
  wire \decision[2]_i_51_n_0 ;
  wire \decision[2]_i_52_n_0 ;
  wire \decision[2]_i_53_n_0 ;
  wire \decision[2]_i_54_n_0 ;
  wire \decision[2]_i_55_n_0 ;
  wire \decision[2]_i_56_n_0 ;
  wire \decision[2]_i_57_n_0 ;
  wire \decision[2]_i_58_n_0 ;
  wire \decision[2]_i_59_n_0 ;
  wire \decision[2]_i_60_n_0 ;
  wire \decision[2]_i_8_n_0 ;
  wire \decision_reg[2]_0 ;
  wire \decision_reg[2]_i_18_n_0 ;
  wire \decision_reg[2]_i_18_n_1 ;
  wire \decision_reg[2]_i_18_n_2 ;
  wire \decision_reg[2]_i_18_n_3 ;
  wire \decision_reg[2]_i_35_n_0 ;
  wire \decision_reg[2]_i_35_n_1 ;
  wire \decision_reg[2]_i_35_n_2 ;
  wire \decision_reg[2]_i_35_n_3 ;
  wire \decision_reg[2]_i_44_n_0 ;
  wire \decision_reg[2]_i_44_n_1 ;
  wire \decision_reg[2]_i_44_n_2 ;
  wire \decision_reg[2]_i_44_n_3 ;
  wire \decision_reg[2]_i_5_n_3 ;
  wire \decision_reg[2]_i_6_n_1 ;
  wire \decision_reg[2]_i_6_n_2 ;
  wire \decision_reg[2]_i_6_n_3 ;
  wire \decision_reg[2]_i_7_n_0 ;
  wire \decision_reg[2]_i_7_n_1 ;
  wire \decision_reg[2]_i_7_n_2 ;
  wire \decision_reg[2]_i_7_n_3 ;
  wire \decision_reg[2]_i_9_n_0 ;
  wire \decision_reg[2]_i_9_n_1 ;
  wire \decision_reg[2]_i_9_n_2 ;
  wire \decision_reg[2]_i_9_n_3 ;
  wire \min_distance_reg[0][2] ;
  wire [31:0]p_3_in;
  wire reason0;
  wire \reason[0]_i_10_n_0 ;
  wire \reason[0]_i_11_n_0 ;
  wire \reason[0]_i_12_n_0 ;
  wire \reason[0]_i_13_n_0 ;
  wire \reason[0]_i_14_n_0 ;
  wire \reason[0]_i_15_n_0 ;
  wire \reason[0]_i_16_n_0 ;
  wire \reason[0]_i_18_n_0 ;
  wire \reason[0]_i_19_n_0 ;
  wire \reason[0]_i_1_n_0 ;
  wire \reason[0]_i_20_n_0 ;
  wire \reason[0]_i_21_n_0 ;
  wire \reason[0]_i_22_n_0 ;
  wire \reason[0]_i_23_n_0 ;
  wire \reason[0]_i_24_n_0 ;
  wire \reason[0]_i_25_n_0 ;
  wire \reason[0]_i_27_n_0 ;
  wire \reason[0]_i_28_n_0 ;
  wire \reason[0]_i_29_n_0 ;
  wire \reason[0]_i_2_n_0 ;
  wire \reason[0]_i_30_n_0 ;
  wire \reason[0]_i_31_n_0 ;
  wire \reason[0]_i_32_n_0 ;
  wire \reason[0]_i_33_n_0 ;
  wire \reason[0]_i_34_n_0 ;
  wire \reason[0]_i_35_n_0 ;
  wire \reason[0]_i_36_n_0 ;
  wire \reason[0]_i_37_n_0 ;
  wire \reason[0]_i_38_n_0 ;
  wire \reason[0]_i_39_n_0 ;
  wire \reason[0]_i_3_n_0 ;
  wire \reason[0]_i_40_n_0 ;
  wire \reason[0]_i_41_n_0 ;
  wire \reason[0]_i_42_n_0 ;
  wire \reason[0]_i_43_n_0 ;
  wire \reason[0]_i_45_n_0 ;
  wire \reason[0]_i_46_n_0 ;
  wire \reason[0]_i_47_n_0 ;
  wire \reason[0]_i_48_n_0 ;
  wire \reason[0]_i_49_n_0 ;
  wire \reason[0]_i_4_n_0 ;
  wire \reason[0]_i_50_n_0 ;
  wire \reason[0]_i_51_n_0 ;
  wire \reason[0]_i_52_n_0 ;
  wire \reason[0]_i_54_n_0 ;
  wire \reason[0]_i_55_n_0 ;
  wire \reason[0]_i_56_n_0 ;
  wire \reason[0]_i_57_n_0 ;
  wire \reason[0]_i_58_n_0 ;
  wire \reason[0]_i_59_n_0 ;
  wire \reason[0]_i_60_n_0 ;
  wire \reason[0]_i_61_n_0 ;
  wire \reason[0]_i_63_n_0 ;
  wire \reason[0]_i_64_n_0 ;
  wire \reason[0]_i_65_n_0 ;
  wire \reason[0]_i_66_n_0 ;
  wire \reason[0]_i_67_n_0 ;
  wire \reason[0]_i_68_n_0 ;
  wire \reason[0]_i_69_n_0 ;
  wire \reason[0]_i_70_n_0 ;
  wire \reason[0]_i_71_n_0 ;
  wire \reason[0]_i_72_n_0 ;
  wire \reason[0]_i_73_n_0 ;
  wire \reason[0]_i_74_n_0 ;
  wire \reason[0]_i_75_n_0 ;
  wire \reason[0]_i_76_n_0 ;
  wire \reason[0]_i_77_n_0 ;
  wire \reason[0]_i_78_n_0 ;
  wire \reason[0]_i_9_n_0 ;
  wire \reason[1]_i_10_n_0 ;
  wire \reason[1]_i_11_n_0 ;
  wire \reason[1]_i_12_n_0 ;
  wire \reason[1]_i_13_n_0 ;
  wire \reason[1]_i_14_n_0 ;
  wire \reason[1]_i_15_n_0 ;
  wire \reason[1]_i_16_n_0 ;
  wire \reason[1]_i_17_n_0 ;
  wire \reason[1]_i_18_0 ;
  wire \reason[1]_i_18_n_0 ;
  wire \reason[1]_i_19_n_0 ;
  wire \reason[1]_i_20_n_0 ;
  wire \reason[1]_i_21_n_0 ;
  wire \reason[1]_i_22_n_0 ;
  wire \reason[1]_i_23_n_0 ;
  wire \reason[1]_i_24_n_0 ;
  wire \reason[1]_i_25_n_0 ;
  wire \reason[1]_i_26_n_0 ;
  wire \reason[1]_i_27_n_0 ;
  wire \reason[1]_i_29_n_0 ;
  wire \reason[1]_i_30_n_0 ;
  wire \reason[1]_i_32_n_0 ;
  wire \reason[1]_i_33_n_0 ;
  wire \reason[1]_i_35_n_0 ;
  wire \reason[1]_i_36_n_0 ;
  wire \reason[1]_i_37_n_0 ;
  wire \reason[1]_i_38_n_0 ;
  wire \reason[1]_i_39_n_0 ;
  wire \reason[1]_i_40_n_0 ;
  wire \reason[1]_i_41_n_0 ;
  wire \reason[1]_i_42_n_0 ;
  wire \reason[1]_i_43_n_0 ;
  wire \reason[1]_i_44_n_0 ;
  wire \reason[1]_i_46_n_0 ;
  wire \reason[1]_i_47_n_0 ;
  wire \reason[1]_i_48_n_0 ;
  wire \reason[1]_i_49_n_0 ;
  wire \reason[1]_i_50_n_0 ;
  wire \reason[1]_i_51_n_0 ;
  wire \reason[1]_i_52_n_0 ;
  wire \reason[1]_i_53_n_0 ;
  wire \reason[1]_i_54_n_0 ;
  wire \reason[1]_i_55_n_0 ;
  wire \reason[1]_i_56_n_0 ;
  wire \reason[1]_i_57_n_0 ;
  wire \reason[1]_i_58_n_0 ;
  wire \reason[1]_i_59_n_0 ;
  wire \reason[1]_i_60_n_0 ;
  wire \reason[1]_i_61_n_0 ;
  wire \reason[1]_i_62_n_0 ;
  wire \reason[1]_i_63_n_0 ;
  wire \reason[1]_i_64_n_0 ;
  wire \reason[1]_i_65_n_0 ;
  wire \reason[1]_i_66_n_0 ;
  wire \reason[1]_i_67_n_0 ;
  wire \reason[1]_i_68_n_0 ;
  wire \reason[1]_i_69_n_0 ;
  wire \reason[1]_i_6_n_0 ;
  wire \reason[1]_i_70_n_0 ;
  wire \reason[1]_i_71_n_0 ;
  wire \reason[1]_i_7_n_0 ;
  wire \reason[1]_i_9_n_0 ;
  wire \reason_reg[0]_i_17_n_0 ;
  wire \reason_reg[0]_i_17_n_1 ;
  wire \reason_reg[0]_i_17_n_2 ;
  wire \reason_reg[0]_i_17_n_3 ;
  wire \reason_reg[0]_i_26_n_0 ;
  wire \reason_reg[0]_i_26_n_1 ;
  wire \reason_reg[0]_i_26_n_2 ;
  wire \reason_reg[0]_i_26_n_3 ;
  wire \reason_reg[0]_i_44_n_0 ;
  wire \reason_reg[0]_i_44_n_1 ;
  wire \reason_reg[0]_i_44_n_2 ;
  wire \reason_reg[0]_i_44_n_3 ;
  wire \reason_reg[0]_i_53_n_0 ;
  wire \reason_reg[0]_i_53_n_1 ;
  wire \reason_reg[0]_i_53_n_2 ;
  wire \reason_reg[0]_i_53_n_3 ;
  wire \reason_reg[0]_i_5_n_1 ;
  wire \reason_reg[0]_i_5_n_2 ;
  wire \reason_reg[0]_i_5_n_3 ;
  wire \reason_reg[0]_i_62_n_0 ;
  wire \reason_reg[0]_i_62_n_1 ;
  wire \reason_reg[0]_i_62_n_2 ;
  wire \reason_reg[0]_i_62_n_3 ;
  wire \reason_reg[0]_i_6_n_0 ;
  wire \reason_reg[0]_i_6_n_1 ;
  wire \reason_reg[0]_i_6_n_2 ;
  wire \reason_reg[0]_i_6_n_3 ;
  wire \reason_reg[0]_i_7_n_3 ;
  wire \reason_reg[0]_i_8_n_0 ;
  wire \reason_reg[0]_i_8_n_1 ;
  wire \reason_reg[0]_i_8_n_2 ;
  wire \reason_reg[0]_i_8_n_3 ;
  wire \reason_reg[1]_0 ;
  wire \reason_reg[1]_i_28_n_1 ;
  wire \reason_reg[1]_i_28_n_2 ;
  wire \reason_reg[1]_i_28_n_3 ;
  wire \reason_reg[1]_i_31_n_1 ;
  wire \reason_reg[1]_i_31_n_2 ;
  wire \reason_reg[1]_i_31_n_3 ;
  wire \reason_reg[1]_i_34_n_0 ;
  wire \reason_reg[1]_i_34_n_1 ;
  wire \reason_reg[1]_i_34_n_2 ;
  wire \reason_reg[1]_i_34_n_3 ;
  wire [15:0]\reason_reg[1]_i_3_0 ;
  wire \reason_reg[1]_i_3_n_1 ;
  wire \reason_reg[1]_i_3_n_2 ;
  wire \reason_reg[1]_i_3_n_3 ;
  wire \reason_reg[1]_i_45_n_0 ;
  wire \reason_reg[1]_i_45_n_1 ;
  wire \reason_reg[1]_i_45_n_2 ;
  wire \reason_reg[1]_i_45_n_3 ;
  wire \reason_reg[1]_i_8_n_0 ;
  wire \reason_reg[1]_i_8_n_1 ;
  wire \reason_reg[1]_i_8_n_2 ;
  wire \reason_reg[1]_i_8_n_3 ;
  wire scan_complete;
  wire [4:0]status_word;
  wire [3:0]\NLW_decision_reg[2]_i_18_O_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_35_O_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_44_O_UNCONNECTED ;
  wire [3:1]\NLW_decision_reg[2]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_6_O_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_7_O_UNCONNECTED ;
  wire [3:0]\NLW_decision_reg[2]_i_9_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_17_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_26_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_44_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_53_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_6_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_62_O_UNCONNECTED ;
  wire [3:1]\NLW_reason_reg[0]_i_7_CO_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_7_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[0]_i_8_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_28_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_3_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_31_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_34_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_45_O_UNCONNECTED ;
  wire [3:0]\NLW_reason_reg[1]_i_8_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h00000ACA)) 
    \decision[0]_i_1 
       (.I0(status_word[0]),
        .I1(O38),
        .I2(scan_complete),
        .I3(\min_distance_reg[0][2] ),
        .I4(\decision_reg[2]_0 ),
        .O(\decision[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h20332000)) 
    \decision[1]_i_1 
       (.I0(\reason[0]_i_3_n_0 ),
        .I1(\decision_reg[2]_0 ),
        .I2(\decision[1]_i_2_n_0 ),
        .I3(scan_complete),
        .I4(status_word[1]),
        .O(\decision[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'h20AAAAAA)) 
    \decision[1]_i_2 
       (.I0(\reason[1]_i_18_n_0 ),
        .I1(\reason[0]_i_4_n_0 ),
        .I2(decision1__0),
        .I3(\reason[1]_i_17_n_0 ),
        .I4(\decision[2]_i_2_n_0 ),
        .O(\decision[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00B0000000F000F0)) 
    \decision[2]_i_1 
       (.I0(\decision[2]_i_2_n_0 ),
        .I1(\decision[2]_i_3_n_0 ),
        .I2(\decision[2]_i_4_n_0 ),
        .I3(\decision_reg[2]_0 ),
        .I4(\reason[0]_i_3_n_0 ),
        .I5(scan_complete),
        .O(\decision[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \decision[2]_i_10 
       (.I0(Q[15]),
        .I1(p_3_in[31]),
        .I2(p_3_in[30]),
        .I3(Q[14]),
        .O(\decision[2]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \decision[2]_i_11 
       (.I0(Q[13]),
        .I1(p_3_in[29]),
        .I2(p_3_in[28]),
        .I3(Q[12]),
        .O(\decision[2]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \decision[2]_i_12 
       (.I0(Q[11]),
        .I1(p_3_in[27]),
        .I2(p_3_in[26]),
        .I3(Q[10]),
        .O(\decision[2]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \decision[2]_i_13 
       (.I0(Q[9]),
        .I1(p_3_in[25]),
        .I2(p_3_in[24]),
        .I3(Q[8]),
        .O(\decision[2]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_14 
       (.I0(Q[14]),
        .I1(p_3_in[30]),
        .I2(Q[15]),
        .I3(p_3_in[31]),
        .O(\decision[2]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_15 
       (.I0(Q[12]),
        .I1(p_3_in[28]),
        .I2(Q[13]),
        .I3(p_3_in[29]),
        .O(\decision[2]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_16 
       (.I0(Q[10]),
        .I1(p_3_in[26]),
        .I2(Q[11]),
        .I3(p_3_in[27]),
        .O(\decision[2]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_17 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(Q[9]),
        .I3(p_3_in[25]),
        .O(\decision[2]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_19 
       (.I0(p_3_in[30]),
        .I1(Q[14]),
        .O(\decision[2]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \decision[2]_i_2 
       (.I0(status_word[1]),
        .I1(status_word[0]),
        .I2(status_word[2]),
        .I3(\decision_reg[2]_i_5_n_3 ),
        .O(\decision[2]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_20 
       (.I0(p_3_in[29]),
        .I1(Q[13]),
        .O(\decision[2]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_21 
       (.I0(p_3_in[28]),
        .I1(Q[12]),
        .O(\decision[2]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_22 
       (.I0(p_3_in[27]),
        .I1(Q[11]),
        .O(\decision[2]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \decision[2]_i_23 
       (.I0(Q[14]),
        .I1(p_3_in[30]),
        .I2(Q[15]),
        .I3(p_3_in[31]),
        .O(\decision[2]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \decision[2]_i_24 
       (.I0(p_3_in[29]),
        .I1(Q[13]),
        .I2(Q[14]),
        .I3(p_3_in[30]),
        .O(\decision[2]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \decision[2]_i_25 
       (.I0(Q[12]),
        .I1(p_3_in[28]),
        .I2(Q[13]),
        .I3(p_3_in[29]),
        .O(\decision[2]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \decision[2]_i_26 
       (.I0(p_3_in[27]),
        .I1(Q[11]),
        .I2(Q[12]),
        .I3(p_3_in[28]),
        .O(\decision[2]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h40F4)) 
    \decision[2]_i_27 
       (.I0(p_3_in[22]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(p_3_in[23]),
        .O(\decision[2]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \decision[2]_i_28 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .I2(Q[4]),
        .I3(p_3_in[20]),
        .O(\decision[2]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \decision[2]_i_29 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .I2(Q[2]),
        .I3(p_3_in[18]),
        .O(\decision[2]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \decision[2]_i_3 
       (.I0(\reason[1]_i_17_n_0 ),
        .I1(\reason[1]_i_18_n_0 ),
        .O(\decision[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \decision[2]_i_30 
       (.I0(Q[1]),
        .I1(p_3_in[17]),
        .I2(p_3_in[16]),
        .I3(Q[0]),
        .O(\decision[2]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_31 
       (.I0(Q[7]),
        .I1(p_3_in[23]),
        .I2(Q[6]),
        .I3(p_3_in[22]),
        .O(\decision[2]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_32 
       (.I0(Q[4]),
        .I1(p_3_in[20]),
        .I2(Q[5]),
        .I3(p_3_in[21]),
        .O(\decision[2]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_33 
       (.I0(Q[2]),
        .I1(p_3_in[18]),
        .I2(Q[3]),
        .I3(p_3_in[19]),
        .O(\decision[2]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \decision[2]_i_34 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .I2(p_3_in[17]),
        .I3(Q[1]),
        .O(\decision[2]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_36 
       (.I0(p_3_in[26]),
        .I1(Q[10]),
        .O(\decision[2]_i_36_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_37 
       (.I0(p_3_in[25]),
        .I1(Q[9]),
        .O(\decision[2]_i_37_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_38 
       (.I0(p_3_in[24]),
        .I1(Q[8]),
        .O(\decision[2]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \decision[2]_i_39 
       (.I0(p_3_in[24]),
        .I1(Q[8]),
        .O(\decision[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'hCC4CFFFFCC4C0000)) 
    \decision[2]_i_4 
       (.I0(\reason[1]_i_18_n_0 ),
        .I1(\reason[1]_i_17_n_0 ),
        .I2(decision1__0),
        .I3(\reason[0]_i_4_n_0 ),
        .I4(scan_complete),
        .I5(status_word[2]),
        .O(\decision[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \decision[2]_i_40 
       (.I0(Q[10]),
        .I1(p_3_in[26]),
        .I2(Q[11]),
        .I3(p_3_in[27]),
        .O(\decision[2]_i_40_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \decision[2]_i_41 
       (.I0(p_3_in[25]),
        .I1(Q[9]),
        .I2(Q[10]),
        .I3(p_3_in[26]),
        .O(\decision[2]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \decision[2]_i_42 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(Q[9]),
        .I3(p_3_in[25]),
        .O(\decision[2]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \decision[2]_i_43 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(Q[7]),
        .I3(p_3_in[23]),
        .O(\decision[2]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_45 
       (.I0(p_3_in[22]),
        .I1(Q[6]),
        .O(\decision[2]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_46 
       (.I0(p_3_in[21]),
        .I1(Q[5]),
        .O(\decision[2]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \decision[2]_i_47 
       (.I0(p_3_in[21]),
        .I1(Q[5]),
        .O(\decision[2]_i_47_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_48 
       (.I0(p_3_in[19]),
        .I1(Q[3]),
        .O(\decision[2]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \decision[2]_i_49 
       (.I0(Q[6]),
        .I1(p_3_in[22]),
        .I2(Q[7]),
        .I3(p_3_in[23]),
        .O(\decision[2]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \decision[2]_i_50 
       (.I0(p_3_in[21]),
        .I1(Q[5]),
        .I2(Q[6]),
        .I3(p_3_in[22]),
        .O(\decision[2]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \decision[2]_i_51 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .I2(Q[4]),
        .I3(p_3_in[20]),
        .O(\decision[2]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h4BB4)) 
    \decision[2]_i_52 
       (.I0(p_3_in[19]),
        .I1(Q[3]),
        .I2(Q[4]),
        .I3(p_3_in[20]),
        .O(\decision[2]_i_52_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \decision[2]_i_53 
       (.I0(p_3_in[19]),
        .I1(Q[3]),
        .O(\decision[2]_i_53_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \decision[2]_i_54 
       (.I0(p_3_in[17]),
        .I1(Q[1]),
        .O(\decision[2]_i_54_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_55 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .O(\decision[2]_i_55_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \decision[2]_i_56 
       (.I0(Q[0]),
        .I1(p_3_in[16]),
        .O(\decision[2]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \decision[2]_i_57 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .I2(Q[2]),
        .I3(p_3_in[18]),
        .O(\decision[2]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \decision[2]_i_58 
       (.I0(Q[1]),
        .I1(p_3_in[17]),
        .I2(Q[2]),
        .I3(p_3_in[18]),
        .O(\decision[2]_i_58_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \decision[2]_i_59 
       (.I0(Q[0]),
        .I1(p_3_in[16]),
        .I2(Q[1]),
        .I3(p_3_in[17]),
        .O(\decision[2]_i_59_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \decision[2]_i_60 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .O(\decision[2]_i_60_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \decision[2]_i_8 
       (.I0(p_3_in[31]),
        .I1(Q[15]),
        .O(\decision[2]_i_8_n_0 ));
  FDRE \decision_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\decision[0]_i_1_n_0 ),
        .Q(status_word[0]),
        .R(1'b0));
  FDRE \decision_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\decision[1]_i_1_n_0 ),
        .Q(status_word[1]),
        .R(1'b0));
  FDRE \decision_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\decision[2]_i_1_n_0 ),
        .Q(status_word[2]),
        .R(1'b0));
  CARRY4 \decision_reg[2]_i_18 
       (.CI(\decision_reg[2]_i_35_n_0 ),
        .CO({\decision_reg[2]_i_18_n_0 ,\decision_reg[2]_i_18_n_1 ,\decision_reg[2]_i_18_n_2 ,\decision_reg[2]_i_18_n_3 }),
        .CYINIT(1'b0),
        .DI({\decision[2]_i_36_n_0 ,\decision[2]_i_37_n_0 ,\decision[2]_i_38_n_0 ,\decision[2]_i_39_n_0 }),
        .O(\NLW_decision_reg[2]_i_18_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_40_n_0 ,\decision[2]_i_41_n_0 ,\decision[2]_i_42_n_0 ,\decision[2]_i_43_n_0 }));
  CARRY4 \decision_reg[2]_i_35 
       (.CI(\decision_reg[2]_i_44_n_0 ),
        .CO({\decision_reg[2]_i_35_n_0 ,\decision_reg[2]_i_35_n_1 ,\decision_reg[2]_i_35_n_2 ,\decision_reg[2]_i_35_n_3 }),
        .CYINIT(1'b0),
        .DI({\decision[2]_i_45_n_0 ,\decision[2]_i_46_n_0 ,\decision[2]_i_47_n_0 ,\decision[2]_i_48_n_0 }),
        .O(\NLW_decision_reg[2]_i_35_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_49_n_0 ,\decision[2]_i_50_n_0 ,\decision[2]_i_51_n_0 ,\decision[2]_i_52_n_0 }));
  CARRY4 \decision_reg[2]_i_44 
       (.CI(1'b0),
        .CO({\decision_reg[2]_i_44_n_0 ,\decision_reg[2]_i_44_n_1 ,\decision_reg[2]_i_44_n_2 ,\decision_reg[2]_i_44_n_3 }),
        .CYINIT(1'b1),
        .DI({\decision[2]_i_53_n_0 ,\decision[2]_i_54_n_0 ,\decision[2]_i_55_n_0 ,\decision[2]_i_56_n_0 }),
        .O(\NLW_decision_reg[2]_i_44_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_57_n_0 ,\decision[2]_i_58_n_0 ,\decision[2]_i_59_n_0 ,\decision[2]_i_60_n_0 }));
  CARRY4 \decision_reg[2]_i_5 
       (.CI(\decision_reg[2]_i_7_n_0 ),
        .CO({\NLW_decision_reg[2]_i_5_CO_UNCONNECTED [3:1],\decision_reg[2]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_decision_reg[2]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,\decision[2]_i_8_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \decision_reg[2]_i_6 
       (.CI(\decision_reg[2]_i_9_n_0 ),
        .CO({decision1__0,\decision_reg[2]_i_6_n_1 ,\decision_reg[2]_i_6_n_2 ,\decision_reg[2]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\decision[2]_i_10_n_0 ,\decision[2]_i_11_n_0 ,\decision[2]_i_12_n_0 ,\decision[2]_i_13_n_0 }),
        .O(\NLW_decision_reg[2]_i_6_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_14_n_0 ,\decision[2]_i_15_n_0 ,\decision[2]_i_16_n_0 ,\decision[2]_i_17_n_0 }));
  CARRY4 \decision_reg[2]_i_7 
       (.CI(\decision_reg[2]_i_18_n_0 ),
        .CO({\decision_reg[2]_i_7_n_0 ,\decision_reg[2]_i_7_n_1 ,\decision_reg[2]_i_7_n_2 ,\decision_reg[2]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\decision[2]_i_19_n_0 ,\decision[2]_i_20_n_0 ,\decision[2]_i_21_n_0 ,\decision[2]_i_22_n_0 }),
        .O(\NLW_decision_reg[2]_i_7_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_23_n_0 ,\decision[2]_i_24_n_0 ,\decision[2]_i_25_n_0 ,\decision[2]_i_26_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \decision_reg[2]_i_9 
       (.CI(1'b0),
        .CO({\decision_reg[2]_i_9_n_0 ,\decision_reg[2]_i_9_n_1 ,\decision_reg[2]_i_9_n_2 ,\decision_reg[2]_i_9_n_3 }),
        .CYINIT(1'b1),
        .DI({\decision[2]_i_27_n_0 ,\decision[2]_i_28_n_0 ,\decision[2]_i_29_n_0 ,\decision[2]_i_30_n_0 }),
        .O(\NLW_decision_reg[2]_i_9_O_UNCONNECTED [3:0]),
        .S({\decision[2]_i_31_n_0 ,\decision[2]_i_32_n_0 ,\decision[2]_i_33_n_0 ,\decision[2]_i_34_n_0 }));
  LUT5 #(
    .INIT(32'h008F0080)) 
    \reason[0]_i_1 
       (.I0(\reason[0]_i_2_n_0 ),
        .I1(\reason[0]_i_3_n_0 ),
        .I2(scan_complete),
        .I3(\decision_reg[2]_0 ),
        .I4(status_word[3]),
        .O(\reason[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_10 
       (.I0(Q[13]),
        .I1(p_3_in[29]),
        .I2(p_3_in[28]),
        .I3(Q[12]),
        .O(\reason[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_11 
       (.I0(Q[11]),
        .I1(p_3_in[27]),
        .I2(p_3_in[26]),
        .I3(Q[10]),
        .O(\reason[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_12 
       (.I0(Q[9]),
        .I1(p_3_in[25]),
        .I2(p_3_in[24]),
        .I3(Q[8]),
        .O(\reason[0]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_13 
       (.I0(Q[14]),
        .I1(p_3_in[30]),
        .I2(Q[15]),
        .I3(p_3_in[31]),
        .O(\reason[0]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_14 
       (.I0(Q[12]),
        .I1(p_3_in[28]),
        .I2(Q[13]),
        .I3(p_3_in[29]),
        .O(\reason[0]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_15 
       (.I0(Q[10]),
        .I1(p_3_in[26]),
        .I2(Q[11]),
        .I3(p_3_in[27]),
        .O(\reason[0]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_16 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(Q[9]),
        .I3(p_3_in[25]),
        .O(\reason[0]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_18 
       (.I0(p_3_in[31]),
        .I1(Q[15]),
        .I2(Q[14]),
        .I3(p_3_in[30]),
        .O(\reason[0]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_19 
       (.I0(p_3_in[29]),
        .I1(Q[13]),
        .I2(Q[12]),
        .I3(p_3_in[28]),
        .O(\reason[0]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h8F8800000000FFFF)) 
    \reason[0]_i_2 
       (.I0(\reason[0]_i_4_n_0 ),
        .I1(reason0),
        .I2(\decision[2]_i_2_n_0 ),
        .I3(\reason_reg[0]_i_6_n_0 ),
        .I4(\reason[1]_i_17_n_0 ),
        .I5(\reason[1]_i_18_n_0 ),
        .O(\reason[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_20 
       (.I0(p_3_in[27]),
        .I1(Q[11]),
        .I2(Q[10]),
        .I3(p_3_in[26]),
        .O(\reason[0]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_21 
       (.I0(p_3_in[25]),
        .I1(Q[9]),
        .I2(Q[8]),
        .I3(p_3_in[24]),
        .O(\reason[0]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_22 
       (.I0(Q[14]),
        .I1(p_3_in[30]),
        .I2(Q[15]),
        .I3(p_3_in[31]),
        .O(\reason[0]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_23 
       (.I0(Q[12]),
        .I1(p_3_in[28]),
        .I2(Q[13]),
        .I3(p_3_in[29]),
        .O(\reason[0]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_24 
       (.I0(Q[10]),
        .I1(p_3_in[26]),
        .I2(Q[11]),
        .I3(p_3_in[27]),
        .O(\reason[0]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_25 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(Q[9]),
        .I3(p_3_in[25]),
        .O(\reason[0]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_27 
       (.I0(Q[15]),
        .I1(p_3_in[31]),
        .O(\reason[0]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h40F4)) 
    \reason[0]_i_28 
       (.I0(p_3_in[22]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(p_3_in[23]),
        .O(\reason[0]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[0]_i_29 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .I2(Q[4]),
        .I3(p_3_in[20]),
        .O(\reason[0]_i_29_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \reason[0]_i_3 
       (.I0(O38),
        .I1(\min_distance_reg[0][2] ),
        .O(\reason[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[0]_i_30 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .I2(Q[2]),
        .I3(p_3_in[18]),
        .O(\reason[0]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_31 
       (.I0(Q[1]),
        .I1(p_3_in[17]),
        .I2(p_3_in[16]),
        .I3(Q[0]),
        .O(\reason[0]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_32 
       (.I0(Q[7]),
        .I1(p_3_in[23]),
        .I2(Q[6]),
        .I3(p_3_in[22]),
        .O(\reason[0]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_33 
       (.I0(Q[4]),
        .I1(p_3_in[20]),
        .I2(Q[5]),
        .I3(p_3_in[21]),
        .O(\reason[0]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_34 
       (.I0(Q[2]),
        .I1(p_3_in[18]),
        .I2(Q[3]),
        .I3(p_3_in[19]),
        .O(\reason[0]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_35 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .I2(p_3_in[17]),
        .I3(Q[1]),
        .O(\reason[0]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h40F4)) 
    \reason[0]_i_36 
       (.I0(Q[6]),
        .I1(p_3_in[22]),
        .I2(p_3_in[23]),
        .I3(Q[7]),
        .O(\reason[0]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[0]_i_37 
       (.I0(p_3_in[21]),
        .I1(Q[5]),
        .I2(p_3_in[20]),
        .I3(Q[4]),
        .O(\reason[0]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[0]_i_38 
       (.I0(p_3_in[19]),
        .I1(Q[3]),
        .I2(p_3_in[18]),
        .I3(Q[2]),
        .O(\reason[0]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h20F2)) 
    \reason[0]_i_39 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .I2(p_3_in[17]),
        .I3(Q[1]),
        .O(\reason[0]_i_39_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \reason[0]_i_4 
       (.I0(status_word[1]),
        .I1(status_word[2]),
        .I2(status_word[0]),
        .I3(\reason_reg[0]_i_7_n_3 ),
        .O(\reason[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_40 
       (.I0(Q[7]),
        .I1(p_3_in[23]),
        .I2(Q[6]),
        .I3(p_3_in[22]),
        .O(\reason[0]_i_40_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_41 
       (.I0(Q[4]),
        .I1(p_3_in[20]),
        .I2(Q[5]),
        .I3(p_3_in[21]),
        .O(\reason[0]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_42 
       (.I0(Q[2]),
        .I1(p_3_in[18]),
        .I2(Q[3]),
        .I3(p_3_in[19]),
        .O(\reason[0]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[0]_i_43 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .I2(p_3_in[17]),
        .I3(Q[1]),
        .O(\reason[0]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_45 
       (.I0(Q[14]),
        .I1(p_3_in[30]),
        .O(\reason[0]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_46 
       (.I0(Q[13]),
        .I1(p_3_in[29]),
        .O(\reason[0]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_47 
       (.I0(Q[12]),
        .I1(p_3_in[28]),
        .O(\reason[0]_i_47_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_48 
       (.I0(Q[11]),
        .I1(p_3_in[27]),
        .O(\reason[0]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \reason[0]_i_49 
       (.I0(p_3_in[30]),
        .I1(Q[14]),
        .I2(Q[15]),
        .I3(p_3_in[31]),
        .O(\reason[0]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \reason[0]_i_50 
       (.I0(Q[13]),
        .I1(p_3_in[29]),
        .I2(Q[14]),
        .I3(p_3_in[30]),
        .O(\reason[0]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \reason[0]_i_51 
       (.I0(p_3_in[28]),
        .I1(Q[12]),
        .I2(Q[13]),
        .I3(p_3_in[29]),
        .O(\reason[0]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \reason[0]_i_52 
       (.I0(Q[11]),
        .I1(p_3_in[27]),
        .I2(Q[12]),
        .I3(p_3_in[28]),
        .O(\reason[0]_i_52_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_54 
       (.I0(Q[10]),
        .I1(p_3_in[26]),
        .O(\reason[0]_i_54_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_55 
       (.I0(Q[9]),
        .I1(p_3_in[25]),
        .O(\reason[0]_i_55_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_56 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .O(\reason[0]_i_56_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \reason[0]_i_57 
       (.I0(Q[7]),
        .I1(p_3_in[23]),
        .O(\reason[0]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \reason[0]_i_58 
       (.I0(p_3_in[26]),
        .I1(Q[10]),
        .I2(Q[11]),
        .I3(p_3_in[27]),
        .O(\reason[0]_i_58_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \reason[0]_i_59 
       (.I0(Q[9]),
        .I1(p_3_in[25]),
        .I2(Q[10]),
        .I3(p_3_in[26]),
        .O(\reason[0]_i_59_n_0 ));
  LUT4 #(
    .INIT(16'hD22D)) 
    \reason[0]_i_60 
       (.I0(p_3_in[24]),
        .I1(Q[8]),
        .I2(Q[9]),
        .I3(p_3_in[25]),
        .O(\reason[0]_i_60_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \reason[0]_i_61 
       (.I0(Q[8]),
        .I1(p_3_in[24]),
        .I2(p_3_in[23]),
        .I3(Q[7]),
        .O(\reason[0]_i_61_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_63 
       (.I0(Q[6]),
        .I1(p_3_in[22]),
        .O(\reason[0]_i_63_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_64 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .O(\reason[0]_i_64_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \reason[0]_i_65 
       (.I0(Q[4]),
        .I1(p_3_in[20]),
        .O(\reason[0]_i_65_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_66 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .O(\reason[0]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \reason[0]_i_67 
       (.I0(p_3_in[22]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(p_3_in[23]),
        .O(\reason[0]_i_67_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \reason[0]_i_68 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .I2(Q[6]),
        .I3(p_3_in[22]),
        .O(\reason[0]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \reason[0]_i_69 
       (.I0(Q[5]),
        .I1(p_3_in[21]),
        .I2(p_3_in[20]),
        .I3(Q[4]),
        .O(\reason[0]_i_69_n_0 ));
  LUT4 #(
    .INIT(16'h4BB4)) 
    \reason[0]_i_70 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .I2(Q[4]),
        .I3(p_3_in[20]),
        .O(\reason[0]_i_70_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \reason[0]_i_71 
       (.I0(Q[2]),
        .I1(p_3_in[18]),
        .O(\reason[0]_i_71_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \reason[0]_i_72 
       (.I0(Q[1]),
        .I1(p_3_in[17]),
        .O(\reason[0]_i_72_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \reason[0]_i_73 
       (.I0(Q[0]),
        .I1(p_3_in[16]),
        .O(\reason[0]_i_73_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \reason[0]_i_74 
       (.I0(p_3_in[16]),
        .I1(Q[0]),
        .O(\reason[0]_i_74_n_0 ));
  LUT4 #(
    .INIT(16'h6966)) 
    \reason[0]_i_75 
       (.I0(Q[3]),
        .I1(p_3_in[19]),
        .I2(p_3_in[18]),
        .I3(Q[2]),
        .O(\reason[0]_i_75_n_0 ));
  LUT4 #(
    .INIT(16'hB44B)) 
    \reason[0]_i_76 
       (.I0(p_3_in[17]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(p_3_in[18]),
        .O(\reason[0]_i_76_n_0 ));
  LUT4 #(
    .INIT(16'h4BB4)) 
    \reason[0]_i_77 
       (.I0(Q[0]),
        .I1(p_3_in[16]),
        .I2(Q[1]),
        .I3(p_3_in[17]),
        .O(\reason[0]_i_77_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \reason[0]_i_78 
       (.I0(Q[0]),
        .I1(p_3_in[16]),
        .O(\reason[0]_i_78_n_0 ));
  LUT4 #(
    .INIT(16'h2B22)) 
    \reason[0]_i_9 
       (.I0(Q[15]),
        .I1(p_3_in[31]),
        .I2(p_3_in[30]),
        .I3(Q[14]),
        .O(\reason[0]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_10 
       (.I0(\reason_reg[1]_i_3_0 [13]),
        .I1(p_3_in[13]),
        .I2(p_3_in[12]),
        .I3(\reason_reg[1]_i_3_0 [12]),
        .O(\reason[1]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_11 
       (.I0(\reason_reg[1]_i_3_0 [11]),
        .I1(p_3_in[11]),
        .I2(p_3_in[10]),
        .I3(\reason_reg[1]_i_3_0 [10]),
        .O(\reason[1]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_12 
       (.I0(\reason_reg[1]_i_3_0 [9]),
        .I1(p_3_in[9]),
        .I2(p_3_in[8]),
        .I3(\reason_reg[1]_i_3_0 [8]),
        .O(\reason[1]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_13 
       (.I0(p_3_in[15]),
        .I1(\reason_reg[1]_i_3_0 [15]),
        .I2(p_3_in[14]),
        .I3(\reason_reg[1]_i_3_0 [14]),
        .O(\reason[1]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_14 
       (.I0(p_3_in[13]),
        .I1(\reason_reg[1]_i_3_0 [13]),
        .I2(p_3_in[12]),
        .I3(\reason_reg[1]_i_3_0 [12]),
        .O(\reason[1]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_15 
       (.I0(p_3_in[11]),
        .I1(\reason_reg[1]_i_3_0 [11]),
        .I2(p_3_in[10]),
        .I3(\reason_reg[1]_i_3_0 [10]),
        .O(\reason[1]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_16 
       (.I0(p_3_in[9]),
        .I1(\reason_reg[1]_i_3_0 [9]),
        .I2(p_3_in[8]),
        .I3(\reason_reg[1]_i_3_0 [8]),
        .O(\reason[1]_i_16_n_0 ));
  LUT3 #(
    .INIT(8'h8A)) 
    \reason[1]_i_17 
       (.I0(decision3),
        .I1(\reason[1]_i_29_n_0 ),
        .I2(\reason[1]_i_30_n_0 ),
        .O(\reason[1]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'h8A)) 
    \reason[1]_i_18 
       (.I0(decision37_in),
        .I1(\reason[1]_i_32_n_0 ),
        .I2(\reason[1]_i_33_n_0 ),
        .O(\reason[1]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_19 
       (.I0(p_3_in[13]),
        .I1(p_3_in[12]),
        .I2(p_3_in[15]),
        .I3(p_3_in[14]),
        .O(\reason[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \reason[1]_i_2 
       (.I0(\reason[1]_i_6_n_0 ),
        .I1(p_3_in[2]),
        .I2(p_3_in[1]),
        .I3(p_3_in[3]),
        .I4(p_3_in[0]),
        .I5(\reason[1]_i_7_n_0 ),
        .O(\min_distance_reg[0][2] ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_20 
       (.I0(\reason_reg[1]_i_3_0 [7]),
        .I1(p_3_in[7]),
        .I2(p_3_in[6]),
        .I3(\reason_reg[1]_i_3_0 [6]),
        .O(\reason[1]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_21 
       (.I0(\reason_reg[1]_i_3_0 [5]),
        .I1(p_3_in[5]),
        .I2(p_3_in[4]),
        .I3(\reason_reg[1]_i_3_0 [4]),
        .O(\reason[1]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_22 
       (.I0(\reason_reg[1]_i_3_0 [3]),
        .I1(p_3_in[3]),
        .I2(p_3_in[2]),
        .I3(\reason_reg[1]_i_3_0 [2]),
        .O(\reason[1]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_23 
       (.I0(\reason_reg[1]_i_3_0 [1]),
        .I1(p_3_in[1]),
        .I2(p_3_in[0]),
        .I3(\reason_reg[1]_i_3_0 [0]),
        .O(\reason[1]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_24 
       (.I0(p_3_in[7]),
        .I1(\reason_reg[1]_i_3_0 [7]),
        .I2(p_3_in[6]),
        .I3(\reason_reg[1]_i_3_0 [6]),
        .O(\reason[1]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_25 
       (.I0(p_3_in[5]),
        .I1(\reason_reg[1]_i_3_0 [5]),
        .I2(p_3_in[4]),
        .I3(\reason_reg[1]_i_3_0 [4]),
        .O(\reason[1]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_26 
       (.I0(p_3_in[3]),
        .I1(\reason_reg[1]_i_3_0 [3]),
        .I2(p_3_in[2]),
        .I3(\reason_reg[1]_i_3_0 [2]),
        .O(\reason[1]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_27 
       (.I0(p_3_in[1]),
        .I1(\reason_reg[1]_i_3_0 [1]),
        .I2(p_3_in[0]),
        .I3(\reason_reg[1]_i_3_0 [0]),
        .O(\reason[1]_i_27_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \reason[1]_i_29 
       (.I0(p_3_in[25]),
        .I1(p_3_in[26]),
        .I2(p_3_in[24]),
        .I3(p_3_in[27]),
        .I4(\reason[1]_i_43_n_0 ),
        .O(\reason[1]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \reason[1]_i_30 
       (.I0(p_3_in[21]),
        .I1(p_3_in[22]),
        .I2(p_3_in[20]),
        .I3(p_3_in[23]),
        .I4(\reason[1]_i_44_n_0 ),
        .O(\reason[1]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \reason[1]_i_32 
       (.I0(Q[9]),
        .I1(Q[10]),
        .I2(Q[8]),
        .I3(Q[11]),
        .I4(\reason[1]_i_54_n_0 ),
        .O(\reason[1]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \reason[1]_i_33 
       (.I0(Q[5]),
        .I1(Q[6]),
        .I2(Q[4]),
        .I3(Q[7]),
        .I4(\reason[1]_i_55_n_0 ),
        .O(\reason[1]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_35 
       (.I0(p_3_in[31]),
        .I1(\reason_reg[1]_i_3_0 [15]),
        .I2(p_3_in[30]),
        .I3(\reason_reg[1]_i_3_0 [14]),
        .O(\reason[1]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_36 
       (.I0(p_3_in[29]),
        .I1(\reason_reg[1]_i_3_0 [13]),
        .I2(p_3_in[28]),
        .I3(\reason_reg[1]_i_3_0 [12]),
        .O(\reason[1]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_37 
       (.I0(p_3_in[27]),
        .I1(\reason_reg[1]_i_3_0 [11]),
        .I2(p_3_in[26]),
        .I3(\reason_reg[1]_i_3_0 [10]),
        .O(\reason[1]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_38 
       (.I0(p_3_in[25]),
        .I1(\reason_reg[1]_i_3_0 [9]),
        .I2(p_3_in[24]),
        .I3(\reason_reg[1]_i_3_0 [8]),
        .O(\reason[1]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_39 
       (.I0(\reason_reg[1]_i_3_0 [15]),
        .I1(p_3_in[31]),
        .I2(\reason_reg[1]_i_3_0 [14]),
        .I3(p_3_in[30]),
        .O(\reason[1]_i_39_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \reason[1]_i_4 
       (.I0(\reason[1]_i_17_n_0 ),
        .I1(\reason[1]_i_18_n_0 ),
        .O(\reason[1]_i_18_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_40 
       (.I0(\reason_reg[1]_i_3_0 [13]),
        .I1(p_3_in[29]),
        .I2(\reason_reg[1]_i_3_0 [12]),
        .I3(p_3_in[28]),
        .O(\reason[1]_i_40_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_41 
       (.I0(\reason_reg[1]_i_3_0 [11]),
        .I1(p_3_in[27]),
        .I2(\reason_reg[1]_i_3_0 [10]),
        .I3(p_3_in[26]),
        .O(\reason[1]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_42 
       (.I0(\reason_reg[1]_i_3_0 [9]),
        .I1(p_3_in[25]),
        .I2(\reason_reg[1]_i_3_0 [8]),
        .I3(p_3_in[24]),
        .O(\reason[1]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_43 
       (.I0(p_3_in[31]),
        .I1(p_3_in[28]),
        .I2(p_3_in[30]),
        .I3(p_3_in[29]),
        .O(\reason[1]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_44 
       (.I0(p_3_in[19]),
        .I1(p_3_in[16]),
        .I2(p_3_in[18]),
        .I3(p_3_in[17]),
        .O(\reason[1]_i_44_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_46 
       (.I0(\reason_reg[1]_i_3_0 [15]),
        .I1(Q[15]),
        .I2(Q[14]),
        .I3(\reason_reg[1]_i_3_0 [14]),
        .O(\reason[1]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_47 
       (.I0(\reason_reg[1]_i_3_0 [13]),
        .I1(Q[13]),
        .I2(Q[12]),
        .I3(\reason_reg[1]_i_3_0 [12]),
        .O(\reason[1]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_48 
       (.I0(\reason_reg[1]_i_3_0 [11]),
        .I1(Q[11]),
        .I2(Q[10]),
        .I3(\reason_reg[1]_i_3_0 [10]),
        .O(\reason[1]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_49 
       (.I0(\reason_reg[1]_i_3_0 [9]),
        .I1(Q[9]),
        .I2(Q[8]),
        .I3(\reason_reg[1]_i_3_0 [8]),
        .O(\reason[1]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_50 
       (.I0(Q[15]),
        .I1(\reason_reg[1]_i_3_0 [15]),
        .I2(Q[14]),
        .I3(\reason_reg[1]_i_3_0 [14]),
        .O(\reason[1]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_51 
       (.I0(Q[13]),
        .I1(\reason_reg[1]_i_3_0 [13]),
        .I2(Q[12]),
        .I3(\reason_reg[1]_i_3_0 [12]),
        .O(\reason[1]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_52 
       (.I0(Q[11]),
        .I1(\reason_reg[1]_i_3_0 [11]),
        .I2(Q[10]),
        .I3(\reason_reg[1]_i_3_0 [10]),
        .O(\reason[1]_i_52_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_53 
       (.I0(Q[9]),
        .I1(\reason_reg[1]_i_3_0 [9]),
        .I2(Q[8]),
        .I3(\reason_reg[1]_i_3_0 [8]),
        .O(\reason[1]_i_53_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_54 
       (.I0(Q[15]),
        .I1(Q[12]),
        .I2(Q[14]),
        .I3(Q[13]),
        .O(\reason[1]_i_54_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_55 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .O(\reason[1]_i_55_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_56 
       (.I0(p_3_in[23]),
        .I1(\reason_reg[1]_i_3_0 [7]),
        .I2(p_3_in[22]),
        .I3(\reason_reg[1]_i_3_0 [6]),
        .O(\reason[1]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_57 
       (.I0(p_3_in[21]),
        .I1(\reason_reg[1]_i_3_0 [5]),
        .I2(p_3_in[20]),
        .I3(\reason_reg[1]_i_3_0 [4]),
        .O(\reason[1]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_58 
       (.I0(p_3_in[19]),
        .I1(\reason_reg[1]_i_3_0 [3]),
        .I2(p_3_in[18]),
        .I3(\reason_reg[1]_i_3_0 [2]),
        .O(\reason[1]_i_58_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \reason[1]_i_59 
       (.I0(p_3_in[17]),
        .I1(\reason_reg[1]_i_3_0 [1]),
        .I2(p_3_in[16]),
        .I3(\reason_reg[1]_i_3_0 [0]),
        .O(\reason[1]_i_59_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \reason[1]_i_6 
       (.I0(p_3_in[5]),
        .I1(p_3_in[4]),
        .I2(p_3_in[7]),
        .I3(p_3_in[6]),
        .O(\reason[1]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_60 
       (.I0(\reason_reg[1]_i_3_0 [7]),
        .I1(p_3_in[23]),
        .I2(\reason_reg[1]_i_3_0 [6]),
        .I3(p_3_in[22]),
        .O(\reason[1]_i_60_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_61 
       (.I0(\reason_reg[1]_i_3_0 [5]),
        .I1(p_3_in[21]),
        .I2(\reason_reg[1]_i_3_0 [4]),
        .I3(p_3_in[20]),
        .O(\reason[1]_i_61_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_62 
       (.I0(\reason_reg[1]_i_3_0 [3]),
        .I1(p_3_in[19]),
        .I2(\reason_reg[1]_i_3_0 [2]),
        .I3(p_3_in[18]),
        .O(\reason[1]_i_62_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_63 
       (.I0(\reason_reg[1]_i_3_0 [1]),
        .I1(p_3_in[17]),
        .I2(\reason_reg[1]_i_3_0 [0]),
        .I3(p_3_in[16]),
        .O(\reason[1]_i_63_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_64 
       (.I0(\reason_reg[1]_i_3_0 [7]),
        .I1(Q[7]),
        .I2(Q[6]),
        .I3(\reason_reg[1]_i_3_0 [6]),
        .O(\reason[1]_i_64_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_65 
       (.I0(\reason_reg[1]_i_3_0 [5]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(\reason_reg[1]_i_3_0 [4]),
        .O(\reason[1]_i_65_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_66 
       (.I0(\reason_reg[1]_i_3_0 [3]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(\reason_reg[1]_i_3_0 [2]),
        .O(\reason[1]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_67 
       (.I0(\reason_reg[1]_i_3_0 [1]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(\reason_reg[1]_i_3_0 [0]),
        .O(\reason[1]_i_67_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_68 
       (.I0(Q[7]),
        .I1(\reason_reg[1]_i_3_0 [7]),
        .I2(Q[6]),
        .I3(\reason_reg[1]_i_3_0 [6]),
        .O(\reason[1]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_69 
       (.I0(Q[5]),
        .I1(\reason_reg[1]_i_3_0 [5]),
        .I2(Q[4]),
        .I3(\reason_reg[1]_i_3_0 [4]),
        .O(\reason[1]_i_69_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \reason[1]_i_7 
       (.I0(p_3_in[8]),
        .I1(p_3_in[11]),
        .I2(p_3_in[9]),
        .I3(p_3_in[10]),
        .I4(\reason[1]_i_19_n_0 ),
        .O(\reason[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_70 
       (.I0(Q[3]),
        .I1(\reason_reg[1]_i_3_0 [3]),
        .I2(Q[2]),
        .I3(\reason_reg[1]_i_3_0 [2]),
        .O(\reason[1]_i_70_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \reason[1]_i_71 
       (.I0(Q[1]),
        .I1(\reason_reg[1]_i_3_0 [1]),
        .I2(Q[0]),
        .I3(\reason_reg[1]_i_3_0 [0]),
        .O(\reason[1]_i_71_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \reason[1]_i_9 
       (.I0(\reason_reg[1]_i_3_0 [15]),
        .I1(p_3_in[15]),
        .I2(p_3_in[14]),
        .I3(\reason_reg[1]_i_3_0 [14]),
        .O(\reason[1]_i_9_n_0 ));
  FDRE \reason_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\reason[0]_i_1_n_0 ),
        .Q(status_word[3]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[0]_i_17 
       (.CI(1'b0),
        .CO({\reason_reg[0]_i_17_n_0 ,\reason_reg[0]_i_17_n_1 ,\reason_reg[0]_i_17_n_2 ,\reason_reg[0]_i_17_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_36_n_0 ,\reason[0]_i_37_n_0 ,\reason[0]_i_38_n_0 ,\reason[0]_i_39_n_0 }),
        .O(\NLW_reason_reg[0]_i_17_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_40_n_0 ,\reason[0]_i_41_n_0 ,\reason[0]_i_42_n_0 ,\reason[0]_i_43_n_0 }));
  CARRY4 \reason_reg[0]_i_26 
       (.CI(\reason_reg[0]_i_44_n_0 ),
        .CO({\reason_reg[0]_i_26_n_0 ,\reason_reg[0]_i_26_n_1 ,\reason_reg[0]_i_26_n_2 ,\reason_reg[0]_i_26_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_45_n_0 ,\reason[0]_i_46_n_0 ,\reason[0]_i_47_n_0 ,\reason[0]_i_48_n_0 }),
        .O(\NLW_reason_reg[0]_i_26_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_49_n_0 ,\reason[0]_i_50_n_0 ,\reason[0]_i_51_n_0 ,\reason[0]_i_52_n_0 }));
  CARRY4 \reason_reg[0]_i_44 
       (.CI(\reason_reg[0]_i_53_n_0 ),
        .CO({\reason_reg[0]_i_44_n_0 ,\reason_reg[0]_i_44_n_1 ,\reason_reg[0]_i_44_n_2 ,\reason_reg[0]_i_44_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_54_n_0 ,\reason[0]_i_55_n_0 ,\reason[0]_i_56_n_0 ,\reason[0]_i_57_n_0 }),
        .O(\NLW_reason_reg[0]_i_44_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_58_n_0 ,\reason[0]_i_59_n_0 ,\reason[0]_i_60_n_0 ,\reason[0]_i_61_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[0]_i_5 
       (.CI(\reason_reg[0]_i_8_n_0 ),
        .CO({reason0,\reason_reg[0]_i_5_n_1 ,\reason_reg[0]_i_5_n_2 ,\reason_reg[0]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_9_n_0 ,\reason[0]_i_10_n_0 ,\reason[0]_i_11_n_0 ,\reason[0]_i_12_n_0 }),
        .O(\NLW_reason_reg[0]_i_5_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_13_n_0 ,\reason[0]_i_14_n_0 ,\reason[0]_i_15_n_0 ,\reason[0]_i_16_n_0 }));
  CARRY4 \reason_reg[0]_i_53 
       (.CI(\reason_reg[0]_i_62_n_0 ),
        .CO({\reason_reg[0]_i_53_n_0 ,\reason_reg[0]_i_53_n_1 ,\reason_reg[0]_i_53_n_2 ,\reason_reg[0]_i_53_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_63_n_0 ,\reason[0]_i_64_n_0 ,\reason[0]_i_65_n_0 ,\reason[0]_i_66_n_0 }),
        .O(\NLW_reason_reg[0]_i_53_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_67_n_0 ,\reason[0]_i_68_n_0 ,\reason[0]_i_69_n_0 ,\reason[0]_i_70_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[0]_i_6 
       (.CI(\reason_reg[0]_i_17_n_0 ),
        .CO({\reason_reg[0]_i_6_n_0 ,\reason_reg[0]_i_6_n_1 ,\reason_reg[0]_i_6_n_2 ,\reason_reg[0]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_18_n_0 ,\reason[0]_i_19_n_0 ,\reason[0]_i_20_n_0 ,\reason[0]_i_21_n_0 }),
        .O(\NLW_reason_reg[0]_i_6_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_22_n_0 ,\reason[0]_i_23_n_0 ,\reason[0]_i_24_n_0 ,\reason[0]_i_25_n_0 }));
  CARRY4 \reason_reg[0]_i_62 
       (.CI(1'b0),
        .CO({\reason_reg[0]_i_62_n_0 ,\reason_reg[0]_i_62_n_1 ,\reason_reg[0]_i_62_n_2 ,\reason_reg[0]_i_62_n_3 }),
        .CYINIT(1'b1),
        .DI({\reason[0]_i_71_n_0 ,\reason[0]_i_72_n_0 ,\reason[0]_i_73_n_0 ,\reason[0]_i_74_n_0 }),
        .O(\NLW_reason_reg[0]_i_62_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_75_n_0 ,\reason[0]_i_76_n_0 ,\reason[0]_i_77_n_0 ,\reason[0]_i_78_n_0 }));
  CARRY4 \reason_reg[0]_i_7 
       (.CI(\reason_reg[0]_i_26_n_0 ),
        .CO({\NLW_reason_reg[0]_i_7_CO_UNCONNECTED [3:1],\reason_reg[0]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_reason_reg[0]_i_7_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,\reason[0]_i_27_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[0]_i_8 
       (.CI(1'b0),
        .CO({\reason_reg[0]_i_8_n_0 ,\reason_reg[0]_i_8_n_1 ,\reason_reg[0]_i_8_n_2 ,\reason_reg[0]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[0]_i_28_n_0 ,\reason[0]_i_29_n_0 ,\reason[0]_i_30_n_0 ,\reason[0]_i_31_n_0 }),
        .O(\NLW_reason_reg[0]_i_8_O_UNCONNECTED [3:0]),
        .S({\reason[0]_i_32_n_0 ,\reason[0]_i_33_n_0 ,\reason[0]_i_34_n_0 ,\reason[0]_i_35_n_0 }));
  FDRE \reason_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\reason_reg[1]_0 ),
        .Q(status_word[4]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_28 
       (.CI(\reason_reg[1]_i_34_n_0 ),
        .CO({decision3,\reason_reg[1]_i_28_n_1 ,\reason_reg[1]_i_28_n_2 ,\reason_reg[1]_i_28_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_35_n_0 ,\reason[1]_i_36_n_0 ,\reason[1]_i_37_n_0 ,\reason[1]_i_38_n_0 }),
        .O(\NLW_reason_reg[1]_i_28_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_39_n_0 ,\reason[1]_i_40_n_0 ,\reason[1]_i_41_n_0 ,\reason[1]_i_42_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_3 
       (.CI(\reason_reg[1]_i_8_n_0 ),
        .CO({O38,\reason_reg[1]_i_3_n_1 ,\reason_reg[1]_i_3_n_2 ,\reason_reg[1]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_9_n_0 ,\reason[1]_i_10_n_0 ,\reason[1]_i_11_n_0 ,\reason[1]_i_12_n_0 }),
        .O(\NLW_reason_reg[1]_i_3_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_13_n_0 ,\reason[1]_i_14_n_0 ,\reason[1]_i_15_n_0 ,\reason[1]_i_16_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_31 
       (.CI(\reason_reg[1]_i_45_n_0 ),
        .CO({decision37_in,\reason_reg[1]_i_31_n_1 ,\reason_reg[1]_i_31_n_2 ,\reason_reg[1]_i_31_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_46_n_0 ,\reason[1]_i_47_n_0 ,\reason[1]_i_48_n_0 ,\reason[1]_i_49_n_0 }),
        .O(\NLW_reason_reg[1]_i_31_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_50_n_0 ,\reason[1]_i_51_n_0 ,\reason[1]_i_52_n_0 ,\reason[1]_i_53_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_34 
       (.CI(1'b0),
        .CO({\reason_reg[1]_i_34_n_0 ,\reason_reg[1]_i_34_n_1 ,\reason_reg[1]_i_34_n_2 ,\reason_reg[1]_i_34_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_56_n_0 ,\reason[1]_i_57_n_0 ,\reason[1]_i_58_n_0 ,\reason[1]_i_59_n_0 }),
        .O(\NLW_reason_reg[1]_i_34_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_60_n_0 ,\reason[1]_i_61_n_0 ,\reason[1]_i_62_n_0 ,\reason[1]_i_63_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_45 
       (.CI(1'b0),
        .CO({\reason_reg[1]_i_45_n_0 ,\reason_reg[1]_i_45_n_1 ,\reason_reg[1]_i_45_n_2 ,\reason_reg[1]_i_45_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_64_n_0 ,\reason[1]_i_65_n_0 ,\reason[1]_i_66_n_0 ,\reason[1]_i_67_n_0 }),
        .O(\NLW_reason_reg[1]_i_45_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_68_n_0 ,\reason[1]_i_69_n_0 ,\reason[1]_i_70_n_0 ,\reason[1]_i_71_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \reason_reg[1]_i_8 
       (.CI(1'b0),
        .CO({\reason_reg[1]_i_8_n_0 ,\reason_reg[1]_i_8_n_1 ,\reason_reg[1]_i_8_n_2 ,\reason_reg[1]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\reason[1]_i_20_n_0 ,\reason[1]_i_21_n_0 ,\reason[1]_i_22_n_0 ,\reason[1]_i_23_n_0 }),
        .O(\NLW_reason_reg[1]_i_8_O_UNCONNECTED [3:0]),
        .S({\reason[1]_i_24_n_0 ,\reason[1]_i_25_n_0 ,\reason[1]_i_26_n_0 ,\reason[1]_i_27_n_0 }));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
