import os, sys
out = sys.argv[1]
PARAMS = """localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam logic PX = 1'bx;
localparam logic [63:0] W64 = 64'h1000_0000_0000_0000;
localparam logic [64:0] W65 = 65'h1_0000_0000_0000_0000;
localparam logic [63:0] Q64 = 64'h1000_0000_0000_0000;
localparam logic [64:0] Q65 = 65'h0_1000_0000_0000_0000;
"""
def cell(n, mtype, m, extra_members="", extra=""):
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    s = "module top();\ntypedef %s f_t;\ntypedef struct packed { logic E; f_t M;%s } s_t;\n%s%slocalparam s_t P = '{ E: 1'b1, M: %s };\nendmodule\n" % (mtype, extra_members, PARAMS, extra, m)
    open(os.path.join(d, 'dut.sv'), 'w').write(s)
# value pairs (X leaf, width > 64)
cell('x01_zero_and_a', 'logic [0:4]', "{1'b0 && A, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x02_x_and_a', 'logic [0:4]', "{1'bx && A, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x03_px_and_b', 'logic [0:4]', "{PX && B, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x04_redxor_x', 'logic [0:4]', "{^4'b1x01, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x05_redxor_known', 'logic [0:4]', "{^4'b1101, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x06_eq_x', 'logic [0:4]', "{4'b1010 != 4'b1x10, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('x07_eq_known', 'logic [0:4]', "{4'b1010 != 4'b1110, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y01_redor_64', 'logic [0:4]', "{|W64, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y02_redor_65', 'logic [0:4]', "{|W65, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y03_not_64', 'logic [0:4]', "{!W64, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y04_not_65', 'logic [0:4]', "{!W65, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y05_gt_64', 'logic [0:4]', "{Q64 > 64'h1, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y06_gt_65', 'logic [0:4]', "{Q65 > 65'h1, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y07_eq_65', 'logic [0:4]', "{Q65 == 65'h0_1000_0000_0000_0000, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('y08_land_65', 'logic [0:4]', "{W65 && B, 1'b1, 1'b0, 1'b1, 1'b1}")
# sign pairs
cell('s01_uns_eq_uns', 'logic [0:4]', "{4'b1000 == 4'b1000, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic [3:0] UN = 4'b1000;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
cell('s02_sneg_eq_uns', 'logic [0:4]', "{SN == 4'b1000, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic [3:0] UN = 4'b1000;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
cell('s03_spos_eq_uns', 'logic [0:4]', "{SP == 4'b0011, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic [3:0] UN = 4'b1000;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
cell('s04_sneg_ge_uns0', 'logic [0:4]', "{SN >= 1'b0, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
cell('s05_spos_ge_uns0', 'logic [0:4]', "{SP >= 1'b0, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
cell('s06_slit_neg_eq', 'logic [0:4]', "{3'sb111 == 4'sb1111, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('s07_slit_pos_eq', 'logic [0:4]', "{3'sb011 == 4'sb0011, 1'b1, 1'b0, 1'b1, 1'b1}")
cell('s08_int_neg_land', 'logic [0:4]', "{I && B, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam int I = -1;\n")
cell('s09_int_neg_eq_hex', 'logic [0:4]', "{I == 32'hFFFFFFFF, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam int I = -1;\nlocalparam int J = 1;\n")
cell('s10_int_pos_eq_hex', 'logic [0:4]', "{J == 32'h00000001, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam int I = -1;\nlocalparam int J = 1;\n")
cell('s11_sneg_lt_sneg', 'logic [0:4]', "{SN < SP, 1'b1, 1'b0, 1'b1, 1'b1}", extra="localparam logic signed [3:0] SN = -4'sd8;\nlocalparam logic signed [3:0] SP = 4'sd3;\n")
# width law
cell('w01_9_into_2', 'logic [1:0]', "{A && B, 8'hA5}")
cell('w02_1_into_8', 'logic [7:0]', "{A || B}")
cell('w03_72_member_72', 'logic [71:0]', "{A && B, B || A, 64'hDEAD_BEEF_0123_4567, 6'b101010}")
cell('w04_72_member_66', 'logic [71:0]', "{A && B, B || A, 64'hDEAD_BEEF_0123_4567}")
cell('w05_72_member_lits_68', 'logic [71:0]', "{64'hDEAD_BEEF_0123_4567, 4'hF}")
cell('w06_repl_op', 'logic [0:2]', "{3{A || B}}")
cell('w07_concat_repl_op', 'logic [0:4]', "{{3{A || B}}, 2'b01}")
cell('w08_nested_concat_op', 'logic [0:4]', "{{A && B, 1'b1}, 3'b101}")
cell('w09_nested_concat_bitand', 'logic [0:4]', "{{A & B, 1'b1}, 3'b101}")
cell('w10_signed_member_4', 'logic signed [4:0]', "{A && B, 1'b1, 1'b1, 1'b1}")
cell('w11_signed_member_5', 'logic signed [4:0]', "{A && B, 1'b1, 1'b1, 1'b1, 1'b0}")
cell('w12_repl_lit_into_5', 'logic [0:4]', "{2{2'b10}}")
cell('w13_refs_lits_9_into_2', 'logic [1:0]', "{B, 8'hA5}")
cell('w14_1_into_8_lit', 'logic [7:0]', "{1'b1}")
cell('w15_bitand_4_into_5', 'logic [0:4]', "{A & B, 1'b1, 1'b0, 1'b1}")
cell('w16_bitand_6_into_5', 'logic [0:4]', "{A & B, 1'b1, 1'b0, 1'b1, 1'b1, 1'b0}")
cell('w17_int_member', 'int', "{A && B, 1'b1, 1'b0, 1'b1}")
