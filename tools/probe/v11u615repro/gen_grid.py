#!/usr/bin/env python3
"""Pass 615 verifier grid: writes cases/<axis>/<cell>/dut.sv under the given root.
Axes: OV the FORM of the override's value (default `4'h4`, a typespec'd default);
OW the same values over a plain `4` default; DF the FORM of the default (override
`4'd5` and `5`); LC WHERE the override stands; RF references in the override."""
import os, sys
root = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cases')
def put(ax, cell, text):
    d = os.path.join(root, ax, cell); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(text.strip() + '\n')
# the child: no ports, the parameter read by nothing (a reader shares the constant)
CH = "module child #(parameter W = {d}) ();\nendmodule\n"
OV = {
 'o01_s4sd3': "4'sd3", 'o02_neg_s4sd3': "-4'sd3", 'o03_4bx01z': "4'bx01z", 'o04_4bz': "4'bz",
 'o05_ux': "'x", 'o06_u0': "'0", 'o07_u1': "'1", 'o08_1b1': "1'b1",
 'o09_33h': "33'h1_0000_0000", 'o10_32hffff': "32'hFFFF_FFFF", 'o11_64hones': "64'hFFFF_FFFF_FFFF_FFFF",
 'o12_65d5': "65'd5", 'o13_80h': "80'h1_0000_0000_0000_0000_0005", 'o14_neg5': "-5",
 'o15_neg32sd5': "-32'sd5", 'o16_str': '"ab"', 'o17_real': "2.5", 'o18_time': "1ns",
 'o19_concat': "{4'd1, 4'd2}", 'o20_repl': "{2{4'd1}}", 'o21_add': "4'd5 + 4'd6",
 'o22_tern_mixed': "1'b1 ? 4'd5 : 8'd6", 'o23_clog2': "$clog2(9)", 'o24_bits': "$bits(logic [5:0])",
 'o25_intcast': "int'(3)", 'o26_4cast': "4'(3)", 'o27_8castneg': "8'(-1)", 'o28_shl': "3'd7 << 2",
 'o29_uh36': "'hF_FFFF_FFFF", 'o30_ud2p32': "'d4294967296", 'o31_ub1': "'b1", 'o32_ush80': "'sh8000_0000",
 'o33_eq': "4'd5 == 4'd5", 'o34_lnot': "!0", 'o35_inv': "~4'd5", 'o36_negusd5': "-'sd5",
 'o37_12o17': "12'o17", 'o38_real_big': "1.0e10", 'o39_signed_f': "$signed(4'hF)",
 'o40_unsigned_s': "$unsigned(4'sd3)", 'o41_32d5': "32'd5", 'o42_33d5': "33'd5",
 'o43_hex_unsz_small': "'hA", 'o44_mul_sized': "4'd3 * 4'd3", 'o45_neg_sized4': "-4'd3",
 'o46_8b': "8'b1010_0101", 'o47_paren': "(4'd5)", 'o48_dec_2p31': "2147483648",
}
for c, v in OV.items():
    put('OV', c, CH.format(d="4'h4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
    put('OW', c, CH.format(d="4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
DF = {
 'd01_4h4': "4'h4", 'd02_4b0100': "4'b0100", 'd03_4o4': "4'o4", 'd04_uh4': "'h4", 'd05_ud4': "'d4",
 'd06_dec4': "4", 'd07_real': "1.5", 'd08_str': '"s"', 'd09_expr': "16*2", 'd10_4d4': "4'd4",
 'd11_s4sd4': "4'sd4", 'd12_neg4sd4': "-4'sd4", 'd13_u1': "'1", 'd14_clog2': "$clog2(16)",
 'd15_concat': "{2'b01, 2'b00}", 'd16_8hff': "8'hFF", 'd17_40h': "40'h1", 'd18_ub1': "'b1",
 'd19_4cast': "4'(4)", 'd20_paren_hex': "(4'h4)",
}
for c, d in DF.items():
    for ovn, ov in (('s', "4'd5"), ('p', "5"), ('h', "8'h15")):
        put('DF', c + '_' + ovn, CH.format(d=d) + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % ov)
# where the override stands
LC = {
 'l01_positional': CH.format(d="4'h4") + "module top;\n  child #(4'd5) u();\nendmodule\n",
 'l02_inst_array': CH.format(d="4'h4") + "module top;\n  child #(.W(4'd5)) u[1:0]();\nendmodule\n",
 'l03_dp_and_inst': CH.format(d="4'h4") + "module top;\n  child #(.W(4'd5)) u();\n  defparam u.W = 6'd9;\nendmodule\n",
 'l04_two_inst_diff': CH.format(d="4'h4") + "module top;\n  child #(.W(4'd5)) u1();\n  child #(.W('h6)) u2();\n  child #(.W(12'd7)) u3();\n  child u4();\nendmodule\n",
 'l05_two_inst_same': CH.format(d="4'h4") + "module top;\n  child #(.W(4'd5)) u1();\n  child #(.W(4'd5)) u2();\nendmodule\n",
 'l06_nested_relay': CH.format(d="4'h4") + "module mid #(parameter W = 4'h4) ();\n  child #(.W(W)) c();\nendmodule\nmodule top;\n  mid #(.W(6'd9)) u();\nendmodule\n",
 'l07_nested_relay_ud': CH.format(d="4'h4") + "module mid #(parameter W = 4'h4) ();\n  child #(.W(W)) c();\nendmodule\nmodule top;\n  mid #(.W('d9)) u();\nendmodule\n",
 'l08_nested_relay_def': CH.format(d="4'h4") + "module mid #(parameter W = 'h3) ();\n  child #(.W(W)) c();\nendmodule\nmodule top;\n  mid u();\nendmodule\n",
 'l09_gen_for_genvar': CH.format(d="4'h4") + "module top;\n  for (genvar i = 0; i < 2; i++) begin : g\n    child #(.W(i)) u();\n  end\nendmodule\n",
 'l10_gen_if': CH.format(d="4'h4") + "module top;\n  if (1) begin : g\n    child #(.W(6'd9)) u();\n  end\nendmodule\n",
 'l11_iface': "interface ifc #(parameter W = 4'h4) ();\nendinterface\nmodule top;\n  ifc #(.W(6'd9)) i();\nendmodule\n",
 'l12_program': "program prg #(parameter W = 4'h4) ();\nendprogram\nmodule top;\n  prg #(.W(6'd9)) p();\nendmodule\n",
 'l13_reader_width': "module child #(parameter W = 4'h4) (output logic [W-1:0] o);\n  assign o = '0;\nendmodule\nmodule top;\n  logic [5:0] o;\n  child #(.W(6)) u(o);\nendmodule\n",
 'l14_body_param': "module child ();\n  parameter W = 4'h4;\nendmodule\nmodule top;\n  child #(.W(6'd9)) u();\nendmodule\n",
 'l15_two_params': "module child #(parameter V = 4'h4, parameter W = 4'h4) ();\nendmodule\nmodule top;\n  child #(.V(6'd9), .W('d3)) u();\nendmodule\n",
 'l16_dp_only_ud': CH.format(d="4'h4") + "module top;\n  child u();\n  defparam u.W = 'd9;\nendmodule\n",
 'l17_localparam_reader': "module child #(parameter W = 4'h4) ();\n  localparam L = W + 1;\nendmodule\nmodule top;\n  child #(.W(6'd9)) u();\nendmodule\n",
 'l18_bind': CH.format(d="4'h4") + "module tgt ();\nendmodule\nmodule top;\n  tgt t();\n  bind tgt child #(.W(6'd9)) b();\nendmodule\n",
 'l19_nested_3lvl': CH.format(d="4'h4") + "module mid2 #(parameter W = 4'h4) ();\n  child #(.W(W)) c();\nendmodule\nmodule mid #(parameter W = 4'h4) ();\n  mid2 #(.W(W)) m2();\nendmodule\nmodule top;\n  mid #(.W(6'd9)) u();\nendmodule\n",
 'l20_relay_expr': CH.format(d="4'h4") + "module mid #(parameter W = 4'h4) ();\n  child #(.W(W + 1)) c();\nendmodule\nmodule top;\n  mid #(.W(6'd9)) u();\nendmodule\n",
}
for c, t in LC.items():
    put('LC', c, t)
RF = {
 'r01_lp_untyped_s': "  localparam P = 4'd5;\n  child #(.W(P)) u();",
 'r02_lp_int': "  localparam int P = 5;\n  child #(.W(P)) u();",
 'r03_lp_range': "  localparam [5:0] P = 5;\n  child #(.W(P)) u();",
 'r04_pkg_untyped_ud': "  child #(.W(pk::PU)) u();",
 'r05_pkg_typed': "  child #(.W(pk::PT)) u();",
 'r06_enum': "  child #(.W(pk::E1)) u();",
 'r07_struct_member': "  localparam pk::s_t S = '{a: 3'd2, b: 5'd7};\n  child #(.W(S.b)) u();",
 'r08_lp_ud_expr': "  localparam P = 'd5;\n  child #(.W(P + 1)) u();",
 'r09_lp_ud_neg': "  localparam P = 'd5;\n  child #(.W(-P)) u();",
 'r10_pkg_import_ud': "  import pk::*;\n  child #(.W(PU)) u();",
 'r11_lp_uh_paren': "  localparam P = 'h5;\n  child #(.W((P))) u();",
 'r12_lp_ud_tern': "  localparam P = 'd5;\n  child #(.W(1 ? P : P)) u();",
 'r13_lp_chain_ud': "  localparam Q = 'd5;\n  localparam P = Q;\n  child #(.W(P)) u();",
 'r14_lp_s40': "  localparam P = 40'd5;\n  child #(.W(P)) u();",
 'r15_lp_real': "  localparam P = 2.0;\n  child #(.W(P)) u();",
 'r16_lp_logic': "  localparam logic [2:0] P = 3'd5;\n  child #(.W(P)) u();",
 'r17_lp_bits_of': "  logic [6:0] x;\n  child #(.W($bits(x))) u();",
}
PK = "package pk;\n  parameter PU = 'd5;\n  parameter int PT = 5;\n  typedef enum logic [2:0] {E0, E1} e_t;\n  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;\nendpackage\n"
for c, b in RF.items():
    put('RF', c, PK + CH.format(d="4'h4") + "module top;\n%s\nendmodule\n" % b)
# the OPERATOR of the override (Surelog's evaluator sizes each operator its own way)
OP = {
 'p01_sub': "4'd7 - 4'd2", 'p02_div': "4'd8 / 4'd2", 'p03_mod': "4'd7 % 4'd3", 'p04_pow': "4'd2 ** 4'd2",
 'p05_and': "4'd7 & 4'd5", 'p06_or': "4'd1 | 4'd4", 'p07_xor': "4'd3 ^ 4'd5", 'p08_shr': "4'd8 >> 1",
 'p09_lt': "4'd3 < 4'd5", 'p10_land': "4'd3 && 4'd5", 'p11_add_wrap': "4'd15 + 4'd1", 'p12_add_mixed': "4'd5 + 8'd1",
 'p13_add_unsz': "4'd5 + 'd1", 'p14_tern_same': "1'b1 ? 4'd5 : 4'd6", 'p15_tern_ud': "1'b1 ? 'd5 : 'd6",
 'p16_tern_false': "1'b0 ? 8'd5 : 4'd6", 'p17_redand': "&4'hF", 'p18_add_int': "2 + 3", 'p19_mul_int': "2 * 3",
 'p20_sub_int': "7 - 2", 'p21_mul_wrap': "4'd5 * 4'd5", 'p22_ashl': "4'sd1 <<< 2", 'p23_neq': "4'd3 != 4'd5",
 'p24_xnor': "4'd3 ~^ 4'd5", 'p25_unary_minus_ref': "-(4'd3)", 'p26_add_neg': "4'd5 + -4'sd1",
}
for c, v in OP.items():
    put('OP', c + '_h', CH.format(d="4'h4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
    put('OP', c + '_i', CH.format(d="4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
# the BASE of an unsized based override ('b1 reads 1'b1 at 1 in golden, 'h5 reads -1)
UB = {'b01_ub101': "'b101", 'b02_ub0': "'b0", 'b03_uo7': "'o7", 'b04_usb11': "'sb11", 'b05_ub_long': "'b1010_1010_1010",
      'b06_uh0': "'h0", 'b07_ud0': "'d0", 'b08_uo17': "'o17", 'b09_neg_ub1': "-'b1", 'b10_ub_x': "'b1x"}
for c, v in UB.items():
    put('UB', c + '_h', CH.format(d="4'h4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
    put('UB', c + '_i', CH.format(d="4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
# references whose definition is an operator, a user function, a class specialization
RX = {
 'x01_lp_mul': "  localparam P = 4'd3 * 4'd3;\n  child #(.W(P)) u();",
 'x02_lp_add': "  localparam P = 4'd5 + 4'd1;\n  child #(.W(P)) u();",
 'x03_func': "  function automatic logic [3:0] f(input int a); return a[3:0]; endfunction\n  child #(.W(f(3))) u();",
 'x04_class_spec': "  C #(.W(4'd5)) c;\n  child #(.W(4'd5)) u();",
 'x05_relay_mul': "  mid #(.Q(4'd3)) m();",
 'x06_usb1': "  child #(.W('sb1)) u();",
 'x07_lp_tickb1': "  localparam P = 'b1;\n  child #(.W(P)) u();",
}
CL = "class C #(parameter W = 4'h4);\n  logic [W-1:0] x;\nendclass\n"
MID = "module mid #(parameter Q = 4'h4) ();\n  child #(.W(Q * 2)) c();\nendmodule\n"
for c, b in RX.items():
    put('RX', c, CL + MID + CH.format(d="4'h4") + "module top;\n%s\nendmodule\n" % b)
# § unitFileTypeNoNet615: where the type comes from and where the default stands
def putf(ax, cell, files):
    d = os.path.join(root, ax, cell); os.makedirs(d, exist_ok=True)
    for fn, t in files.items():
        open(os.path.join(d, fn), 'w').write(t.strip() + '\n')
PKG = "package pk;\n  typedef logic [5:0] q_t;\n  class K; int x; endclass\nendpackage\n"
TOPQ = "module top (input logic [5:0] i, output logic [5:0] o);\n  child c (.i(i), .o(o));\nendmodule\n"
UNC = {
 'm01_include_td': {'dut.sv': "`include \"td.svh\"\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\n" + TOPQ,
                    'td.svh': "typedef logic [5:0] q_t;\n"},
 'm02_include_import': {'dut.sv': PKG + "`include \"imp.svh\"\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\n" + TOPQ,
                        'imp.svh': "import pk::*;\n"},
 'm03_forward_td': {'dut.sv': "typedef q_t;\ntypedef logic [5:0] q_t;\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\n" + TOPQ},
 'm04_iface_tparam': {'dut.sv': "typedef logic [5:0] q_t;\ninterface ifc #(parameter type T = q_t) ();\n  T s;\nendinterface\nmodule top;\n  ifc i();\nendmodule\n"},
 'm05_local_same_name': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  typedef logic [2:0] q_t;\n  assign o = i;\nendmodule\n" + TOPQ},
 'm06_shadow_mod_import': {'dut.sv': PKG + "typedef logic [5:0] q_t;\nmodule child import pk::*; #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\n" + TOPQ},
 'm07_two_modules': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\nmodule child2 #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\nmodule top (input logic [5:0] i, output logic [5:0] o, output logic [5:0] o2);\n  child c (.i(i), .o(o));\n  child2 c2 (.i(i), .o(o2));\nendmodule\n"},
 'm08_unit_explicit_class': {'dut.sv': PKG + "import pk::K;\nmodule child #(parameter type T = K) ();\n  T h;\nendmodule\nmodule top;\n  child c ();\nendmodule\n"},
 'm09_typedef_of_class': {'dut.sv': "class C; int x; endclass\ntypedef C c_t;\nmodule child #(parameter type T = c_t) ();\n  T h;\nendmodule\nmodule top;\n  child c ();\nendmodule\n"},
 'm10_body_tparam': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child (input logic [5:0] i, output logic [5:0] o);\n  parameter type T = q_t;\n  T w;\n  assign w = i;\n  assign o = w;\nendmodule\n" + TOPQ},
 'm11_overridden': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\nmodule top (input logic [5:0] i, output logic [5:0] o);\n  child #(.T(logic [5:0])) c (.i(i), .o(o));\nendmodule\n"},
 'm12_unit_enum_gen': {'dut.sv': "typedef enum logic [1:0] {A0, A1} e_t;\nmodule child #(parameter type T = e_t) ();\n  T s;\nendmodule\nmodule top;\n  for (genvar g = 0; g < 2; g++) begin : gb\n    child c ();\n  end\nendmodule\n"},
 'm13_packed_dim_default': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child #(parameter type T = q_t [1:0]) ();\n  T s;\nendmodule\nmodule top;\n  child c ();\nendmodule\n"},
 'm14_unit_typed_value_param': {'dut.sv': "typedef logic [5:0] q_t;\nmodule child #(parameter q_t V = 6'd3, parameter type T = q_t) ();\n  T s;\nendmodule\nmodule top;\n  child c ();\nendmodule\n"},
}
for c, fs in UNC.items():
    putf('UM', c, fs)
UNC2 = {
 'm15_module_in_include': {'dut.sv': "typedef logic [5:0] q_t;\n`include \"child.svh\"\n" + TOPQ,
                           'child.svh': "module child #(parameter type T = q_t) (input T i, output T o);\n  assign o = i;\nendmodule\n"},
 'm16_include_class': {'dut.sv': "`include \"cls.svh\"\nmodule child #(parameter type T = C) ();\n  T h;\nendmodule\nmodule top;\n  child c ();\nendmodule\n",
                       'cls.svh': "class C; int x; endclass\n"},
}
for c, fs in UNC2.items():
    putf('UM', c, fs)
# minimal pairs of the operator clause (default `4`, one property each)
OQ = {'q01_add': "4'd5 + 4'd2", 'q02_sub': "4'd5 - 4'd2", 'q03_mul': "4'd5 * 4'd2",
      'q04_tern_same': "1'b1 ? 4'd5 : 4'd6", 'q05_tern_mixed': "1'b1 ? 4'd5 : 8'd6",
      'q06_add_unsz': "4'd5 + 'd2", 'q07_ub101': "'b101", 'q08_ub1': "'b1"}
for c, v in OQ.items():
    put('OQ', c, CH.format(d="4") + "module top;\n  child #(.W(%s)) u();\nendmodule\n" % v)
