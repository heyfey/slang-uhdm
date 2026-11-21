#!/usr/bin/env python3
"""Writes the v11u503 attack cases under tests/probe/v11u503repro/attack/<grp>/<case>/dut.sv."""
import os, sys
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tests', 'probe', 'v11u503repro', 'attack')
C = {}
def m(grp, name, body, extra=''):
    C[(grp, name)] = extra + body

# ---------------- XA: XOR attack ----------------
m('XA', 'a01_xz_operand', "module top(output logic [3:0] o);\n  assign o = 4'b10x1 ^ 4'b0001;\nendmodule\n")
m('XA', 'a02_x_unbased_operand', "module top(output logic [7:0] o);\n  assign o = 8'd5 ^ 'x;\nendmodule\n")
m('XA', 'a03_param_x_and', "module top(output logic [3:0] o);\n  parameter logic [3:0] P = 4'b1x01;\n  assign o = P & 4'd1;\nendmodule\n")
m('XA', 'a04_param_x_xor', "module top(output logic [3:0] o);\n  parameter logic [3:0] P = 4'b1x01;\n  assign o = P ^ 4'd1;\nendmodule\n")
m('XA', 'a05_signed_lits', "module top(output logic signed [7:0] o);\n  assign o = -8'sd3 ^ 8'sd1;\nendmodule\n")
m('XA', 'a06_signed_params', "module top(output int o);\n  localparam int A = -3, B = 1;\n  assign o = A ^ B;\nendmodule\n")
m('XA', 'a07_signed_neg_and', "module top(output int o);\n  localparam int A = -3, B = 1;\n  assign o = A & B;\nendmodule\n")
m('XA', 'a08_mixed_width', "module top(output logic [15:0] o);\n  assign o = 4'd5 ^ 8'd200;\nendmodule\n")
m('XA', 'a09_chain3', "module top(output logic [7:0] o);\n  assign o = 8'd1 ^ 8'd2 ^ 8'd4;\nendmodule\n")
m('XA', 'a10_xnor1', "module top(output logic [7:0] o);\n  assign o = 8'd1 ~^ 8'd2;\nendmodule\n")
m('XA', 'a11_xnor2', "module top(output logic [7:0] o);\n  assign o = 8'd1 ^~ 8'd2;\nendmodule\n")
m('XA', 'a12_xor_of_xnor', "module top(output logic [7:0] o);\n  assign o = (8'd1 ~^ 8'd2) ^ 8'd3;\nendmodule\n")
m('XA', 'a13_xnor_of_xor', "module top(output logic [7:0] o);\n  assign o = (8'd1 ^ 8'd2) ~^ 8'd3;\nendmodule\n")
m('XA', 'a14_func_body_ca', "module top(output logic [7:0] o);\n  function automatic logic [7:0] f(input logic [7:0] a, b);\n    return a ^ b;\n  endfunction\n  assign o = f(8'd3, 8'd5);\nendmodule\n")
m('XA', 'a15_func_body_param', "module top(output logic [7:0] o);\n  function automatic logic [7:0] f(input logic [7:0] a, b);\n    return a ^ b;\n  endfunction\n  localparam logic [7:0] L = f(8'd3, 8'd5);\n  assign o = L;\nendmodule\n")
m('XA', 'a16_param_xor_read', "module top(output logic [7:0] o);\n  parameter P = 8'd6 ^ 8'd3;\n  assign o = P;\nendmodule\n")
m('XA', 'a17_range', "module top(output logic [7:0] o);\n  localparam A = 6, B = 3;\n  logic [(A ^ B):0] w;\n  assign w = '1;\n  assign o = w;\nendmodule\n")
m('XA', 'a18_gen_cond', "module top(output logic o);\n  localparam A = 6, B = 5;\n  if ((A ^ B) == 3) begin : g\n    assign o = 1'b1;\n  end else begin : h\n    assign o = 1'b0;\n  end\nendmodule\n")
m('XA', 'a19_case_item', "module top(input logic [3:0] s, output logic o);\n  localparam A = 6, B = 5;\n  always_comb\n    case (s)\n      (A ^ B): o = 1'b1;\n      default: o = 1'b0;\n    endcase\nendmodule\n")
m('XA', 'a20_port_conn', "module child #(parameter W = 1) (input logic [7:0] i, output logic [7:0] o);\n  assign o = i + W;\nendmodule\nmodule top(output logic [7:0] o);\n  localparam A = 6, B = 5;\n  child #(.W(A ^ B)) c(.i(A ^ B), .o(o));\nendmodule\n")
m('XA', 'a21_unsized', "module top(output int o);\n  assign o = 6 ^ 3;\nendmodule\n")
m('XA', 'a22_64bit', "module top(output logic [63:0] o);\n  assign o = 64'hFFFF_FFFF_FFFF_FFFF ^ 64'h1;\nendmodule\n")
m('XA', 'a23_genvar', "module top(output logic [1:0] o);\n  for (genvar i = 0; i < 2; i++) begin : g\n    assign o[i] = (i ^ 1);\n  end\nendmodule\n")
m('XA', 'a24_ternary', "module top(input logic c, output logic [7:0] o);\n  assign o = c ? (8'd6 ^ 8'd3) : 8'd0;\nendmodule\n")
m('XA', 'a25_sysfunc', "module top(output logic [7:0] o);\n  logic [5:0] w;\n  assign w = '0;\n  assign o = $bits(w) ^ 8'd1;\nendmodule\n")
m('XA', 'a26_proc', "module top(output logic [7:0] o);\n  always_comb o = 8'd6 ^ 8'd3;\nendmodule\n")
m('XA', 'a27_pkg_read', "package p;\n  localparam logic [7:0] A = 8'd6, B = 8'd3;\nendpackage\nmodule top(output logic [7:0] o);\n  assign o = p::A ^ p::B;\nendmodule\n")
m('XA', 'a28_enum', "module top(output logic [1:0] o);\n  typedef enum logic [1:0] {E0, E1, E2, E3} e_t;\n  localparam e_t X = E1;\n  assign o = X ^ E2;\nendmodule\n")
m('XA', 'a29_rs_xor', "module top(output logic [7:0] o);\n  localparam logic [15:0] WD = 16'h1234, Q = 16'h00ff;\n  assign o = WD[7:0] ^ Q[7:0];\nendmodule\n")
m('XA', 'a30_rs_and', "module top(output logic [7:0] o);\n  localparam logic [15:0] WD = 16'h1234, Q = 16'h00ff;\n  assign o = WD[7:0] & Q[7:0];\nendmodule\n")
m('XA', 'a31_rs_or', "module top(output logic [7:0] o);\n  localparam logic [15:0] WD = 16'h1234, Q = 16'h00ff;\n  assign o = WD[7:0] | Q[7:0];\nendmodule\n")
m('XA', 'a32_bitsel_xor', "module top(output logic o);\n  localparam logic [15:0] WD = 16'h1234;\n  assign o = WD[2] ^ WD[4];\nendmodule\n")
m('XA', 'a33_bitsel_and', "module top(output logic o);\n  localparam logic [15:0] WD = 16'h1234;\n  assign o = WD[2] & WD[4];\nendmodule\n")
FN = "  typedef logic [7:0] a_t [4];\n  function automatic a_t mk(int n);\n    a_t r;\n    for (int i = 0; i < 4; i++) r[i] = 8'(i * n);\n    return r;\n  endfunction\n  localparam a_t L = mk(3);\n"
m('XA', 'a34_fnparam2_xor', "module top(output logic [7:0] o);\n" + FN + "  assign o = L[1] ^ L[2];\nendmodule\n")
m('XA', 'a35_fnparam2_and', "module top(output logic [7:0] o);\n" + FN + "  assign o = L[1] & L[2];\nendmodule\n")
m('XA', 'a36_fnparam2_or', "module top(output logic [7:0] o);\n" + FN + "  assign o = L[1] | L[2];\nendmodule\n")
m('XA', 'a37_fnparam1_xor', "module top(output logic [7:0] o);\n" + FN + "  assign o = L[1] ^ 8'd1;\nendmodule\n")
m('XA', 'a38_fnparam1_and', "module top(output logic [7:0] o);\n" + FN + "  assign o = L[1] & 8'd1;\nendmodule\n")
m('XA', 'a39_call_sel_xor', "module top(output logic [7:0] o);\n  localparam logic [7:0] L [3] = '{8'd1, 8'd2, 8'd3};\n  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction\n  assign o = g(L[1]) ^ 8'd1;\nendmodule\n")
m('XA', 'a40_call_sel_and', "module top(output logic [7:0] o);\n  localparam logic [7:0] L [3] = '{8'd1, 8'd2, 8'd3};\n  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction\n  assign o = g(L[1]) & 8'd1;\nendmodule\n")
m('XA', 'a41_call_nosel_xor', "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction\n  assign o = g(A) ^ 8'd1;\nendmodule\n")
m('XA', 'a42_selsel_xor', "module top(output logic [7:0] o);\n  localparam logic [7:0] L [3] = '{8'd17, 8'd34, 8'd51};\n  assign o = {L[1][3:0] ^ 4'd1, 4'd0};\nendmodule\n")
m('XA', 'a43_castmember_xor', "module top(output logic [3:0] o);\n  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;\n  localparam cfg_t C = cfg_t'(8'h35);\n  assign o = C.b ^ 4'd1;\nendmodule\n")
m('XA', 'a44_castmember_and', "module top(output logic [3:0] o);\n  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;\n  localparam cfg_t C = cfg_t'(8'h35);\n  assign o = C.b & 4'd1;\nendmodule\n")
m('XA', 'a45_patmember_xor', "module top(output logic [3:0] o);\n  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;\n  localparam cfg_t C = '{a: 4'd3, b: 4'd5};\n  assign o = C.b ^ C.a;\nendmodule\n")
m('XA', 'a46_xparam_and', "module top(output logic [3:0] o);\n  parameter P = 4'd3;\n  parameter Q = 'x;\n  assign o = P & Q;\nendmodule\n")
m('XA', 'a47_xparam_xor', "module top(output logic [3:0] o);\n  parameter P = 4'd3;\n  parameter Q = 'x;\n  assign o = P ^ Q;\nendmodule\n")
m('XA', 'a48_xparam_overridden', "module child #(parameter Q = 'x) (output logic [3:0] o);\n  assign o = Q ^ 4'd1;\nendmodule\nmodule top(output logic [3:0] o);\n  child #(.Q(4'd2)) c(.o(o));\nendmodule\n")
m('XA', 'a49_param_overridden_xor', "module child #(parameter A = 1, B = 2) (output logic [7:0] o);\n  assign o = A ^ B;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.A(8'd12)) c(.o(o));\nendmodule\n")
m('XA', 'a50_param_def_xor_ov', "module child #(parameter A = 8'd6 ^ 8'd3) (output logic [7:0] o);\n  assign o = A;\nendmodule\nmodule top(output logic [7:0] o1, o2);\n  child c1(.o(o1));\n  child #(.A(8'd9 ^ 8'd1)) c2(.o(o2));\nendmodule\n")
m('XA', 'a51_wide80', "module top(output logic [79:0] o);\n  assign o = 80'hF0000_0000_0000_0000_FF ^ 80'h1;\nendmodule\n")
m('XA', 'a52_gen_scope_param', "module top(output logic [7:0] o);\n  localparam A = 8'd6;\n  if (1) begin : g\n    localparam B = 8'd3;\n    assign o = A ^ B;\n  end\nendmodule\n")
m('XA', 'a53_xor_neg_unsized', "module top(output int o);\n  assign o = -6 ^ 3;\nendmodule\n")
m('XA', 'a54_iface', "interface ifc;\n  localparam A = 8'd6;\n  logic [7:0] v;\n  assign v = A ^ 8'd3;\nendinterface\nmodule top(output logic [7:0] o);\n  ifc i();\n  assign o = i.v;\nendmodule\n")
m('XA', 'a55_xor_in_ca_lhs_range', "module top(output logic [7:0] o);\n  localparam A = 6, B = 3;\n  assign o[(A ^ B):0] = '1;\n  assign o[7:(A^B)+1] = '0;\nendmodule\n")

