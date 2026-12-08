// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.1 (lin64) Build 2902540 Wed May 27 19:54:35 MDT 2020
// Date        : Mon Dec  7 22:21:14 2026
// Host        : co2050-06.ece.iastate.edu running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/umhaihl/machine_learning/bismillah/vivado/ayah_predictor/ayah_predictor.srcs/sources_1/ip/axis_dsp_mac_0/axis_dsp_mac_0_sim_netlist.v
// Design      : axis_dsp_mac_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "axis_dsp_mac_0,axis_dsp_mac,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "IPI" *) 
(* x_core_info = "axis_dsp_mac,Vivado 2020.1" *) 
(* NotValidForBitStream *)
module axis_dsp_mac_0
   (ACLK,
    ARESETN,
    M_AXIS_tdata,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_tdata,
    S_AXIS_tlast,
    S_AXIS_tready,
    S_AXIS_tvalid,
    bias);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME CLK.ACLK, FREQ_HZ 100000000, PHASE 0.000, ASSOCIATED_BUSIF M_AXIS:S_AXIS, ASSOCIATED_RESET ARESETN, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0" *) input ACLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* x_interface_parameter = "XIL_INTERFACENAME RST.ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ARESETN;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) (* x_interface_parameter = "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, LAYERED_METADATA undef, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output [31:0]M_AXIS_tdata;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output M_AXIS_tlast;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input M_AXIS_tready;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output M_AXIS_tvalid;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) (* x_interface_parameter = "XIL_INTERFACENAME S_AXIS, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, LAYERED_METADATA undef, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input [15:0]S_AXIS_tdata;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input S_AXIS_tlast;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output S_AXIS_tready;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input S_AXIS_tvalid;
  input [31:0]bias;

  wire ACLK;
  wire ARESETN;
  wire [31:0]M_AXIS_tdata;
  wire M_AXIS_tlast;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [15:0]S_AXIS_tdata;
  wire S_AXIS_tlast;
  wire S_AXIS_tready;
  wire S_AXIS_tvalid;
  wire [31:0]bias;

  (* hw_handoff = "axis_dsp_mac.hwdef" *) 
  axis_dsp_mac_0_axis_dsp_mac U0
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .M_AXIS_tdata(M_AXIS_tdata),
        .M_AXIS_tlast(M_AXIS_tlast),
        .M_AXIS_tready(M_AXIS_tready),
        .M_AXIS_tvalid(M_AXIS_tvalid),
        .S_AXIS_tdata(S_AXIS_tdata),
        .S_AXIS_tlast(S_AXIS_tlast),
        .S_AXIS_tready(S_AXIS_tready),
        .S_AXIS_tvalid(S_AXIS_tvalid),
        .bias(bias));
endmodule

