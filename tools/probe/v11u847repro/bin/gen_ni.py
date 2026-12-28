#!/usr/bin/env python3
# gen_ni.py <outdir>: nets with an initializer typed by a typedef name (v11u847 NI,
# the landing check's boundary: which net of a net declaration assignment binds
# the listing and which a copy).
import os, sys
out = sys.argv[1]
PK = lambda td: 'package pk;\n  %s\nendpackage\n' % td
L, LR = 'typedef logic t_t;', 'typedef logic [3:0] t_t;'
SP = 'typedef struct packed { logic a; logic b; } t_t;'
M = lambda body: 'module top;\n' + body + 'endmodule\n'
C = {
 'i01_pkLR_lit': PK(LR) + M("  wire pk::t_t dv = 4'h3;\n"),
 'i02_pkL_lit': PK(L) + M("  wire pk::t_t dv = 1'b1;\n"),
 'i03_unitLR_lit': LR + '\n' + M("  wire t_t dv = 4'h3;\n"),
 'i04_unitL_lit': L + '\n' + M("  wire t_t dv = 1'b1;\n"),
 'i05_pkLR_tri': PK(LR) + M("  tri pk::t_t dv = 4'h3;\n"),
 'i06_pkLR_wand': PK(LR) + M("  wand pk::t_t dv = 4'h3;\n"),
 'i07_pkLR_two': PK(LR) + M("  wire pk::t_t dv = 4'h3, dw;\n"),
 'i08_pkLR_param': PK(LR) + M("  localparam P = 3;\n  wire pk::t_t dv = P;\n"),
 'i09_pkLR_expr': PK(LR) + M("  wire a;\n  wire pk::t_t dv = {4{a}};\n"),
 'i10_pkLR_net': PK(LR) + M("  wire [3:0] a;\n  wire pk::t_t dv = a;\n"),
 'i11_pkLR_delay': PK(LR) + M("  wire pk::t_t #1 dv = 4'h3;\n"),
 'i12_pkLR_gen': PK(LR) + M("  if (1) begin : g\n    wire pk::t_t dv = 4'h3;\n  end\n"),
 'i13_pkLR_iface': PK(LR) + "interface ifc;\n  wire pk::t_t dv = 4'h3;\nendinterface\n" + M("  ifc u ();\n"),
 'i14_pkLR_var': PK(LR) + M("  pk::t_t dv = 4'h3;\n"),
 'i15_pkL_var': PK(L) + M("  pk::t_t dv = 1'b1;\n"),
 'i16_pkLR_imp': PK(LR) + M("  import pk::*;\n  wire t_t dv = 4'h3;\n"),
 'i17_pkSP_lit': PK(SP) + M("  wire pk::t_t dv = 2'b01;\n"),
 'i18_localLR_lit': M("  typedef logic [3:0] t_t;\n  wire t_t dv = 4'h3;\n"),
 'i19_pkL_gen': PK(L) + M("  if (1) begin : g\n    wire pk::t_t dv = 1'b1;\n  end\n"),
 'i20_plain_lit': M("  wire [3:0] dv = 4'h3;\n"),
 'i21_pkL_net': PK(L) + M("  wire a;\n  wire pk::t_t dv = a;\n"),
 'i22_pkL_iface': PK(L) + "interface ifc;\n  wire pk::t_t dv = 1'b1;\nendinterface\n" + M("  ifc u ();\n"),
 'i23_pkL_two': PK(L) + M("  wire pk::t_t dv = 1'b1, dw;\n"),
 'i24_pkL_imp': PK(L) + M("  import pk::*;\n  wire t_t dv = 1'b1;\n"),
 'i25_pkLR_for': PK(LR) + M("  for (genvar i = 0; i < 2; i++) begin : g\n    wire pk::t_t dv = 4'h3;\n  end\n"),
 'i26_pkL_expr': PK(L) + M("  wire a, b;\n  wire pk::t_t dv = a & b;\n"),
 'i27_pkLR_constop': PK(LR) + M("  wire pk::t_t dv = 4'h1 + 4'h2;\n"),
 'i28_pkLR_paramop': PK(LR) + M("  localparam P = 3;\n  wire pk::t_t dv = P + 1;\n"),
 'i29_pkLR_not': PK(LR) + M("  wire [3:0] a;\n  wire pk::t_t dv = ~a;\n"),
 'i30_pkL_exprasg': PK(L) + M("  wire a, b, c;\n  wire pk::t_t dv = a & b;\n  assign dv = c;\n"),
 'i31_pkL_twoinit': PK(L) + M("  wire pk::t_t dv = 1'b1, dw = 1'b0;\n"),
 'i32_pkL_exprinst': PK(L) + "module c;\n  wire a, b;\n  wire pk::t_t dv = a & b;\nendmodule\n" + M("  c u1 ();\n  c u2 ();\n"),
 'i33_pkL_litinst': PK(L) + "module c;\n  wire pk::t_t dv = 1'b1;\nendmodule\n" + M("  c u1 ();\n  c u2 ();\n"),
 'i34_pkLR_litasg': PK(LR) + M("  wire [3:0] c;\n  wire pk::t_t dv = 4'h3;\n  assign dv = c;\n"),
 'i35_pkL_exp': PK(L) + 'package px;\n  import pk::*;\n  export pk::t_t;\nendpackage\n' + M("  wire px::t_t dv = 1'b1;\n"),
 'i36_pkL_exprexp': PK(L) + 'package px;\n  import pk::*;\n  export pk::t_t;\nendpackage\n' + M("  wire a, b;\n  wire px::t_t dv = a & b;\n"),
}
for k, v in C.items():
    p = os.path.join(out, 'NI', k); os.makedirs(p, exist_ok=True)
    open(os.path.join(p, 'dut.sv'), 'w').write(v)
