#!/usr/bin/env python3
"""Held-out attack grid of pass 586 (verifier). Usage: mkgrid.py <outdir>.
AE: the member value of a struct pattern written as a cast (law 3).
AO: an untyped parameter's override actual / default (laws 1 and 2)."""
import os, sys
out = sys.argv[1]

def w(grp, name, text):
    d = os.path.join(out, grp, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text)

PKG_HEAD = """package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef enum bit [1:0] {BS_A, BS_B} bsel_e;
  typedef enum {QA, QB, QC} q_e;
  typedef sel_e sel2_e;
  typedef int myint_t;
  typedef bit mybit_t;
  typedef logic [3:0] nib_t;
  localparam int PV = 6;
  typedef struct packed { logic [7:0] hd; %s fld; logic tl; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, fld: %s, tl: 1'b1 };
endpackage
module dut import cfg_pkg::*; (output logic [%d:0] q);
  assign q = CFG;
endmodule
"""
def ae(name, val, mtype='logic [3:0]', mw=4):
    w('AE', name, PKG_HEAD % (mtype, val, 8 + mw + 1 - 1))

# keyword targets, operand forms
ae('x01_int_dec', "int'(7)")
ae('x02_int_sized', "int'(4'd9)")
ae('x03_int_wide8', "int'(8'hF3)")
ae('x04_int_neg', "int'(-1)")
ae('x05_int_xdig', "int'(4'b1x01)")
ae('x06_int_op65', "int'(65'h1_0000_0005)")
ae('x07_longint_shl40', "longint'(1 << 40)")
ae('x08_longint_dec', "longint'(5)")
ae('x09_shortint_ffff', "shortint'(16'hFFFF)")
ae('x10_shortint_300', "shortint'(300)")
ae('x11_integer_neg', "integer'(-1)")
ae('x12_integer_dec', "integer'(12)")
ae('x13_bit_3', "bit'(3)")
ae('x14_bit_xbit0', "bit'(4'b000x)")
ae('x15_logic_neg', "logic'(-1)")
ae('x16_logic_2', "logic'(2)")
ae('x17_byte_5', "byte'(5)")
ae('x18_time_5', "time'(5)")
ae('x19_tdint_7', "myint_t'(7)")
ae('x20_tdbit_1', "mybit_t'(1)")
ae('x21_signed_cast', "signed'(4'd3)")
ae('x22_const_cast', "const'(4'd3)")
ae('x23_int_param', "int'(PV)")
ae('x24_int_expr', "int'(2 + 3)")
ae('x25_int_fill1', "int'('1)")
ae('x26_int_fill0', "int'('0)")
ae('x27_longint_ovf32', "longint'(32'hFFFF_FFFF + 1)")
ae('x28_mint_int', "int'(7)", 'int', 32)
ae('x29_mbit_bit', "bit'(1)", 'bit', 1)
ae('x30_int_enumname', "int'(SEL_B)")
ae('x31_logic_sneg', "logic'(4'sb1111)")
ae('x32_int_mul_ovf', "longint'(100000 * 100000)")
ae('x33_int_signedsz', "int'(4'sb1111)")
ae('x34_shortint_7', "shortint'(7)")
ae('x35_tdnib_7', "nib_t'(7)")
ae('x36_logic_1', "logic'(1)")
ae('x37_bit_xfill', "bit'('x)")
ae('x38_int_hex', "int'('hC)")
# enum targets
ae('y01_enum_dec', "sel_e'(2)")
ae('y02_enum_shl40', "sel_e'(1 << 40)")
ae('y03_enum_sized', "sel_e'(4'd2)")
ae('y04_enum_neg2', "sel_e'(-2)")
ae('y05_enum_xfill', "sel_e'('x)")
ae('y06_enum_wide8', "sel_e'(8'hFF)")
ae('y07_enum_param', "sel_e'(PV)")
ae('y08_enum_expr', "sel_e'(2 + 1)")
ae('y09_benum_dec', "bsel_e'(2)")
ae('y10_tdenum_dec', "sel2_e'(1)")
ae('y11_intenum_dec', "q_e'(1)")
ae('y12_enum_ovf32', "sel_e'(32'hFFFF_FFFF + 1)")
ae('y13_enum_mul_ovf', "sel_e'(100000 * 100000)")
ae('y14_enum_xdig', "sel_e'(2'b1x)")
ae('y15_enum_ssized', "sel_e'(4'sb1110)")
ae('y16_enum_name', "sel_e'(SEL_C)")
ae('y17_menum_dec', "sel_e'(2)", 'sel_e', 2)

