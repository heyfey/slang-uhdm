import os, sys
out = sys.argv[1]
def cell(n, decl, e, rest="1'b1, 1'b0, 1'b1, 1'b1"):
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write("module top();\ntypedef logic [0:4] f_t;\ntypedef struct packed { logic E; f_t M; } s_t;\nlocalparam bit A = 1'b0;\nlocalparam bit B = 1'b1;\n%s\nlocalparam s_t P = '{ E: 1'b1, M: {%s, %s} };\nendmodule\n" % (decl, e, rest))
cell('q01_nand_w4_ones', "localparam logic [3:0] R = 4'b1111;", "~&R")
cell('q02_nand_w4_notones', "localparam logic [3:0] R = 4'b1110;", "~&R")
cell('q03_nand_w32_ones', "localparam logic [31:0] R = 32'hFFFF_FFFF;", "~&R")
cell('q04_nand_w33_ones', "localparam logic [32:0] R = 33'h1_FFFF_FFFF;", "~&R")
cell('q05_xor_s3_neg', "localparam logic signed [2:0] R = -3'sd1;", "^R")
cell('q06_xor_s3_pos', "localparam logic signed [2:0] R = 3'sd3;", "^R")
cell('q07_xnor_s3_neg', "localparam logic signed [2:0] R = -3'sd1;", "~^R")
cell('q08_and_s3_neg', "localparam logic signed [2:0] R = -3'sd1;", "&R")
cell('q09_x_leaf_outside', "", "A && B", "1'bx, 1'b0, 1'b1, 1'b1")
cell('q10_or_s3_neg', "localparam logic signed [2:0] R = -3'sd4;", "|R")
cell('q11_nor_s3_neg', "localparam logic signed [2:0] R = -3'sd4;", "~|R")
cell('q12_lt_u64_msb_both', "localparam logic [63:0] R = 64'h8000_0000_0000_0000;", "R < 64'h8000_0000_0000_0001")
cell('q13_nand_s4_neg', "localparam logic signed [3:0] R = -4'sd2;", "~&R")