# ---------------- SA: literal own sign ----------------
def sl(name, decl, outt='int', extra=''):
    m('SA', name, extra + f"module top(output {outt} o);\n  {decl};\n  assign o = P;\nendmodule\n")
sl('b01_int_oct', "parameter int P = 3'o7")
sl('b02_int_hex', "parameter int P = 4'hA")
sl('b03_int_dec', "parameter int P = 4'd10")
sl('b04_int_sdec', "parameter int P = 4'sd5")
sl('b05_int_shex', "parameter int P = 4'shA")
sl('b06_int_soct', "parameter int P = 3'so7")
sl('b07_int_unsized_b', "parameter int P = 'b1010")
sl('b08_int_unsized_sb', "parameter int P = 'sb1010")
sl('b09_int_neg_sb', "parameter int P = -4'sb0110")
sl('b10_int_neg_b', "parameter int P = -4'b0110")
sl('b11_longint_64', "parameter longint P = 64'h8000_0000_0000_0000", 'longint')
sl('b12_int_from64', "parameter int P = 64'hFFFF_FFFF_FFFF_FFFF")
sl('b13_wide100', "parameter logic [99:0] P = 70'b1", 'logic [99:0]')
sl('b14_integer', "parameter integer P = 4'b1010", 'integer')
sl('b15_bit4', "parameter bit [3:0] P = 4'b1010", 'logic [3:0]')
sl('b16_byte', "parameter byte P = 8'b1000_0000", 'byte')
sl('b17_byte_narrow', "parameter byte P = 4'b1010", 'byte')
sl('b18_logic_s8', "parameter logic signed [7:0] P = 4'b1010", 'logic signed [7:0]')
sl('b19_logic_s8_s', "parameter logic signed [7:0] P = 4'sb1010", 'logic signed [7:0]')
sl('b20_intu_sb', "parameter int unsigned P = 4'sb1010", 'int unsigned')
sl('b21_localparam_int', "localparam int P = 4'b1010")
sl('b22_localparam_int_s', "localparam int P = 4'sb1010")
sl('b23_int_b1', "parameter int P = 1'b1")
sl('b24_int_b0111', "parameter int P = 4'b0111")
sl('b25_logic8_b', "parameter logic [7:0] P = 4'b1010", 'logic [7:0]')
sl('b26_int_sb_wide33', "parameter int P = 33'sb1_0000_0000_0000_0000_0000_0000_0000_0001")
sl('b27_untyped_b', "parameter P = 4'b1010", 'logic [7:0]')
m('SA', 'b28_ov_b', "module child #(parameter int F = 0) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o);\n  child #(.F(4'b1010)) c(.o(o));\nendmodule\n")
m('SA', 'b29_ov_neg_sd', "module child #(parameter int F = 0) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o);\n  child #(.F(-4'sd6)) c(.o(o));\nendmodule\n")
m('SA', 'b30_ov_sh', "module child #(parameter int F = 0) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o);\n  child #(.F(4'shA)) c(.o(o));\nendmodule\n")
m('SA', 'b31_defparam', "module child #(parameter int F = 0) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o);\n  child c(.o(o));\n  defparam c.F = 4'sb1010;\nendmodule\n")
m('SA', 'b32_ov_logic8_sb', "module child #(parameter logic signed [7:0] F = 0) (output logic [7:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.F(4'sb1010)) c(.o(o));\nendmodule\n")
m('SA', 'b33_pkg', "package p;\n  parameter int P = 4'b1010;\nendpackage\nmodule top(output int o);\n  assign o = p::P;\nendmodule\n")
m('SA', 'b34_pkg_s', "package p;\n  parameter int P = 4'sb1010;\nendpackage\nmodule top(output int o);\n  assign o = p::P;\nendmodule\n")
m('SA', 'b35_unit', "parameter int P = 4'b1010;\nmodule top(output int o);\n  assign o = P;\nendmodule\n")
m('SA', 'b36_port_default', "module child(input int i = 4'b1010, output int o);\n  assign o = i;\nendmodule\nmodule top(output int o);\n  child c(.o(o));\nendmodule\n")
m('SA', 'b37_ca_direct', "module top(output int o);\n  assign o = 4'b1010;\nendmodule\n")
m('SA', 'b38_ca_direct_s', "module top(output int o);\n  assign o = 4'sb1010;\nendmodule\n")
m('SA', 'b39_param_in_expr', "module top(output int o);\n  parameter int P = 4'b1010;\n  assign o = P + 1;\nendmodule\n")
m('SA', 'b40_two_inst', "module child #(parameter int F = 4'b1100) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o1, o2);\n  child c1(.o(o1));\n  child #(.F(4'b0011)) c2(.o(o2));\nendmodule\n")
m('SA', 'b41_func_local', "module top(output int o);\n  function automatic int f();\n    int l = 4'b1010;\n    return l;\n  endfunction\n  assign o = f();\nendmodule\n")
m('SA', 'b42_param_range', "module top(output logic o);\n  parameter int P = 4'b1010;\n  logic [P:0] w;\n  assign w = '0;\n  assign o = w[0];\nendmodule\n")