# placement
ST = "typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;\n  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;\n"
w('AE', 'z01_pkg_parameter', """package cfg_pkg;
  %s  parameter rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  parameter rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFG;
  assign r = CFE;
endmodule
""" % ST)
w('AE', 'z02_unit_lp', """%slocalparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
localparam rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
module dut (output logic [12:0] q, output logic [12:0] r);
  assign q = CFG;
  assign r = CFE;
endmodule
""" % ST.replace('  typedef', 'typedef'))
w('AE', 'z03_module_lp', """module dut (output logic [12:0] q, output logic [12:0] r);
  %s  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  localparam rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
  assign q = CFG;
  assign r = CFE;
endmodule
""" % ST)
w('AE', 'z04_nested', """package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [3:0] fld; logic [1:0] es; } in_t;
  typedef struct packed { logic [7:0] hd; in_t inr; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, inr: '{ fld: int'(7), es: sel_e'(2) } };
endpackage
module dut import cfg_pkg::*; (output logic [13:0] q);
  assign q = CFG;
endmodule
""")
w('AE', 'z05_array', """package cfg_pkg;
  %s  localparam rec_t CFA [2] = '{ '{ hd: 8'd3, fld: int'(7), tl: 1'b1 }, '{ hd: 8'd4, fld: sel_e'(2), tl: 1'b0 } };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFA[0];
  assign r = CFA[1];
endmodule
""" % ST)
w('AE', 'z06_default_key', """package cfg_pkg;
  typedef struct packed { logic [3:0] fa; logic [3:0] fb; } rec_t;
  localparam rec_t CFG = '{ default: int'(5) };
endpackage
module dut import cfg_pkg::*; (output logic [7:0] q);
  assign q = CFG;
endmodule
""")
w('AE', 'z07_positional', """package cfg_pkg;
  %s  localparam rec_t CFG = '{ 8'd3, int'(7), 1'b1 };
  localparam rec_t CFE = '{ 8'd3, sel_e'(2), 1'b1 };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFG;
  assign r = CFE;
endmodule
""" % ST)
w('AE', 'z08_explicit_import', """package cfg_pkg;
  %s  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  localparam rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
endpackage
module dut (output logic [12:0] q, output logic [12:0] r);
  import cfg_pkg::CFG;
  assign q = CFG;
  assign r = cfg_pkg::CFE;
endmodule
""" % ST)
w('AE', 'z09_two_importers', """package cfg_pkg;
  %s  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  localparam rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
endpackage
module leaf import cfg_pkg::*; (output logic [12:0] q);
  assign q = CFE;
endmodule
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFG;
  leaf u_leaf (.q(r));
endmodule
""" % ST)
w('AE', 'z10_unused', """package cfg_pkg;
  %s  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  localparam rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
endpackage
module dut (output logic q);
  assign q = 1'b0;
endmodule
""" % ST)
w('AE', 'z11_func_use', """package cfg_pkg;
  %s  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  function automatic logic [3:0] get_fld();
    return CFG.fld;
  endfunction
endpackage
module dut import cfg_pkg::*; (output logic [3:0] q);
  assign q = get_fld();
endmodule
""" % ST)

