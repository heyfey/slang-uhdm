import os, sys
out = sys.argv[1]
def cell(n, decl, e):
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write("module top();\ntypedef logic [0:4] f_t;\ntypedef struct packed { logic E; f_t M; } s_t;\n%s\nlocalparam s_t P = '{ E: 1'b1, M: {%s, 1'b1, 1'b0, 1'b1, 1'b1} };\nendmodule\n" % (decl, e))
for w, b in [(8,7),(16,15),(31,30),(32,31),(33,32),(40,36),(63,62),(64,0),(64,31),(64,32),(64,60),(64,63)]:
    v = 1 << b
    hx = '%x' % v
    cell('r_or_w%d_b%d' % (w, b), "localparam logic [%d:0] R = %d'h%s;" % (w-1, w, hx), '|R')
for w, b in [(32,31),(33,32),(64,60)]:
    v = 1 << b
    cell('r_xor_w%d_b%d' % (w, b), "localparam logic [%d:0] R = %d'h%s;" % (w-1, w, '%x' % v), '^R')
    cell('r_nor_w%d_b%d' % (w, b), "localparam logic [%d:0] R = %d'h%s;" % (w-1, w, '%x' % v), '~|R')
cell('r_and_w64_ones', "localparam logic [63:0] R = 64'hFFFF_FFFF_FFFF_FFFF;", '&R')
cell('r_and_w33_ones', "localparam logic [32:0] R = 33'h1_FFFF_FFFF;", '&R')
cell('r_and_w32_ones', "localparam logic [31:0] R = 32'hFFFF_FFFF;", '&R')
cell('r_or_lit64_b60', "", "|64'h1000_0000_0000_0000")
cell('r_or_lit33_b32', "", "|33'h1_0000_0000")
cell('c_gt_w64_msb', "localparam logic [63:0] R = 64'h8000_0000_0000_0000;", "R > 64'h1")
cell('c_gt_w64_b62', "localparam logic [63:0] R = 64'h4000_0000_0000_0000;", "R > 64'h1")
cell('c_gt_w32_msb', "localparam logic [31:0] R = 32'h8000_0000;", "R > 32'h1")
cell('c_gt_w33_b32', "localparam logic [32:0] R = 33'h1_0000_0000;", "R > 33'h1")
cell('c_eq_w64_msb', "localparam logic [63:0] R = 64'h8000_0000_0000_0000;", "R == 64'h8000_0000_0000_0000")
cell('l_and_w64_b60', "localparam logic [63:0] R = 64'h1000_0000_0000_0000;", "R && 1'b1")
cell('l_and_w33_b32', "localparam logic [32:0] R = 33'h1_0000_0000;", "R && 1'b1")
cell('l_not_w33_b32', "localparam logic [32:0] R = 33'h1_0000_0000;", "!R")