# ---------------- ZA: x/z widen ----------------
def xz(name, decl, outt, extra=''):
    m('ZA', name, extra + f"module top(output {outt} o);\n  {decl};\n  assign o = P;\nendmodule\n")
xz('c01_int_ox', "parameter int P = 6'ox1", 'int')
xz('c02_int_hx', "parameter int P = 8'hx1", 'int')
xz('c03_int_dx', "parameter int P = 4'dx", 'int')
xz('c04_int_dz', "parameter int P = 4'dz", 'int')
xz('c05_int_unb_x', "parameter int P = 'x", 'int')
xz('c06_int_unb_z', "parameter int P = 'z", 'int')
xz('c07_logic8_unb_0', "parameter logic [7:0] P = '0", 'logic [7:0]')
xz('c08_logic8_unb_x', "parameter logic [7:0] P = 'x", 'logic [7:0]')
xz('c09_logic2_narrow', "parameter logic [1:0] P = 4'b1x0x", 'logic [1:0]')
xz('c10_bit2_narrow', "parameter bit [1:0] P = 4'b1x0x", 'logic [1:0]')
xz('c11_bit8_2state', "parameter bit [7:0] P = 4'bx1", 'logic [7:0]')
xz('c12_integer', "parameter integer P = 4'bx1", 'integer')
xz('c13_logic8', "parameter logic [7:0] P = 4'bx1", 'logic [7:0]')
xz('c14_logic100', "parameter logic [99:0] P = 4'bx", 'logic [99:0]')
xz('c15_signed_sbx', "parameter logic [7:0] P = 4'sbx01", 'logic [7:0]')
xz('c16_signed_sb1x', "parameter int P = 4'sb1x01", 'int')
xz('c17_qmark', "parameter logic [7:0] P = 4'b?01", 'logic [7:0]')
xz('c18_equal_width', "parameter logic [3:0] P = 4'bz1x0", 'logic [3:0]')
xz('c19_localparam', "localparam logic [7:0] P = 3'b1z0", 'logic [7:0]')
xz('c20_untyped', "parameter P = 4'bx1", 'logic [7:0]')
xz('c21_byte', "parameter byte P = 4'bz1", 'byte')
xz('c22_int_hz', "parameter int P = 8'hz", 'int')
xz('c23_logic8_concat', "parameter logic [7:0] P = {2'bx1, 2'b0}", 'logic [7:0]')
xz('c24_logic8_ox', "parameter logic [8:0] P = 3'ox", 'logic [8:0]')
xz('c25_x_lower', "parameter logic [7:0] P = 4'b10x1", 'logic [7:0]')
xz('c26_signed_logic_s', "parameter logic signed [7:0] P = 4'sbx1", 'logic signed [7:0]')
def ca(name, rhs, outt, pre=''):
    m('ZA', name, f"module top(output {outt} o);\n{pre}  assign o = {rhs};\nendmodule\n")