# ---- AO: override actuals / defaults ----
def ao(name, default, actual, extra=''):
    dflt = f" = {default}" if default is not None else ''
    w('AO', name, f"""module leaf #(parameter WD{dflt}) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
{extra}  leaf #(.WD({actual})) u_leaf (.y(q));
endmodule
""")
ao('o01_clog2_shl40_d32', '32', '$clog2(1 << 40)')
ao('o02_clog2_shl20_d32', '32', '$clog2(1 << 20)')
ao('o03_clog2_mulovf_d32', '32', '$clog2(100000 * 100000)')
ao('o04_clog2_pow40_d32', '32', '$clog2(2 ** 40)')
ao('o05_clog2_neg_d32', '32', '$clog2(-1)')
ao('o06_clog2_zero_d32', '32', '$clog2(0)')
ao('o07_signed_clog2_d32', '32', '$signed($clog2(8))')
ao('o08_unsigned_neg_d32', '32', '$unsigned(-5)')
ao('o09_signed_neg_d32', '32', '$signed(-5)')
ao('o10_bits_shl40_d32', '32', '$bits(1 << 40)')
ao('o11_size_arr_d32', '32', '$size(mem)', '  logic [7:0] mem [0:9];\n')
ao('o12_high_arr_d32', '32', '$high(mem)', '  logic [7:0] mem [2:9];\n')
ao('o13_clog2_d_neg', '-1', '$clog2(8)')
ao('o14_clog2_d_sbased', "8'shFF", '$clog2(8)')
ao('o15_clog2_d_xdig', "8'bx", '$clog2(8)')
ao('o16_clog2_d_zx4', "4'bz01x", '$clog2(8)')
ao('o17_clog2_d_s65', "65'shF", '$clog2(8)')
ao('o18_clog2_d_x128', "128'hx", '$clog2(8)')
ao('o19_clog2_d_str', '"ab"', '$clog2(8)')
ao('o20_clog2_d_real', '1.5', '$clog2(8)')
ao('o21_clog2_d_fill1', "'1", '$clog2(8)')
ao('o22_clog2_nodef', None, '$clog2(8)')
ao('o23_signed_nodef', None, '$signed(13)')
ao('o24_signed_neg_d64', "64'h0", '$signed(-5)')
ao('o25_clog2_nested_shl40', '32', '$clog2($clog2(1 << 40))')
ao('o26_unsigned_shl40_d64', "64'h0", '$unsigned(1 << 40)')
ao('o27_lit13_ds65', "65'sh1", '13')
ao('o28_lit13_dx65', "65'bx1", '13')
ao('o29_lit13_ddec65', "65'd1", '13')
ao('o30_neg1_d128', "128'h0", '-1')
ao('o31_neg1_d64', "64'h0", '-1')
ao('o32_shl40_d128', "128'h0", '1 << 40')
ao('o33_shl40_d64', "64'h0", '1 << 40')
ao('o34_clog2_d128', "128'h0", '$clog2(8192)')
ao('o35_lit_big_d128', "128'h0", '18446744073709551615')
ao('o36_signed_d128', "128'h0", '$signed(13)')
ao('o37_lit13_dexpr65', "65'h1 + 1", '13')
ao('o38_clog2_d_sdec', "-8'sd3", '$clog2(8)')
ao('o39_low_arr_d8', "8'h0", '$low(mem)', '  logic [7:0] mem [2:9];\n')
ao('o40_clog2_shl40_d64', "64'h0", '$clog2(1 << 40)')
ao('o41_clog2_shl31_d32', '32', '$clog2(1 << 31)')
ao('o42_clog2_add_ovf_d32', '32', '$clog2(32\'hFFFFFFFF + 1)')
ao('o43_clog2_dec_big_d32', '32', '$clog2(5000000000)')
ao('o44_signed_unsigned_d32', '32', '$signed($unsigned(13))')
ao('o45_unsigned_signed_d32', '32', '$unsigned($signed(13))')
ao('o46_clog2_lparam_d32', '32', '$clog2(LW)', '  localparam int LW = 1 << 20;\n')
ao('o47_clog2_mul_d32', '32', '$clog2(1000 * 1000)')
ao('o48_signed_shl40_d64', "64'h0", '$signed(1 << 40)')
# second batch
ae('x39_bit_neg', "bit'(-1)")
ae('x40_int_ffff', "int'(32'hFFFF_FFFF)")
ae('x41_bit_x0x1', "bit'(4'b0x01)")
ae('y18_enum_negsized', "sel_e'(-4'sd2)")
ae('y19_enum_usized', "sel_e'(4'd14)")
ae('y20_enum_shl20', "sel_e'(1 << 20)")
ao('a01_bits_sized_d32', '32', "$bits(4'd3)")
ao('a02_bits_dec_d32', '32', '$bits(3)')
ao('a03_bits_add_d32', '32', '$bits(3 + 4)')
ao('a04_bits_lparam_d32', '32', '$bits(LW)', '  localparam int LW = 5;\n')
ao('a05_bits_sizedadd_d32', '32', "$bits(8'd1 + 8'd2)")
ao('a07_lit_nodef', None, '13')
ao('a08_lit_d_real', '1.5', '13')
ao('a09_signed_neg_d128', "128'h0", '$signed(-5)')
ao('a11_unsigned_pow40_d64', "64'h0", '$unsigned(2 ** 40)')
ao('a12_unsigned_pow20_d64', "64'h0", '$unsigned(2 ** 20)')
ao('a13_lit_neg_d65', "65'h0", '-3')
ao('a14_lit13_d128', "128'h0", '13')
ao('a15_clog2_negparam_d32', '32', '$clog2(NG)', '  localparam int NG = -4;\n')
ao('a16_bits_var_d32', '32', '$bits(vv)', '  logic [11:0] vv;\n')
# third batch: operator forms under $unsigned / $signed
ao('b01_unsigned_shl4_d32', '32', '$unsigned(1 << 4)')
ao('b02_unsigned_mul_d32', '32', '$unsigned(3 * 4)')
ao('b03_unsigned_sub_d32', '32', '$unsigned(7 - 2)')
ao('b04_unsigned_div_d32', '32', '$unsigned(8 / 2)')
ao('b05_unsigned_and_d32', '32', '$unsigned(7 & 3)')
ao('b06_unsigned_pow3_d32', '32', '$unsigned(2 ** 3)')
ao('b07_unsigned_add_d32', '32', '$unsigned(3 + 4)')
ao('b08_signed_mul_d32', '32', '$signed(3 * 4)')
ao('b09_signed_pow3_d32', '32', '$signed(2 ** 3)')
ao('b10_unsigned_shr_d32', '32', '$unsigned(64 >> 2)')
ao('b11_unsigned_mod_d32', '32', '$unsigned(7 % 3)')
ao('b12_unsigned_or_d32', '32', '$unsigned(4 | 1)')
ao('b13_unsigned_not_d32', '32', '$unsigned(~5)')
ao('b14_unsigned_lnot_d32', '32', '$unsigned(!5)')
ao('b15_unsigned_cond_d32', '32', '$unsigned(1 ? 3 : 4)')
ao('b16_pow3_d32', '32', '2 ** 3')
# fourth batch
ae('x42_int_shl40_shr20', "int'((1 << 40) >> 20)")
ae('x43_int_shl4_shr2', "int'((1 << 4) >> 2)")
ao('b17_unsigned_negop_d32', '32', '$unsigned(-(3 + 4))')
ao('b18_unsigned_xor_d32', '32', '$unsigned(7 ^ 2)')
ao('b19_unsigned_nested_d32', '32', '$unsigned(1 + 2 + 3)')
# fifth batch: minimal pairs
ae('x44_int_bin', "int'(4'b1001)")
ae('x45_int_op64', "int'(64'h1_0000_0005)")
ae('y21_tdenum_dec2', "sel2_e'(2)")
ae('y22_enum_usized_b', "sel_e'(4'b1110)")
ao('a17_clog2_clog2_shl20', '32', '$clog2($clog2(1 << 20))')
# sixth batch: where the instance stands
w('AO', 'g01_generate_inst', """module leaf #(parameter WD = 32) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  if (1) begin : gb
    leaf #(.WD($clog2(8192))) u_leaf (.y(q));
  end
endmodule
""")
w('AO', 'g02_interface_inst', """interface bus_if #(parameter WD = 32) ();
  logic [7:0] d;
endinterface
module dut (output logic [7:0] q);
  bus_if #(.WD($clog2(8192))) u_if ();
  assign q = u_if.d;
endmodule
""")
w('AO', 'g03_two_insts', """module leaf #(parameter WD = 32, parameter SG = 16) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q, output logic [7:0] r);
  leaf #(.WD($clog2(8192)), .SG($signed(13))) u_a (.y(q));
  leaf #(.WD($unsigned(3 * 4)), .SG(7)) u_b (.y(r));
endmodule
""")
# seventh batch: the call-name boundary as a one-token pair
ao('c01_clog2_8192_d32', '32', '$clog2(8192)')
ao('c02_countones_8192_d32', '32', '$countones(8192)')
