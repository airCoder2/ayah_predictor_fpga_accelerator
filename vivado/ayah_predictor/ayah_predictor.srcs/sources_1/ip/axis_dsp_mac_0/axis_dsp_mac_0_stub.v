// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.1 (lin64) Build 2902540 Wed May 27 19:54:35 MDT 2020
// Date        : Mon Dec  7 22:21:14 2026
// Host        : co2050-06.ece.iastate.edu running 64-bit unknown
// Command     : write_verilog -force -mode synth_stub
//               /home/umhaihl/machine_learning/bismillah/vivado/ayah_predictor/ayah_predictor.srcs/sources_1/ip/axis_dsp_mac_0/axis_dsp_mac_0_stub.v
// Design      : axis_dsp_mac_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "axis_dsp_mac,Vivado 2020.1" *)
module axis_dsp_mac_0(ACLK, ARESETN, M_AXIS_tdata, M_AXIS_tlast, 
  M_AXIS_tready, M_AXIS_tvalid, S_AXIS_tdata, S_AXIS_tlast, S_AXIS_tready, S_AXIS_tvalid, bias)
/* synthesis syn_black_box black_box_pad_pin="ACLK,ARESETN,M_AXIS_tdata[31:0],M_AXIS_tlast,M_AXIS_tready,M_AXIS_tvalid,S_AXIS_tdata[15:0],S_AXIS_tlast,S_AXIS_tready,S_AXIS_tvalid,bias[31:0]" */;
  input ACLK;
  input ARESETN;
  output [31:0]M_AXIS_tdata;
  output M_AXIS_tlast;
  input M_AXIS_tready;
  output M_AXIS_tvalid;
  input [15:0]S_AXIS_tdata;
  input S_AXIS_tlast;
  output S_AXIS_tready;
  input S_AXIS_tvalid;
  input [31:0]bias;
endmodule