(* ORIG_REF_NAME = "axis_dsp_mac" *) (* hw_handoff = "axis_dsp_mac.hwdef" *) 
module axis_dsp_mac_0_axis_dsp_mac
   (ACLK,
    ARESETN,
    M_AXIS_tdata,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_tdata,
    S_AXIS_tlast,
    S_AXIS_tready,
    S_AXIS_tvalid,
    bias);
  (* sigis = "Clk" *) (* x_interface_info = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME CLK.ACLK, ASSOCIATED_BUSIF M_AXIS:S_AXIS, ASSOCIATED_RESET ARESETN, CLK_DOMAIN axis_dsp_mac_ACLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input ACLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* x_interface_parameter = "XIL_INTERFACENAME RST.ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input ARESETN;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) (* x_interface_parameter = "XIL_INTERFACENAME M_AXIS, CLK_DOMAIN axis_dsp_mac_ACLK_0, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.000, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [31:0]M_AXIS_tdata;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output M_AXIS_tlast;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input M_AXIS_tready;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output M_AXIS_tvalid;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) (* x_interface_parameter = "XIL_INTERFACENAME S_AXIS, CLK_DOMAIN axis_dsp_mac_ACLK_0, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.000, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [15:0]S_AXIS_tdata;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input S_AXIS_tlast;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output S_AXIS_tready;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input S_AXIS_tvalid;
  input [31:0]bias;

  wire [7:0]A;
  wire ACLK;
  wire ARESETN;
  wire [7:0]B;
  wire [31:0]C;
  wire [47:0]Din;
  wire [31:0]M_AXIS_tdata;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [15:0]S_AXIS_tdata;
  wire S_AXIS_tlast;
  wire S_AXIS_tready;
  wire S_AXIS_tvalid;
  wire acc_valid_in;
  wire [31:0]bias;
  wire master_controller_0_mac_sel_out;
  wire p_0_in;
  wire [0:0]p_1_in;
  wire util_vector_logic_0_Res;
  wire [31:0]xlslice_0_Dout;

  assign M_AXIS_tlast = M_AXIS_tvalid;
  axis_dsp_mac_0_axis_dsp_mac_master_controller_0_0 master_controller_0
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .D(p_1_in),
        .E(S_AXIS_tready),
        .M_AXIS_tready(M_AXIS_tready),
        .M_AXIS_tvalid(M_AXIS_tvalid),
        .Q(A),
        .SEL(master_controller_0_mac_sel_out),
        .SR(p_0_in),
        .S_AXIS_tdata(S_AXIS_tdata),
        .S_AXIS_tlast(S_AXIS_tlast),
        .S_AXIS_tvalid(S_AXIS_tvalid),
        .bias(bias),
        .\s_B_reg_out_reg[7] (B),
        .\s_C_reg_out_reg[31] (C));
  axis_dsp_mac_0_axis_dsp_mac_shift_reg_0_0 shift_reg_0
       (.ACLK(ACLK),
        .D(p_1_in),
        .E(S_AXIS_tready),
        .Q(acc_valid_in),
        .SR(p_0_in));
  axis_dsp_mac_0_axis_dsp_mac_slave_controller_0_0 slave_controller_0
       (.ACLK(ACLK),
        .D(xlslice_0_Dout),
        .E(S_AXIS_tready),
        .M_AXIS_tdata(M_AXIS_tdata),
        .M_AXIS_tready(M_AXIS_tready),
        .M_AXIS_tvalid(M_AXIS_tvalid),
        .Q(acc_valid_in),
        .SR(p_0_in));
  (* CHECK_LICENSE_TYPE = "axis_dsp_mac_util_vector_logic_0_0,util_vector_logic_v2_0_1_util_vector_logic,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "util_vector_logic_v2_0_1_util_vector_logic,Vivado 2020.1" *) 
  axis_dsp_mac_0_axis_dsp_mac_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(ARESETN),
        .Res(util_vector_logic_0_Res));
  (* CHECK_LICENSE_TYPE = "axis_dsp_mac_xbip_dsp48_macro_0_0,xbip_dsp48_macro_v3_0_17,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "xbip_dsp48_macro_v3_0_17,Vivado 2020.1" *) 
  axis_dsp_mac_0_axis_dsp_mac_xbip_dsp48_macro_0_0 xbip_dsp48_macro_0
       (.A(A),
        .B(B),
        .C(C),
        .CE(S_AXIS_tready),
        .CLK(ACLK),
        .P(Din),
        .SCLR(util_vector_logic_0_Res),
        .SEL(master_controller_0_mac_sel_out));
  (* CHECK_LICENSE_TYPE = "axis_dsp_mac_xlslice_0_0,xlslice_v1_0_2_xlslice,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "xlslice_v1_0_2_xlslice,Vivado 2020.1" *) 
  axis_dsp_mac_0_axis_dsp_mac_xlslice_0_0 xlslice_0
       (.Din(Din),
        .Dout(xlslice_0_Dout));
endmodule

(* ORIG_REF_NAME = "axis_dsp_mac_master_controller_0_0" *) 
module axis_dsp_mac_0_axis_dsp_mac_master_controller_0_0
   (SR,
    SEL,
    D,
    Q,
    \s_B_reg_out_reg[7] ,
    \s_C_reg_out_reg[31] ,
    E,
    S_AXIS_tvalid,
    ACLK,
    S_AXIS_tlast,
    ARESETN,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_tdata,
    bias);
  output [0:0]SR;
  output [0:0]SEL;
  output [0:0]D;
  output [7:0]Q;
  output [7:0]\s_B_reg_out_reg[7] ;
  output [31:0]\s_C_reg_out_reg[31] ;
  input [0:0]E;
  input S_AXIS_tvalid;
  input ACLK;
  input S_AXIS_tlast;
  input ARESETN;
  input M_AXIS_tready;
  input M_AXIS_tvalid;
  input [15:0]S_AXIS_tdata;
  input [31:0]bias;

  wire ACLK;
  wire ARESETN;
  wire [0:0]D;
  wire [0:0]E;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [7:0]Q;
  wire [0:0]SEL;
  wire [0:0]SR;
  wire [15:0]S_AXIS_tdata;
  wire S_AXIS_tlast;
  wire S_AXIS_tvalid;
  wire [31:0]bias;
  wire [7:0]\s_B_reg_out_reg[7] ;
  wire [31:0]\s_C_reg_out_reg[31] ;

  axis_dsp_mac_0_master_controller U0
       (.ACLK(ACLK),
        .ARESETN(ARESETN),
        .D(D),
        .E(E),
        .M_AXIS_tready(M_AXIS_tready),
        .M_AXIS_tvalid(M_AXIS_tvalid),
        .Q(Q),
        .SEL(SEL),
        .SR(SR),
        .S_AXIS_tdata(S_AXIS_tdata),
        .S_AXIS_tlast(S_AXIS_tlast),
        .S_AXIS_tvalid(S_AXIS_tvalid),
        .bias(bias),
        .\s_B_reg_out_reg[7]_0 (\s_B_reg_out_reg[7] ),
        .\s_C_reg_out_reg[31]_0 (\s_C_reg_out_reg[31] ));
endmodule

(* ORIG_REF_NAME = "axis_dsp_mac_shift_reg_0_0" *) 
module axis_dsp_mac_0_axis_dsp_mac_shift_reg_0_0
   (Q,
    SR,
    E,
    D,
    ACLK);
  output [0:0]Q;
  input [0:0]SR;
  input [0:0]E;
  input [0:0]D;
  input ACLK;

  wire ACLK;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SR;

  axis_dsp_mac_0_shift_reg U0
       (.ACLK(ACLK),
        .D(D),
        .E(E),
        .Q(Q),
        .SR(SR));
endmodule

(* ORIG_REF_NAME = "axis_dsp_mac_slave_controller_0_0" *) 
module axis_dsp_mac_0_axis_dsp_mac_slave_controller_0_0
   (M_AXIS_tvalid,
    E,
    M_AXIS_tdata,
    SR,
    Q,
    ACLK,
    M_AXIS_tready,
    D);
  output M_AXIS_tvalid;
  output [0:0]E;
  output [31:0]M_AXIS_tdata;
  input [0:0]SR;
  input [0:0]Q;
  input ACLK;
  input M_AXIS_tready;
  input [31:0]D;

  wire ACLK;
  wire [31:0]D;
  wire [0:0]E;
  wire [31:0]M_AXIS_tdata;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [0:0]Q;
  wire [0:0]SR;

  axis_dsp_mac_0_slave_controller U0
       (.ACLK(ACLK),
        .D(D),
        .E(E),
        .M_AXIS_tdata(M_AXIS_tdata),
        .M_AXIS_tready(M_AXIS_tready),
        .M_AXIS_tvalid(M_AXIS_tvalid),
        .Q(Q),
        .SR(SR));
endmodule

(* CHECK_LICENSE_TYPE = "axis_dsp_mac_util_vector_logic_0_0,util_vector_logic_v2_0_1_util_vector_logic,{}" *) (* ORIG_REF_NAME = "axis_dsp_mac_util_vector_logic_0_0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "util_vector_logic_v2_0_1_util_vector_logic,Vivado 2020.1" *) 
module axis_dsp_mac_0_axis_dsp_mac_util_vector_logic_0_0
   (Op1,
    Res);
  input [0:0]Op1;
  output [0:0]Res;

  wire [0:0]Op1;
  wire [0:0]Res;

  LUT1 #(
    .INIT(2'h1)) 
    \Res[0]_INST_0 
       (.I0(Op1),
        .O(Res));
endmodule

(* CHECK_LICENSE_TYPE = "axis_dsp_mac_xbip_dsp48_macro_0_0,xbip_dsp48_macro_v3_0_17,{}" *) (* ORIG_REF_NAME = "axis_dsp_mac_xbip_dsp48_macro_0_0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "xbip_dsp48_macro_v3_0_17,Vivado 2020.1" *) 
module axis_dsp_mac_0_axis_dsp_mac_xbip_dsp48_macro_0_0
   (CLK,
    CE,
    SCLR,
    SEL,
    A,
    B,
    C,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:pcout_intf:carrycascout_intf:carryout_intf:bcout_intf:acout_intf:concat_intf:d_intf:c_intf:b_intf:a_intf:bcin_intf:acin_intf:pcin_intf:carryin_intf:carrycascin_intf:sel_intf, ASSOCIATED_RESET SCLR:SCLRD:SCLRA:SCLRB:SCLRCONCAT:SCLRC:SCLRM:SCLRP:SCLRSEL, ASSOCIATED_CLKEN CE:CED:CED1:CED2:CED3:CEA:CEA1:CEA2:CEA3:CEA4:CEB:CEB1:CEB2:CEB3:CEB4:CECONCAT:CECONCAT3:CECONCAT4:CECONCAT5:CEC:CEC1:CEC2:CEC3:CEC4:CEC5:CEM:CEP:CESEL:CESEL1:CESEL2:CESEL3:CESEL4:CESEL5, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN axis_dsp_mac_ACLK_0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_LOW" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 sel_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME sel_intf, LAYERED_METADATA undef" *) input [0:0]SEL;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [7:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [7:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 c_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME c_intf, LAYERED_METADATA undef" *) input [31:0]C;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency fractwidth format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}} DATA_WIDTH 48}" *) output [47:0]P;

  wire [7:0]A;
  wire [7:0]B;
  wire [31:0]C;
  wire CE;
  wire CLK;
  wire [47:0]P;
  wire SCLR;
  wire [0:0]SEL;
  wire NLW_U0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_U0_CARRYOUT_UNCONNECTED;
  wire [29:0]NLW_U0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_U0_BCOUT_UNCONNECTED;
  wire [47:0]NLW_U0_PCOUT_UNCONNECTED;

  (* C_A_WIDTH = "8" *) 
  (* C_B_WIDTH = "8" *) 
  (* C_CONCAT_WIDTH = "48" *) 
  (* C_CONSTANT_1 = "1" *) 
  (* C_C_WIDTH = "32" *) 
  (* C_D_WIDTH = "18" *) 
  (* C_HAS_A = "1" *) 
  (* C_HAS_ACIN = "0" *) 
  (* C_HAS_ACOUT = "0" *) 
  (* C_HAS_B = "1" *) 
  (* C_HAS_BCIN = "0" *) 
  (* C_HAS_BCOUT = "0" *) 
  (* C_HAS_C = "1" *) 
  (* C_HAS_CARRYCASCIN = "0" *) 
  (* C_HAS_CARRYCASCOUT = "0" *) 
  (* C_HAS_CARRYIN = "0" *) 
  (* C_HAS_CARRYOUT = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_CEA = "0" *) 
  (* C_HAS_CEB = "0" *) 
  (* C_HAS_CEC = "0" *) 
  (* C_HAS_CECONCAT = "0" *) 
  (* C_HAS_CED = "0" *) 
  (* C_HAS_CEM = "0" *) 
  (* C_HAS_CEP = "0" *) 
  (* C_HAS_CESEL = "0" *) 
  (* C_HAS_CONCAT = "0" *) 
  (* C_HAS_D = "0" *) 
  (* C_HAS_INDEP_CE = "0" *) 
  (* C_HAS_INDEP_SCLR = "0" *) 
  (* C_HAS_PCIN = "0" *) 
  (* C_HAS_PCOUT = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SCLRA = "0" *) 
  (* C_HAS_SCLRB = "0" *) 
  (* C_HAS_SCLRC = "0" *) 
  (* C_HAS_SCLRCONCAT = "0" *) 
  (* C_HAS_SCLRD = "0" *) 
  (* C_HAS_SCLRM = "0" *) 
  (* C_HAS_SCLRP = "0" *) 
  (* C_HAS_SCLRSEL = "0" *) 
  (* C_LATENCY = "-1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_OPMODES = "000000000010010100000000,000000000011010100000000" *) 
  (* C_P_LSB = "0" *) 
  (* C_P_MSB = "47" *) 
  (* C_REG_CONFIG = "00000000000011100111100111100100" *) 
  (* C_SEL_WIDTH = "1" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  axis_dsp_mac_0_xbip_dsp48_macro_v3_0_17 U0
       (.A(A),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_U0_ACOUT_UNCONNECTED[29:0]),
        .B(B),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_U0_BCOUT_UNCONNECTED[17:0]),
        .C(C),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_U0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYOUT(NLW_U0_CARRYOUT_UNCONNECTED),
        .CE(CE),
        .CEA(1'b1),
        .CEA1(1'b1),
        .CEA2(1'b1),
        .CEA3(1'b1),
        .CEA4(1'b1),
        .CEB(1'b1),
        .CEB1(1'b1),
        .CEB2(1'b1),
        .CEB3(1'b1),
        .CEB4(1'b1),
        .CEC(1'b1),
        .CEC1(1'b1),
        .CEC2(1'b1),
        .CEC3(1'b1),
        .CEC4(1'b1),
        .CEC5(1'b1),
        .CECONCAT(1'b1),
        .CECONCAT3(1'b1),
        .CECONCAT4(1'b1),
        .CECONCAT5(1'b1),
        .CED(1'b1),
        .CED1(1'b1),
        .CED2(1'b1),
        .CED3(1'b1),
        .CEM(1'b1),
        .CEP(1'b1),
        .CESEL(1'b1),
        .CESEL1(1'b1),
        .CESEL2(1'b1),
        .CESEL3(1'b1),
        .CESEL4(1'b1),
        .CESEL5(1'b1),
        .CLK(CLK),
        .CONCAT({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .P(P),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_U0_PCOUT_UNCONNECTED[47:0]),
        .SCLR(SCLR),
        .SCLRA(1'b0),
        .SCLRB(1'b0),
        .SCLRC(1'b0),
        .SCLRCONCAT(1'b0),
        .SCLRD(1'b0),
        .SCLRM(1'b0),
        .SCLRP(1'b0),
        .SCLRSEL(1'b0),
        .SEL(SEL));
endmodule

(* CHECK_LICENSE_TYPE = "axis_dsp_mac_xlslice_0_0,xlslice_v1_0_2_xlslice,{}" *) (* ORIG_REF_NAME = "axis_dsp_mac_xlslice_0_0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "xlslice_v1_0_2_xlslice,Vivado 2020.1" *) 
module axis_dsp_mac_0_axis_dsp_mac_xlslice_0_0
   (Din,
    Dout);
  input [47:0]Din;
  output [31:0]Dout;

  wire [47:0]Din;

  assign Dout[31:0] = Din[31:0];
endmodule

(* ORIG_REF_NAME = "master_controller" *) 
module axis_dsp_mac_0_master_controller
   (SR,
    SEL,
    D,
    Q,
    \s_B_reg_out_reg[7]_0 ,
    \s_C_reg_out_reg[31]_0 ,
    E,
    S_AXIS_tvalid,
    ACLK,
    S_AXIS_tlast,
    ARESETN,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_tdata,
    bias);
  output [0:0]SR;
  output [0:0]SEL;
  output [0:0]D;
  output [7:0]Q;
  output [7:0]\s_B_reg_out_reg[7]_0 ;
  output [31:0]\s_C_reg_out_reg[31]_0 ;
  input [0:0]E;
  input S_AXIS_tvalid;
  input ACLK;
  input S_AXIS_tlast;
  input ARESETN;
  input M_AXIS_tready;
  input M_AXIS_tvalid;
  input [15:0]S_AXIS_tdata;
  input [31:0]bias;

  wire ACLK;
  wire ARESETN;
  wire [0:0]D;
  wire [0:0]E;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [7:0]Q;
  wire [0:0]SEL;
  wire [0:0]SR;
  wire [15:0]S_AXIS_tdata;
  wire S_AXIS_tlast;
  wire S_AXIS_tvalid;
  wire [31:0]bias;
  wire [7:0]\s_B_reg_out_reg[7]_0 ;
  wire [31:0]\s_C_reg_out_reg[31]_0 ;
  wire [31:0]s_bias_in_reg_out;
  wire [15:0]s_data_in_reg_out;
  wire s_expected_bias_reg_out;
  wire s_expected_bias_reg_out_i_1_n_0;
  wire s_last_in_reg_out;
  wire [15:0]s_muxed_data;
  wire s_valid_in_reg_out;
  wire s_valid_tlast_reg_out0;

  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[0]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[0]),
        .O(s_muxed_data[0]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[1]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[1]),
        .O(s_muxed_data[1]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[2]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[2]),
        .O(s_muxed_data[2]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[3]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[3]),
        .O(s_muxed_data[3]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[4]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[4]),
        .O(s_muxed_data[4]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[5]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[5]),
        .O(s_muxed_data[5]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[6]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[6]),
        .O(s_muxed_data[6]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_A_reg_out[7]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[7]),
        .O(s_muxed_data[7]));
  FDRE \s_A_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE \s_A_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE \s_A_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE \s_A_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE \s_A_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE \s_A_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE \s_A_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE \s_A_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[7]),
        .Q(Q[7]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[0]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[8]),
        .O(s_muxed_data[8]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[1]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[9]),
        .O(s_muxed_data[9]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[2]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[10]),
        .O(s_muxed_data[10]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[3]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[11]),
        .O(s_muxed_data[11]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[4]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[12]),
        .O(s_muxed_data[12]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[5]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[13]),
        .O(s_muxed_data[13]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[6]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[14]),
        .O(s_muxed_data[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \s_B_reg_out[7]_i_1 
       (.I0(s_valid_in_reg_out),
        .I1(s_data_in_reg_out[15]),
        .O(s_muxed_data[15]));
  FDRE \s_B_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[8]),
        .Q(\s_B_reg_out_reg[7]_0 [0]),
        .R(SR));
  FDRE \s_B_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[9]),
        .Q(\s_B_reg_out_reg[7]_0 [1]),
        .R(SR));
  FDRE \s_B_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[10]),
        .Q(\s_B_reg_out_reg[7]_0 [2]),
        .R(SR));
  FDRE \s_B_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[11]),
        .Q(\s_B_reg_out_reg[7]_0 [3]),
        .R(SR));
  FDRE \s_B_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[12]),
        .Q(\s_B_reg_out_reg[7]_0 [4]),
        .R(SR));
  FDRE \s_B_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[13]),
        .Q(\s_B_reg_out_reg[7]_0 [5]),
        .R(SR));
  FDRE \s_B_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[14]),
        .Q(\s_B_reg_out_reg[7]_0 [6]),
        .R(SR));
  FDRE \s_B_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(s_muxed_data[15]),
        .Q(\s_B_reg_out_reg[7]_0 [7]),
        .R(SR));
  FDRE \s_C_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[0]),
        .Q(\s_C_reg_out_reg[31]_0 [0]),
        .R(SR));
  FDRE \s_C_reg_out_reg[10] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[10]),
        .Q(\s_C_reg_out_reg[31]_0 [10]),
        .R(SR));
  FDRE \s_C_reg_out_reg[11] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[11]),
        .Q(\s_C_reg_out_reg[31]_0 [11]),
        .R(SR));
  FDRE \s_C_reg_out_reg[12] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[12]),
        .Q(\s_C_reg_out_reg[31]_0 [12]),
        .R(SR));
  FDRE \s_C_reg_out_reg[13] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[13]),
        .Q(\s_C_reg_out_reg[31]_0 [13]),
        .R(SR));
  FDRE \s_C_reg_out_reg[14] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[14]),
        .Q(\s_C_reg_out_reg[31]_0 [14]),
        .R(SR));
  FDRE \s_C_reg_out_reg[15] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[15]),
        .Q(\s_C_reg_out_reg[31]_0 [15]),
        .R(SR));
  FDRE \s_C_reg_out_reg[16] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[16]),
        .Q(\s_C_reg_out_reg[31]_0 [16]),
        .R(SR));
  FDRE \s_C_reg_out_reg[17] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[17]),
        .Q(\s_C_reg_out_reg[31]_0 [17]),
        .R(SR));
  FDRE \s_C_reg_out_reg[18] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[18]),
        .Q(\s_C_reg_out_reg[31]_0 [18]),
        .R(SR));
  FDRE \s_C_reg_out_reg[19] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[19]),
        .Q(\s_C_reg_out_reg[31]_0 [19]),
        .R(SR));
  FDRE \s_C_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[1]),
        .Q(\s_C_reg_out_reg[31]_0 [1]),
        .R(SR));
  FDRE \s_C_reg_out_reg[20] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[20]),
        .Q(\s_C_reg_out_reg[31]_0 [20]),
        .R(SR));
  FDRE \s_C_reg_out_reg[21] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[21]),
        .Q(\s_C_reg_out_reg[31]_0 [21]),
        .R(SR));
  FDRE \s_C_reg_out_reg[22] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[22]),
        .Q(\s_C_reg_out_reg[31]_0 [22]),
        .R(SR));
  FDRE \s_C_reg_out_reg[23] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[23]),
        .Q(\s_C_reg_out_reg[31]_0 [23]),
        .R(SR));
  FDRE \s_C_reg_out_reg[24] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[24]),
        .Q(\s_C_reg_out_reg[31]_0 [24]),
        .R(SR));
  FDRE \s_C_reg_out_reg[25] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[25]),
        .Q(\s_C_reg_out_reg[31]_0 [25]),
        .R(SR));
  FDRE \s_C_reg_out_reg[26] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[26]),
        .Q(\s_C_reg_out_reg[31]_0 [26]),
        .R(SR));
  FDRE \s_C_reg_out_reg[27] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[27]),
        .Q(\s_C_reg_out_reg[31]_0 [27]),
        .R(SR));
  FDRE \s_C_reg_out_reg[28] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[28]),
        .Q(\s_C_reg_out_reg[31]_0 [28]),
        .R(SR));
  FDRE \s_C_reg_out_reg[29] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[29]),
        .Q(\s_C_reg_out_reg[31]_0 [29]),
        .R(SR));
  FDRE \s_C_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[2]),
        .Q(\s_C_reg_out_reg[31]_0 [2]),
        .R(SR));
  FDRE \s_C_reg_out_reg[30] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[30]),
        .Q(\s_C_reg_out_reg[31]_0 [30]),
        .R(SR));
  FDRE \s_C_reg_out_reg[31] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[31]),
        .Q(\s_C_reg_out_reg[31]_0 [31]),
        .R(SR));
  FDRE \s_C_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[3]),
        .Q(\s_C_reg_out_reg[31]_0 [3]),
        .R(SR));
  FDRE \s_C_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[4]),
        .Q(\s_C_reg_out_reg[31]_0 [4]),
        .R(SR));
  FDRE \s_C_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[5]),
        .Q(\s_C_reg_out_reg[31]_0 [5]),
        .R(SR));
  FDRE \s_C_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[6]),
        .Q(\s_C_reg_out_reg[31]_0 [6]),
        .R(SR));
  FDRE \s_C_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[7]),
        .Q(\s_C_reg_out_reg[31]_0 [7]),
        .R(SR));
  FDRE \s_C_reg_out_reg[8] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[8]),
        .Q(\s_C_reg_out_reg[31]_0 [8]),
        .R(SR));
  FDRE \s_C_reg_out_reg[9] 
       (.C(ACLK),
        .CE(E),
        .D(s_bias_in_reg_out[9]),
        .Q(\s_C_reg_out_reg[31]_0 [9]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \s_acc_reg_out[31]_i_1 
       (.I0(ARESETN),
        .O(SR));
  FDRE \s_bias_in_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(bias[0]),
        .Q(s_bias_in_reg_out[0]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[10] 
       (.C(ACLK),
        .CE(E),
        .D(bias[10]),
        .Q(s_bias_in_reg_out[10]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[11] 
       (.C(ACLK),
        .CE(E),
        .D(bias[11]),
        .Q(s_bias_in_reg_out[11]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[12] 
       (.C(ACLK),
        .CE(E),
        .D(bias[12]),
        .Q(s_bias_in_reg_out[12]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[13] 
       (.C(ACLK),
        .CE(E),
        .D(bias[13]),
        .Q(s_bias_in_reg_out[13]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[14] 
       (.C(ACLK),
        .CE(E),
        .D(bias[14]),
        .Q(s_bias_in_reg_out[14]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[15] 
       (.C(ACLK),
        .CE(E),
        .D(bias[15]),
        .Q(s_bias_in_reg_out[15]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[16] 
       (.C(ACLK),
        .CE(E),
        .D(bias[16]),
        .Q(s_bias_in_reg_out[16]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[17] 
       (.C(ACLK),
        .CE(E),
        .D(bias[17]),
        .Q(s_bias_in_reg_out[17]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[18] 
       (.C(ACLK),
        .CE(E),
        .D(bias[18]),
        .Q(s_bias_in_reg_out[18]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[19] 
       (.C(ACLK),
        .CE(E),
        .D(bias[19]),
        .Q(s_bias_in_reg_out[19]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(bias[1]),
        .Q(s_bias_in_reg_out[1]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[20] 
       (.C(ACLK),
        .CE(E),
        .D(bias[20]),
        .Q(s_bias_in_reg_out[20]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[21] 
       (.C(ACLK),
        .CE(E),
        .D(bias[21]),
        .Q(s_bias_in_reg_out[21]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[22] 
       (.C(ACLK),
        .CE(E),
        .D(bias[22]),
        .Q(s_bias_in_reg_out[22]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[23] 
       (.C(ACLK),
        .CE(E),
        .D(bias[23]),
        .Q(s_bias_in_reg_out[23]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[24] 
       (.C(ACLK),
        .CE(E),
        .D(bias[24]),
        .Q(s_bias_in_reg_out[24]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[25] 
       (.C(ACLK),
        .CE(E),
        .D(bias[25]),
        .Q(s_bias_in_reg_out[25]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[26] 
       (.C(ACLK),
        .CE(E),
        .D(bias[26]),
        .Q(s_bias_in_reg_out[26]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[27] 
       (.C(ACLK),
        .CE(E),
        .D(bias[27]),
        .Q(s_bias_in_reg_out[27]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[28] 
       (.C(ACLK),
        .CE(E),
        .D(bias[28]),
        .Q(s_bias_in_reg_out[28]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[29] 
       (.C(ACLK),
        .CE(E),
        .D(bias[29]),
        .Q(s_bias_in_reg_out[29]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(bias[2]),
        .Q(s_bias_in_reg_out[2]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[30] 
       (.C(ACLK),
        .CE(E),
        .D(bias[30]),
        .Q(s_bias_in_reg_out[30]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[31] 
       (.C(ACLK),
        .CE(E),
        .D(bias[31]),
        .Q(s_bias_in_reg_out[31]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(bias[3]),
        .Q(s_bias_in_reg_out[3]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(bias[4]),
        .Q(s_bias_in_reg_out[4]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(bias[5]),
        .Q(s_bias_in_reg_out[5]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(bias[6]),
        .Q(s_bias_in_reg_out[6]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(bias[7]),
        .Q(s_bias_in_reg_out[7]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[8] 
       (.C(ACLK),
        .CE(E),
        .D(bias[8]),
        .Q(s_bias_in_reg_out[8]),
        .R(SR));
  FDRE \s_bias_in_reg_out_reg[9] 
       (.C(ACLK),
        .CE(E),
        .D(bias[9]),
        .Q(s_bias_in_reg_out[9]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[0]),
        .Q(s_data_in_reg_out[0]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[10] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[10]),
        .Q(s_data_in_reg_out[10]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[11] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[11]),
        .Q(s_data_in_reg_out[11]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[12] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[12]),
        .Q(s_data_in_reg_out[12]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[13] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[13]),
        .Q(s_data_in_reg_out[13]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[14] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[14]),
        .Q(s_data_in_reg_out[14]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[15] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[15]),
        .Q(s_data_in_reg_out[15]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[1]),
        .Q(s_data_in_reg_out[1]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[2]),
        .Q(s_data_in_reg_out[2]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[3]),
        .Q(s_data_in_reg_out[3]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[4]),
        .Q(s_data_in_reg_out[4]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[5]),
        .Q(s_data_in_reg_out[5]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[6]),
        .Q(s_data_in_reg_out[6]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[7]),
        .Q(s_data_in_reg_out[7]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[8] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[8]),
        .Q(s_data_in_reg_out[8]),
        .R(SR));
  FDRE \s_data_in_reg_out_reg[9] 
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tdata[9]),
        .Q(s_data_in_reg_out[9]),
        .R(SR));
  LUT6 #(
    .INIT(64'hFBF040F0FFFFFFFF)) 
    s_expected_bias_reg_out_i_1
       (.I0(M_AXIS_tready),
        .I1(M_AXIS_tvalid),
        .I2(s_expected_bias_reg_out),
        .I3(s_valid_in_reg_out),
        .I4(s_last_in_reg_out),
        .I5(ARESETN),
        .O(s_expected_bias_reg_out_i_1_n_0));
  FDRE s_expected_bias_reg_out_reg
       (.C(ACLK),
        .CE(1'b1),
        .D(s_expected_bias_reg_out_i_1_n_0),
        .Q(s_expected_bias_reg_out),
        .R(1'b0));
  FDRE s_last_in_reg_out_reg
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tlast),
        .Q(s_last_in_reg_out),
        .R(SR));
  FDRE s_sel_reg_out_reg
       (.C(ACLK),
        .CE(E),
        .D(s_expected_bias_reg_out),
        .Q(SEL),
        .R(SR));
  FDRE s_valid_in_reg_out_reg
       (.C(ACLK),
        .CE(E),
        .D(S_AXIS_tvalid),
        .Q(s_valid_in_reg_out),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    s_valid_tlast_reg_out_i_1
       (.I0(s_valid_in_reg_out),
        .I1(s_last_in_reg_out),
        .O(s_valid_tlast_reg_out0));
  FDRE s_valid_tlast_reg_out_reg
       (.C(ACLK),
        .CE(E),
        .D(s_valid_tlast_reg_out0),
        .Q(D),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "shift_reg" *) 
module axis_dsp_mac_0_shift_reg
   (Q,
    SR,
    E,
    ACLK,
    D);
  output [0:0]Q;
  input [0:0]SR;
  input [0:0]E;
  input ACLK;
  input [0:0]D;

  wire ACLK;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SR;
  wire [3:1]p_1_in;

  FDRE \s_shift_reg_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(D),
        .Q(p_1_in[1]),
        .R(SR));
  FDRE \s_shift_reg_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(p_1_in[1]),
        .Q(p_1_in[2]),
        .R(SR));
  FDRE \s_shift_reg_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(p_1_in[2]),
        .Q(p_1_in[3]),
        .R(SR));
  FDRE \s_shift_reg_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(p_1_in[3]),
        .Q(Q),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "slave_controller" *) 
module axis_dsp_mac_0_slave_controller
   (M_AXIS_tvalid,
    E,
    M_AXIS_tdata,
    SR,
    Q,
    ACLK,
    M_AXIS_tready,
    D);
  output M_AXIS_tvalid;
  output [0:0]E;
  output [31:0]M_AXIS_tdata;
  input [0:0]SR;
  input [0:0]Q;
  input ACLK;
  input M_AXIS_tready;
  input [31:0]D;

  wire ACLK;
  wire [31:0]D;
  wire [0:0]E;
  wire [31:0]M_AXIS_tdata;
  wire M_AXIS_tready;
  wire M_AXIS_tvalid;
  wire [0:0]Q;
  wire [0:0]SR;

  LUT2 #(
    .INIT(4'hB)) 
    S_AXIS_tready_INST_0
       (.I0(M_AXIS_tready),
        .I1(M_AXIS_tvalid),
        .O(E));
  FDRE \s_acc_reg_out_reg[0] 
       (.C(ACLK),
        .CE(E),
        .D(D[0]),
        .Q(M_AXIS_tdata[0]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[10] 
       (.C(ACLK),
        .CE(E),
        .D(D[10]),
        .Q(M_AXIS_tdata[10]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[11] 
       (.C(ACLK),
        .CE(E),
        .D(D[11]),
        .Q(M_AXIS_tdata[11]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[12] 
       (.C(ACLK),
        .CE(E),
        .D(D[12]),
        .Q(M_AXIS_tdata[12]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[13] 
       (.C(ACLK),
        .CE(E),
        .D(D[13]),
        .Q(M_AXIS_tdata[13]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[14] 
       (.C(ACLK),
        .CE(E),
        .D(D[14]),
        .Q(M_AXIS_tdata[14]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[15] 
       (.C(ACLK),
        .CE(E),
        .D(D[15]),
        .Q(M_AXIS_tdata[15]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[16] 
       (.C(ACLK),
        .CE(E),
        .D(D[16]),
        .Q(M_AXIS_tdata[16]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[17] 
       (.C(ACLK),
        .CE(E),
        .D(D[17]),
        .Q(M_AXIS_tdata[17]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[18] 
       (.C(ACLK),
        .CE(E),
        .D(D[18]),
        .Q(M_AXIS_tdata[18]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[19] 
       (.C(ACLK),
        .CE(E),
        .D(D[19]),
        .Q(M_AXIS_tdata[19]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[1] 
       (.C(ACLK),
        .CE(E),
        .D(D[1]),
        .Q(M_AXIS_tdata[1]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[20] 
       (.C(ACLK),
        .CE(E),
        .D(D[20]),
        .Q(M_AXIS_tdata[20]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[21] 
       (.C(ACLK),
        .CE(E),
        .D(D[21]),
        .Q(M_AXIS_tdata[21]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[22] 
       (.C(ACLK),
        .CE(E),
        .D(D[22]),
        .Q(M_AXIS_tdata[22]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[23] 
       (.C(ACLK),
        .CE(E),
        .D(D[23]),
        .Q(M_AXIS_tdata[23]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[24] 
       (.C(ACLK),
        .CE(E),
        .D(D[24]),
        .Q(M_AXIS_tdata[24]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[25] 
       (.C(ACLK),
        .CE(E),
        .D(D[25]),
        .Q(M_AXIS_tdata[25]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[26] 
       (.C(ACLK),
        .CE(E),
        .D(D[26]),
        .Q(M_AXIS_tdata[26]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[27] 
       (.C(ACLK),
        .CE(E),
        .D(D[27]),
        .Q(M_AXIS_tdata[27]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[28] 
       (.C(ACLK),
        .CE(E),
        .D(D[28]),
        .Q(M_AXIS_tdata[28]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[29] 
       (.C(ACLK),
        .CE(E),
        .D(D[29]),
        .Q(M_AXIS_tdata[29]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[2] 
       (.C(ACLK),
        .CE(E),
        .D(D[2]),
        .Q(M_AXIS_tdata[2]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[30] 
       (.C(ACLK),
        .CE(E),
        .D(D[30]),
        .Q(M_AXIS_tdata[30]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[31] 
       (.C(ACLK),
        .CE(E),
        .D(D[31]),
        .Q(M_AXIS_tdata[31]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[3] 
       (.C(ACLK),
        .CE(E),
        .D(D[3]),
        .Q(M_AXIS_tdata[3]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[4] 
       (.C(ACLK),
        .CE(E),
        .D(D[4]),
        .Q(M_AXIS_tdata[4]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[5] 
       (.C(ACLK),
        .CE(E),
        .D(D[5]),
        .Q(M_AXIS_tdata[5]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[6] 
       (.C(ACLK),
        .CE(E),
        .D(D[6]),
        .Q(M_AXIS_tdata[6]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[7] 
       (.C(ACLK),
        .CE(E),
        .D(D[7]),
        .Q(M_AXIS_tdata[7]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[8] 
       (.C(ACLK),
        .CE(E),
        .D(D[8]),
        .Q(M_AXIS_tdata[8]),
        .R(SR));
  FDRE \s_acc_reg_out_reg[9] 
       (.C(ACLK),
        .CE(E),
        .D(D[9]),
        .Q(M_AXIS_tdata[9]),
        .R(SR));
  FDRE s_acc_valid_reg_out_reg
       (.C(ACLK),
        .CE(E),
        .D(Q),
        .Q(M_AXIS_tvalid),
        .R(SR));
endmodule

(* C_A_WIDTH = "8" *) (* C_B_WIDTH = "8" *) (* C_CONCAT_WIDTH = "48" *) 
(* C_CONSTANT_1 = "1" *) (* C_C_WIDTH = "32" *) (* C_D_WIDTH = "18" *) 
(* C_HAS_A = "1" *) (* C_HAS_ACIN = "0" *) (* C_HAS_ACOUT = "0" *) 
(* C_HAS_B = "1" *) (* C_HAS_BCIN = "0" *) (* C_HAS_BCOUT = "0" *) 
(* C_HAS_C = "1" *) (* C_HAS_CARRYCASCIN = "0" *) (* C_HAS_CARRYCASCOUT = "0" *) 
(* C_HAS_CARRYIN = "0" *) (* C_HAS_CARRYOUT = "0" *) (* C_HAS_CE = "1" *) 
(* C_HAS_CEA = "0" *) (* C_HAS_CEB = "0" *) (* C_HAS_CEC = "0" *) 
(* C_HAS_CECONCAT = "0" *) (* C_HAS_CED = "0" *) (* C_HAS_CEM = "0" *) 
(* C_HAS_CEP = "0" *) (* C_HAS_CESEL = "0" *) (* C_HAS_CONCAT = "0" *) 
(* C_HAS_D = "0" *) (* C_HAS_INDEP_CE = "0" *) (* C_HAS_INDEP_SCLR = "0" *) 
(* C_HAS_PCIN = "0" *) (* C_HAS_PCOUT = "0" *) (* C_HAS_SCLR = "1" *) 
(* C_HAS_SCLRA = "0" *) (* C_HAS_SCLRB = "0" *) (* C_HAS_SCLRC = "0" *) 
(* C_HAS_SCLRCONCAT = "0" *) (* C_HAS_SCLRD = "0" *) (* C_HAS_SCLRM = "0" *) 
(* C_HAS_SCLRP = "0" *) (* C_HAS_SCLRSEL = "0" *) (* C_LATENCY = "-1" *) 
(* C_MODEL_TYPE = "0" *) (* C_OPMODES = "000000000010010100000000,000000000011010100000000" *) (* C_P_LSB = "0" *) 
(* C_P_MSB = "47" *) (* C_REG_CONFIG = "00000000000011100111100111100100" *) (* C_SEL_WIDTH = "1" *) 
(* C_TEST_CORE = "0" *) (* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "zynq" *) 
(* ORIG_REF_NAME = "xbip_dsp48_macro_v3_0_17" *) (* downgradeipidentifiedwarnings = "yes" *) 
module axis_dsp_mac_0_xbip_dsp48_macro_v3_0_17
   (CLK,
    CE,
    SCLR,
    SEL,
    CARRYCASCIN,
    CARRYIN,
    PCIN,
    ACIN,
    BCIN,
    A,
    B,
    C,
    D,
    CONCAT,
    ACOUT,
    BCOUT,
    CARRYOUT,
    CARRYCASCOUT,
    PCOUT,
    P,
    CED,
    CED1,
    CED2,
    CED3,
    CEA,
    CEA1,
    CEA2,
    CEA3,
    CEA4,
    CEB,
    CEB1,
    CEB2,
    CEB3,
    CEB4,
    CECONCAT,
    CECONCAT3,
    CECONCAT4,
    CECONCAT5,
    CEC,
    CEC1,
    CEC2,
    CEC3,
    CEC4,
    CEC5,
    CEM,
    CEP,
    CESEL,
    CESEL1,
    CESEL2,
    CESEL3,
    CESEL4,
    CESEL5,
    SCLRD,
    SCLRA,
    SCLRB,
    SCLRCONCAT,
    SCLRC,
    SCLRM,
    SCLRP,
    SCLRSEL);
  input CLK;
  input CE;
  input SCLR;
  input [0:0]SEL;
  input CARRYCASCIN;
  input CARRYIN;
  input [47:0]PCIN;
  input [29:0]ACIN;
  input [17:0]BCIN;
  input [7:0]A;
  input [7:0]B;
  input [31:0]C;
  input [17:0]D;
  input [47:0]CONCAT;
  output [29:0]ACOUT;
  output [17:0]BCOUT;
  output CARRYOUT;
  output CARRYCASCOUT;
  output [47:0]PCOUT;
  output [47:0]P;
  input CED;
  input CED1;
  input CED2;
  input CED3;
  input CEA;
  input CEA1;
  input CEA2;
  input CEA3;
  input CEA4;
  input CEB;
  input CEB1;
  input CEB2;
  input CEB3;
  input CEB4;
  input CECONCAT;
  input CECONCAT3;
  input CECONCAT4;
  input CECONCAT5;
  input CEC;
  input CEC1;
  input CEC2;
  input CEC3;
  input CEC4;
  input CEC5;
  input CEM;
  input CEP;
  input CESEL;
  input CESEL1;
  input CESEL2;
  input CESEL3;
  input CESEL4;
  input CESEL5;
  input SCLRD;
  input SCLRA;
  input SCLRB;
  input SCLRCONCAT;
  input SCLRC;
  input SCLRM;
  input SCLRP;
  input SCLRSEL;

  wire \<const0> ;
  wire [7:0]A;
  wire [7:0]B;
  wire [31:0]C;
  wire CE;
  wire CLK;
  wire [47:0]P;
  wire SCLR;
  wire [0:0]SEL;
  wire NLW_i_synth_CARRYCASCOUT_UNCONNECTED;
  wire NLW_i_synth_CARRYOUT_UNCONNECTED;
  wire [29:0]NLW_i_synth_ACOUT_UNCONNECTED;
  wire [17:0]NLW_i_synth_BCOUT_UNCONNECTED;
  wire [47:0]NLW_i_synth_PCOUT_UNCONNECTED;

  assign ACOUT[29] = \<const0> ;
  assign ACOUT[28] = \<const0> ;
  assign ACOUT[27] = \<const0> ;
  assign ACOUT[26] = \<const0> ;
  assign ACOUT[25] = \<const0> ;
  assign ACOUT[24] = \<const0> ;
  assign ACOUT[23] = \<const0> ;
  assign ACOUT[22] = \<const0> ;
  assign ACOUT[21] = \<const0> ;
  assign ACOUT[20] = \<const0> ;
  assign ACOUT[19] = \<const0> ;
  assign ACOUT[18] = \<const0> ;
  assign ACOUT[17] = \<const0> ;
  assign ACOUT[16] = \<const0> ;
  assign ACOUT[15] = \<const0> ;
  assign ACOUT[14] = \<const0> ;
  assign ACOUT[13] = \<const0> ;
  assign ACOUT[12] = \<const0> ;
  assign ACOUT[11] = \<const0> ;
  assign ACOUT[10] = \<const0> ;
  assign ACOUT[9] = \<const0> ;
  assign ACOUT[8] = \<const0> ;
  assign ACOUT[7] = \<const0> ;
  assign ACOUT[6] = \<const0> ;
  assign ACOUT[5] = \<const0> ;
  assign ACOUT[4] = \<const0> ;
  assign ACOUT[3] = \<const0> ;
  assign ACOUT[2] = \<const0> ;
  assign ACOUT[1] = \<const0> ;
  assign ACOUT[0] = \<const0> ;
  assign BCOUT[17] = \<const0> ;
  assign BCOUT[16] = \<const0> ;
  assign BCOUT[15] = \<const0> ;
  assign BCOUT[14] = \<const0> ;
  assign BCOUT[13] = \<const0> ;
  assign BCOUT[12] = \<const0> ;
  assign BCOUT[11] = \<const0> ;
  assign BCOUT[10] = \<const0> ;
  assign BCOUT[9] = \<const0> ;
  assign BCOUT[8] = \<const0> ;
  assign BCOUT[7] = \<const0> ;
  assign BCOUT[6] = \<const0> ;
  assign BCOUT[5] = \<const0> ;
  assign BCOUT[4] = \<const0> ;
  assign BCOUT[3] = \<const0> ;
  assign BCOUT[2] = \<const0> ;
  assign BCOUT[1] = \<const0> ;
  assign BCOUT[0] = \<const0> ;
  assign CARRYCASCOUT = \<const0> ;
  assign CARRYOUT = \<const0> ;
  assign PCOUT[47] = \<const0> ;
  assign PCOUT[46] = \<const0> ;
  assign PCOUT[45] = \<const0> ;
  assign PCOUT[44] = \<const0> ;
  assign PCOUT[43] = \<const0> ;
  assign PCOUT[42] = \<const0> ;
  assign PCOUT[41] = \<const0> ;
  assign PCOUT[40] = \<const0> ;
  assign PCOUT[39] = \<const0> ;
  assign PCOUT[38] = \<const0> ;
  assign PCOUT[37] = \<const0> ;
  assign PCOUT[36] = \<const0> ;
  assign PCOUT[35] = \<const0> ;
  assign PCOUT[34] = \<const0> ;
  assign PCOUT[33] = \<const0> ;
  assign PCOUT[32] = \<const0> ;
  assign PCOUT[31] = \<const0> ;
  assign PCOUT[30] = \<const0> ;
  assign PCOUT[29] = \<const0> ;
  assign PCOUT[28] = \<const0> ;
  assign PCOUT[27] = \<const0> ;
  assign PCOUT[26] = \<const0> ;
  assign PCOUT[25] = \<const0> ;
  assign PCOUT[24] = \<const0> ;
  assign PCOUT[23] = \<const0> ;
  assign PCOUT[22] = \<const0> ;
  assign PCOUT[21] = \<const0> ;
  assign PCOUT[20] = \<const0> ;
  assign PCOUT[19] = \<const0> ;
  assign PCOUT[18] = \<const0> ;
  assign PCOUT[17] = \<const0> ;
  assign PCOUT[16] = \<const0> ;
  assign PCOUT[15] = \<const0> ;
  assign PCOUT[14] = \<const0> ;
  assign PCOUT[13] = \<const0> ;
  assign PCOUT[12] = \<const0> ;
  assign PCOUT[11] = \<const0> ;
  assign PCOUT[10] = \<const0> ;
  assign PCOUT[9] = \<const0> ;
  assign PCOUT[8] = \<const0> ;
  assign PCOUT[7] = \<const0> ;
  assign PCOUT[6] = \<const0> ;
  assign PCOUT[5] = \<const0> ;
  assign PCOUT[4] = \<const0> ;
  assign PCOUT[3] = \<const0> ;
  assign PCOUT[2] = \<const0> ;
  assign PCOUT[1] = \<const0> ;
  assign PCOUT[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_A_WIDTH = "8" *) 
  (* C_B_WIDTH = "8" *) 
  (* C_CONCAT_WIDTH = "48" *) 
  (* C_CONSTANT_1 = "1" *) 
  (* C_C_WIDTH = "32" *) 
  (* C_D_WIDTH = "18" *) 
  (* C_HAS_A = "1" *) 
  (* C_HAS_ACIN = "0" *) 
  (* C_HAS_ACOUT = "0" *) 
  (* C_HAS_B = "1" *) 
  (* C_HAS_BCIN = "0" *) 
  (* C_HAS_BCOUT = "0" *) 
  (* C_HAS_C = "1" *) 
  (* C_HAS_CARRYCASCIN = "0" *) 
  (* C_HAS_CARRYCASCOUT = "0" *) 
  (* C_HAS_CARRYIN = "0" *) 
  (* C_HAS_CARRYOUT = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_CEA = "0" *) 
  (* C_HAS_CEB = "0" *) 
  (* C_HAS_CEC = "0" *) 
  (* C_HAS_CECONCAT = "0" *) 
  (* C_HAS_CED = "0" *) 
  (* C_HAS_CEM = "0" *) 
  (* C_HAS_CEP = "0" *) 
  (* C_HAS_CESEL = "0" *) 
  (* C_HAS_CONCAT = "0" *) 
  (* C_HAS_D = "0" *) 
  (* C_HAS_INDEP_CE = "0" *) 
  (* C_HAS_INDEP_SCLR = "0" *) 
  (* C_HAS_PCIN = "0" *) 
  (* C_HAS_PCOUT = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SCLRA = "0" *) 
  (* C_HAS_SCLRB = "0" *) 
  (* C_HAS_SCLRC = "0" *) 
  (* C_HAS_SCLRCONCAT = "0" *) 
  (* C_HAS_SCLRD = "0" *) 
  (* C_HAS_SCLRM = "0" *) 
  (* C_HAS_SCLRP = "0" *) 
  (* C_HAS_SCLRSEL = "0" *) 
  (* C_LATENCY = "-1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_OPMODES = "000000000010010100000000,000000000011010100000000" *) 
  (* C_P_LSB = "0" *) 
  (* C_P_MSB = "47" *) 
  (* C_REG_CONFIG = "00000000000011100111100111100100" *) 
  (* C_SEL_WIDTH = "1" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  axis_dsp_mac_0_xbip_dsp48_macro_v3_0_17_viv i_synth
       (.A(A),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_i_synth_ACOUT_UNCONNECTED[29:0]),
        .B(B),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_i_synth_BCOUT_UNCONNECTED[17:0]),
        .C(C),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_i_synth_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYOUT(NLW_i_synth_CARRYOUT_UNCONNECTED),
        .CE(CE),
        .CEA(1'b0),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEA3(1'b0),
        .CEA4(1'b0),
        .CEB(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEB3(1'b0),
        .CEB4(1'b0),
        .CEC(1'b0),
        .CEC1(1'b0),
        .CEC2(1'b0),
        .CEC3(1'b0),
        .CEC4(1'b0),
        .CEC5(1'b0),
        .CECONCAT(1'b0),
        .CECONCAT3(1'b0),
        .CECONCAT4(1'b0),
        .CECONCAT5(1'b0),
        .CED(1'b0),
        .CED1(1'b0),
        .CED2(1'b0),
        .CED3(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CESEL(1'b0),
        .CESEL1(1'b0),
        .CESEL2(1'b0),
        .CESEL3(1'b0),
        .CESEL4(1'b0),
        .CESEL5(1'b0),
        .CLK(CLK),
        .CONCAT({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .P(P),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_i_synth_PCOUT_UNCONNECTED[47:0]),
        .SCLR(SCLR),
        .SCLRA(1'b0),
        .SCLRB(1'b0),
        .SCLRC(1'b0),
        .SCLRCONCAT(1'b0),
        .SCLRD(1'b0),
        .SCLRM(1'b0),
        .SCLRP(1'b0),
        .SCLRSEL(1'b0),
        .SEL(SEL));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.1"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
mVSg04jx48ohF6ET+GPgL/18xNlqSjc68SAwWWVL7ETIEhL/N/IEEa794563sOuKxSt0Kl67y+94
UB0egY5nGg==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
lmyXeW6W5x34OcR/9HBy5DakFHbrAP2VPoaQ3ab68lLfG02ITRD3w7EdbM/TyvDE2AithtcpGANE
xoGGRFEy5XpfEmD0vRdB2QdH78Q3znXmRJJRNPPn0gBDy8HiV5ndsmD/LeinHmOe8eK7LpDgq37J
/At5o0EqFZW3WjRL3sk=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ScNmNM0W62HGNpFgTi5FAXgfrWYsig59kPYL2q8QE5KGweGkCLDCL7Hkobrafd5P88QLcDON+uhX
IyI83xgtYqHn9XvdBn8HqJzARuJNNTON3Zj7Cg0wwXEkJtSsBQmXcAr8B8YlHB5Ot1eWfmo01yW2
ucT2GUyoADNv1dAw9b6BSTAsVTnSGRaLEFNmWdsXqE9NxNE2TgfO5x/a8DTy3f4g5X7/hJLCKpg4
wudzUxG+uR7hx57H8Q09kX8BvU+C37l5Ltf3PNYwwUbKRz/EM4tLYtmrZC9s12buYcsYbj6wNTU7
3gzKdMayi7u7lq3LMlQDerpr0jYxylPt4GrIOA==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
e87Uz7OgoObx921b4TAOTFPf7RdEkGb5ZVAdacGLXY7GMiPCfCc7YMl+VeJl5YDir0JYQiTkbhLh
mLscEPt5ONOoiBzAJqkKFldx6auMyo+P/7DiauuYIbPgkW7umqOxwZfrmjnw20eMtarltmzr6AGp
6aopNGbAJEL+hwyM5JFo5kit3y/Ea4LUEzIW9ld9DY+p0Ihvdhdfy0zQmToIHb/Np9zzKX8tpOC3
Fa4uXF8qCvbeUJr6LjjXyQB+06m7Lz0C23RJ4hC9KIerHxpF3jfuAzHKSvlLatWH1Yh0cIKx7k/y
DKMp82d5B3CU6d7/9rRzzzXEniDDeg47rWYfDg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
N9AuFk0bI81JYG49sYg/AXtRGVFdClaczQEWHn/vG0tDAjhQ2qA0GYN+86AxMP6Eq5ZUOynxdshU
bN1lWaCpVjK938uUJqRzJ07jB62cIexo8C/g1/2x8b1jzFGqoZaH8XuvvhE2jws7SBqjDWp6QqwF
DccZxmM0BtqxnQ0vOxg=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ksqAObrv2EPWm9QjMQbS9Jri8+lbIuMSp3qiCFd7V5lqBbL7GPCdYLZeldgitO6uJU6g/HJUdlqY
vAtACW1AEC8JJxRRn91cFSbi+kvg64hC5Vnug+KdRN6vjapzUK4c/DIOy6/+2jRigEC+IX4vaS+x
i+Oi2k1i9ZiAzw7qzBPTCbiy3fIyNxT8GQf6HanMu/28I8MRYfhgvQ7ol1S003awbKh+hQ0F0PzV
QKh9CDlIz8s1WyXc+huI2QS1FG60KK6XWZ0aalbB+Lt5+x9Z8uV4zUAwJB1XlcNRMiM5SkjkIg9r
y6yFAGmNR5T5BqgWguE62jSBd9Zfnh8JXP2NOQ==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
yejHCke96a3eh+No32kwjUcXbwCyaPKyFR3prOsF6TJCbrqwfvvxDeC6TSDIUBXnczwcjZGdrJzh
kWpgjQJo/+Fhj4Ofu3XGUwSa6fkycuNX9V9NKeCjQKWKmMwRn7y3etJWdJ9gQzeiKRshRI1cO1mT
xKbyArTNkWP2ZyuWXsKVeN/uv2UAnGmIkXXlm+ydbtEEypSYfKGvayajQjpQkN9HKz13nMpeuMc9
6DMCTp2atZYYbmvMLGsYr48d8enLKwx68sd7DuvTAfi41FUDiRNDI4vopTU0JcRKcjXGPRMY8yoc
XZdRPSINaUGZCdPmtfc2gza4Uxt7sTq51XGfrg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2019_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGh3mlgVn/697cVM/wVbbB7SoNiFJgOKvbMq77owzjnL3crAcnY8GFt3Q08R5QyrP2hHuw8Lswju
dXYOZ3/oAi7aUy1kyPLhuKPWeWxo3+dYvubUpGt2JG+EAT+jldyl+H25jnvNn+t3heQmGgAsd2nd
MIq2UzPXQ2RVJZa9xZCPPHg1CnXHeNMi4uv/6DX4+JoQGVTyGQXjGOxnxJ5b8V7W4BbY/opssAME
iaFMorNt/wd5IaLUhZ9xN1hAax910Vrp1kXD6WAysFoxMIabE4Oq3hm6M7fi2AGw5K+4HIYSfrvh
X+3VnMAwckadGO97+iJkxqNFTAR1vyW1StWhFw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Pui+6jIzuAMgIrqBhLPkObysF1xlKfNhOoUcMAEnnCukOSOFRG7FlFnE35Y7dv5tVrcj1zyjpjBM
sXZv8anrAKSRvqeJBa6ob74VpJPjY03nbvpX9cKAy/35SoT0G/h13Vq3R2V8237P13necwIXQCfi
FgiqLcEwSK/bMDkKeuJaUpwJpR8qwpPU/FFCN+14kb6y7BVbAlPLvxPiBFnHkQ0W9XitUAeU5Av4
b/BxC9luLD7NZ4l0iN1eD7w84NtO4AbC9x8FYMuqAJcqo8/Zjs/UMMfZBMLhUGeSSe0TmZVZxuPo
q7heU5cfCjNVluZN/Uc2IX1ahWmYJ5tO7GDp5A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
nhkaDrmfeOcZkgpy9oJD82G/iZs9Adr7SbCXzDxvHYatcuxL5RNY0I8nqpleCzZLbgkXZlz6OJGw
Ap6bClRVda2a62cAtQdt82mIDqws7IPLDBULiTmOyl0NIoMpLG/8N1rYtqz+QuJ8fyj6hEaIMNLF
hOZVvD0yRLeq50K7bCvKmbgb7dNSHTlYtVaHUiSUSSc7oSV95HTQ1ZMg3Ua4MLg8Y3g8gyX+CZlH
G2+gaoRB41+ENno4V3KwInunoEKsv77G5AtTYuG/K3tK2ZIfANMMxY6nfySIuTwrCr0oo3suPWXn
0QkGpLE3CvqV9UYDG/voUOEt5a5tI37KUuSqHw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Rq1TN3cKIveieQus/PdQBm7G3LaShIV7UJBZViSWGq4HGLlDfKqCDExrGh1IfuXuRWJsQ9mkP9xu
2akw6SRlyRzwcMs9xou0pR3miiBGQHDoqsuxPdrY82i4rXEdfEJoZ9HOfs9ZfPusw6/71a6z7DQx
rimMzaZQImk0z6vG/U6pPUghz+8+OcoN5h1hvb8IvYzBINVIbpnoPasNNhfez28TjVTwdv9ZsI9k
z4nyeOXj2hWRIFh5fSClTkL8yN572rhqcW4ueGtoCKEmgI46naxaio/dcRV1NNHll3UALw6bH3j7
5MF5kF1D9jhDYDlL5xKw629pF/5zRGPVL64E/Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 48704)
`pragma protect data_block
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
dMc4OgAf0tF5zaDGbpV6HIJ9OWRtYzCP0T0=
`pragma protect end_protected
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