ca('d01_ca_hx', "8'hx1", 'logic [15:0]')
ca('d02_ca_ox', "3'ox", 'logic [7:0]')
ca('d03_ca_dz', "4'dz", 'logic [7:0]')
ca('d04_ca_unb_x', "'x", 'logic [7:0]')
ca('d05_ca_unb_z', "'z", 'logic [7:0]')
ca('d06_ca_narrow', "4'b1x0x", 'logic [1:0]')
ca('d07_ca_concat', "{4'bx, 4'b1}", 'logic [15:0]')
ca('d08_ca_int', "4'bx1", 'int')
ca('d09_ca_bit8var', "4'bx1", 'bit [7:0]')
ca('d10_ca_integer', "2'bz1", 'integer')
ca('d11_ca_qmark', "3'b?1?", 'logic [7:0]')
ca('d12_ca_wide', "4'bx", 'logic [99:0]')
ca('d13_ca_signed_out', "4'bx1", 'logic signed [7:0]')
ca('d14_ca_sbx_wide', "4'sbx1", 'logic [7:0]')
ca('d15_ca_sb1x', "4'sb1x01", 'logic [7:0]')
ca('d16_ca_lower_x', "4'b10x1", 'logic [7:0]')
ca('d17_ca_ternary', "c ? 4'bx1 : 4'b0", 'logic [7:0]')
m('ZA', 'd18_ca_netdecl', "module top(output logic [7:0] o);\n  wire [7:0] w = 4'bx1;\n  assign o = w;\nendmodule\n")
m('ZA', 'd19_ov_typed', "module child #(parameter logic [7:0] F = 0) (output logic [7:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.F(2'bx1)) c(.o(o));\nendmodule\n")
m('ZA', 'd20_ov_untyped', "module child #(parameter F = 0) (output logic [7:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.F(2'bx1)) c(.o(o));\nendmodule\n")
m('ZA', 'd21_ov_int_sbz', "module child #(parameter int F = 0) (output int o);\n  assign o = F;\nendmodule\nmodule top(output int o);\n  child #(.F(2'sbz1)) c(.o(o));\nendmodule\n")
m('ZA', 'd22_ov_hex', "module child #(parameter logic [15:0] F = 0) (output logic [15:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [15:0] o);\n  child #(.F(8'hx1)) c(.o(o));\nendmodule\n")
m('ZA', 'd23_ov_narrow', "module child #(parameter logic [1:0] F = 0) (output logic [1:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [1:0] o);\n  child #(.F(4'bx01x)) c(.o(o));\nendmodule\n")
m('ZA', 'd24_pkg', "package p;\n  parameter logic [7:0] P = 4'bz1;\nendpackage\nmodule top(output logic [7:0] o);\n  assign o = p::P;\nendmodule\n")
m('ZA', 'd25_pkg_int', "package p;\n  parameter int P = 1'bx;\nendpackage\nmodule top(output int o);\n  assign o = p::P;\nendmodule\n")
m('ZA', 'd26_pkg_localparam_noread', "package p;\n  localparam logic [7:0] P = 2'bx1;\nendpackage\nmodule top(output logic o);\n  assign o = 1'b0;\nendmodule\n")
m('ZA', 'd27_pkg_hex', "package p;\n  parameter logic [15:0] P = 8'hx1;\nendpackage\nmodule top(output logic [15:0] o);\n  assign o = p::P;\nendmodule\n")
m('ZA', 'd28_pkg_signed', "package p;\n  parameter logic [7:0] P = 4'sbx1;\nendpackage\nmodule top(output logic [7:0] o);\n  assign o = p::P;\nendmodule\n")
m('ZA', 'd29_unit', "parameter logic [7:0] P = 4'bz1;\nmodule top(output logic [7:0] o);\n  assign o = P;\nendmodule\n")
m('ZA', 'd30_func_local', "module top(output logic [7:0] o);\n  function automatic logic [7:0] f();\n    logic [7:0] l = 4'bx1;\n    return l;\n  endfunction\n  assign o = f();\nendmodule\n")
m('ZA', 'd31_func_ret', "module top(output logic [7:0] o);\n  function automatic logic [7:0] f();\n    return 4'bx1;\n  endfunction\n  assign o = f();\nendmodule\n")
m('ZA', 'd32_port_default', "module child(input logic [7:0] i = 4'bx1, output logic [7:0] o);\n  assign o = i;\nendmodule\nmodule top(output logic [7:0] o);\n  child c(.o(o));\nendmodule\n")
m('ZA', 'd33_param_in_expr', "module top(output logic [7:0] o);\n  parameter logic [7:0] P = 4'bx1;\n  assign o = P | 8'd0;\nendmodule\n")
m('ZA', 'd34_two_inst', "module child #(parameter logic [7:0] F = 4'bx1) (output logic [7:0] o);\n  assign o = F;\nendmodule\nmodule top(output logic [7:0] o1, o2);\n  child c1(.o(o1));\n  child #(.F(3'bz10)) c2(.o(o2));\nendmodule\n")
m('ZA', 'd35_gen_scope', "module top(output logic [7:0] o);\n  if (1) begin : g\n    localparam logic [7:0] L = 4'bx1;\n    assign o = L;\n  end\nendmodule\n")
m('ZA', 'd36_struct_field', "module top(output logic [7:0] o);\n  typedef struct packed { logic [7:0] a; } s_t;\n  parameter s_t P = '{a: 4'bx1};\n  assign o = P.a;\nendmodule\n")
m('ZA', 'd37_param_bit32', "module top(output logic [31:0] o);\n  parameter bit [31:0] P = 1'bz;\n  assign o = P;\nendmodule\n")
m('ZA', 'd38_proc_int', "module top(output int o);\n  always_comb o = 4'bx1;\nendmodule\n")

# patch ternary case input
C[('ZA', 'd17_ca_ternary')] = "module top(input logic c, output logic [7:0] o);\n  assign o = c ? 4'bx1 : 4'b0;\nendmodule\n"

for (g, n), t in C.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)
print(len(C))

# ---- round 2: the two breaks of round 1 (a12, a41) and their controls ----
C2 = {}
G = "  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction\n"
C2[('XA', 'a56_xnor_under_and')] = "module top(output logic [7:0] o);\n  assign o = (8'd1 ~^ 8'd2) & 8'd3;\nendmodule\n"
C2[('XA', 'a57_xnor_under_or')] = "module top(output logic [7:0] o);\n  assign o = (8'd1 ~^ 8'd2) | 8'd3;\nendmodule\n"
C2[('XA', 'a58_call_and')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n" + G + "  assign o = g(A) & 8'd1;\nendmodule\n"
C2[('XA', 'a59_call_or')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n" + G + "  assign o = g(A) | 8'd1;\nendmodule\n"
C2[('XA', 'a60_call_lit_xor')] = "module top(output logic [7:0] o);\n" + G + "  assign o = g(8'd2) ^ 8'd1;\nendmodule\n"
C2[('XA', 'a61_pkgcall_xor')] = "package p;\n" + G + "endpackage\nmodule top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n  assign o = p::g(A) ^ 8'd1;\nendmodule\n"
C2[('XA', 'a62_caseeq_under_xor')] = "module top(output logic o);\n  assign o = (8'd1 === 8'd2) ^ 1'b1;\nendmodule\n"
C2[('XA', 'a63_xor_under_and')] = "module top(output logic [7:0] o);\n  assign o = (8'd1 ^ 8'd2) & 8'd3;\nendmodule\n"
C2[('XA', 'a64_child_modcall_xor')] = "module child #(parameter logic [7:0] A = 8'd0) (output logic [7:0] o);\n" + G + "  assign o = g(A) ^ 8'd1;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.A(8'd2)) c(.o(o));\nendmodule\n"
C2[('XA', 'a65_child_pkgcall_xor')] = "package p;\n" + G + "endpackage\nmodule child #(parameter logic [7:0] A = 8'd0) (output logic [7:0] o);\n  assign o = p::g(A) ^ 8'd1;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.A(8'd2)) c(.o(o));\nendmodule\n"
C2[('XA', 'a66_xnor_under_xor_param')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd1, B = 8'd2;\n  assign o = (A ~^ B) ^ 8'd3;\nendmodule\n"
C2[('XA', 'a67_pkgcall_and')] = "package p;\n" + G + "endpackage\nmodule top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n  assign o = p::g(A) & 8'd1;\nendmodule\n"
C2[('XA', 'a68_call_int_xor')] = "module top(output int o);\n  localparam int A = 2;\n  function automatic int h(int x); return x + 1; endfunction\n  assign o = h(A) ^ 1;\nendmodule\n"
C2[('XA', 'a69_unary_under_xor')] = "module top(output logic [7:0] o);\n  assign o = (~8'd1) ^ 8'd3;\nendmodule\n"
C2[('XA', 'a70_sysfunc_clog_xor')] = "module top(output logic [7:0] o);\n  assign o = $clog2(16) ^ 8'd1;\nendmodule\n"
C2[('XA', 'a71_param_x_def_typed_ov')] = "module child #(parameter logic [3:0] Q = 4'bx) (output logic [3:0] o);\n  assign o = Q ^ 4'd1;\nendmodule\nmodule top(output logic [3:0] o);\n  child #(.Q(4'd2)) c(.o(o));\nendmodule\n"
for (g, n), t in C2.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)
print(len(C2))

# ---- round 3: the call distinguisher (a41 kept, a60/a68 folded) ----
C3 = {}
def g3(n, fn, a, rhs, ot='logic [7:0]'):
    C3[('XC', n)] = f"module top(output {ot} o);\n  {a};\n  {fn}\n  assign o = {rhs};\nendmodule\n"
FL = "function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction"
g3('k01_int_A', FL, "localparam int A = 2", "g(A) ^ 8'd1")
g3('k02_untyped_A', FL, "localparam A = 8'd2", "g(A) ^ 8'd1")
g3('k03_logic_A_unsz', FL, "localparam logic [7:0] A = 2", "g(A) ^ 8'd1")
g3('k04_ret1', "function automatic logic [7:0] g(logic [7:0] x); return x + 1; endfunction", "localparam logic [7:0] A = 8'd2", "g(A) ^ 8'd1")
g3('k05_int_fn_logicA', "function automatic int g(int x); return x + 1; endfunction", "localparam logic [7:0] A = 8'd2", "g(A) ^ 1", 'int')
g3('k06_logic_A_param', FL, "parameter logic [7:0] A = 8'd2", "g(A) ^ 8'd1")
g3('k07_bit_A', FL, "localparam bit [7:0] A = 8'd2", "g(A) ^ 8'd1")
g3('k08_logic_fn_intA_and', FL, "localparam int A = 2", "g(A) & 8'd1")
g3('k09_logic_A_noxor', FL, "localparam logic [7:0] A = 8'd2", "g(A)")
g3('k10_logic_A_plus', FL, "localparam logic [7:0] A = 8'd2", "g(A) + 8'd1")
g3('k11_two_calls', "function automatic int g(int x); return x + 1; endfunction", "localparam int A = 2", "g(A) ^ g(3)", 'int')
for (g, n), t in C3.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)
print(len(C3))

# ---- round 4: the argument parameter's literal base ----
C4 = {}
for n, init in (('m01_bin', "8'b10"), ('m02_hex', "8'h2"), ('m03_oct', "8'o2"), ('m04_sdec', "8'sd2"),
                ('m05_unsz_d', "'d2"), ('m06_unsz_b', "'b10"), ('m07_expr', "8'd1 + 8'd1"), ('m08_dec32', "32'd2")):
    C4[('XD', n)] = f"module top(output logic [7:0] o);\n  localparam logic [7:0] A = {init};\n  {FL}\n  assign o = g(A) ^ 8'd1;\nendmodule\n"
C4[('XD', 'm09_child_ov_bin')] = "module child #(parameter logic [7:0] A = '0) (output logic [7:0] o);\n  " + FL + "\n  assign o = g(A) ^ 8'd1;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.A(8'b10)) c(.o(o));\nendmodule\n"
C4[('XD', 'm10_child_ov_dec_defunsz')] = "module child #(parameter logic [7:0] A = '0) (output logic [7:0] o);\n  " + FL + "\n  assign o = g(A) ^ 8'd1;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.A(8'd2)) c(.o(o));\nendmodule\n"
C4[('XD', 'm11_child_def_dec')] = "module child #(parameter logic [7:0] A = 8'd2) (output logic [7:0] o);\n  " + FL + "\n  assign o = g(A) ^ 8'd1;\nendmodule\nmodule top(output logic [7:0] o);\n  child c(.o(o));\nendmodule\n"
C4[('XD', 'm12_dec_plus_bin_arg')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'b10;\n  " + FL + "\n  assign o = g(A) + 8'd1;\nendmodule\n"
for (g, n), t in C4.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)
print(len(C4))

# ---- round 5: why fa29 folds ----
C5 = {}
PK = "package q;\n  typedef logic [0:2] mask_t;\n  function automatic int unsigned cnt(mask_t cfg);\n    int unsigned r = 0;\n    for (int i = 0; i < 3; i++) if (cfg[i]) r++;\n    return r;\n  endfunction\n  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction\nendpackage\n"
def sub(n, body, ov, ptype="q::mask_t", dflt="'0"):
    C5[('XE', n)] = PK + f"module sub #(parameter {ptype} M = {dflt}) (output int o);\n  assign o = {body};\nendmodule\nmodule top(output int o);\n  sub #(.M({ov})) u (.o(o));\nendmodule\n"
sub('n01_fa29', "q::cnt(M) ^ 1", "3'b101")
sub('n02_fa29_dec', "q::cnt(M) ^ 1", "3'd5")
sub('n03_fa29_sized_other', "q::cnt(M) ^ 8'd1", "3'b101")
sub('n04_pkg_g', "q::g(M) ^ 1", "8'b10", "logic [7:0]")
sub('n05_pkg_g_dflt', "q::g(M) ^ 1", "8'b10", "logic [7:0]", "8'd0")
sub('n06_cnt_and', "q::cnt(M) & 1", "3'b101")
sub('n07_cnt_plus', "q::cnt(M) + 1", "3'b101")
sub('n08_cnt_noov', "q::cnt(M) ^ 1", "'0")
for (g, n), t in C5.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)

# ---- round 6: the verifier fence at the other XOR sites ----
C6 = {}
C6[('XF', 'p01_gen_call')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n  " + FL + "\n  if (1) begin : gb\n    assign o = g(A) ^ 8'd1;\n  end\nendmodule\n"
C6[('XF', 'p02_gen_xnor')] = "module top(output logic [7:0] o);\n  if (1) begin : gb\n    assign o = (8'd1 ~^ 8'd2) ^ 8'd3;\n  end\nendmodule\n"
C6[('XF', 'p03_param_xnor')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] P = (8'd1 ~^ 8'd2) ^ 8'd3;\n  assign o = P;\nendmodule\n"
C6[('XF', 'p04_param_call')] = "module top(output logic [7:0] o);\n  localparam logic [7:0] A = 8'd2;\n  " + FL + "\n  localparam logic [7:0] P = g(A) ^ 8'd1;\n  assign o = P;\nendmodule\n"
C6[('XF', 'p05_child_xnor')] = "module child #(parameter int W = 1) (output logic [7:0] o);\n  assign o = (8'd1 ~^ 8'd2) ^ W;\nendmodule\nmodule top(output logic [7:0] o);\n  child #(.W(3)) c(.o(o));\nendmodule\n"
C6[('XF', 'p06_unary_plus')] = "module top(output logic [7:0] o);\n  assign o = (+8'd1) ^ 8'd3;\nendmodule\n"
C6[('XF', 'p07_redxor_operand')] = "module top(output logic o);\n  assign o = (^8'd7) ^ 1'b1;\nendmodule\n"
C6[('XF', 'p08_iface_call')] = "module top(output logic [7:0] o);\n  localparam int A = 2;\n  " + FL + "\n  assign o = g(A) ^ g(A);\nendmodule\n"
for (g, n), t in C6.items():
    d = os.path.join(ROOT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(t)
