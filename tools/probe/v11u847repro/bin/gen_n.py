#!/usr/bin/env python3
# gen_n.py <outdir>: elaborated nets typed by a typedef name (v11u847 N).
import os, sys
out = sys.argv[1]
PK = lambda td: 'package pk;\n  %s\nendpackage\n' % td
L, LR, PA = 'typedef logic t_t;', 'typedef logic [3:0] t_t;', 'typedef logic [1:0][3:0] t_t;'
C = {
 'n01_netvec': PK(LR) + 'module top;\n  wire pk::t_t dv;\nendmodule\n',
 'n02_varvec': PK(LR) + 'module top;\n  pk::t_t dv;\nendmodule\n',
 'n03_unitnetvec': LR + '\nmodule top;\n  wire t_t dv;\nendmodule\n',
 'n04_net': PK(L) + 'module top;\n  wire pk::t_t dv;\nendmodule\n',
 'n05_unitnet': L + '\nmodule top;\n  wire t_t dv;\nendmodule\n',
 'n06_netexp': PK(L) + 'package px;\n  import pk::*;\n  export pk::t_t;\nendpackage\nmodule top;\n  wire px::t_t dv;\nendmodule\n',
 'n07_gennet': PK(L) + 'module top;\n  for (genvar i = 0; i < 3; i++) begin : g\n    wire pk::t_t dv;\n  end\nendmodule\n',
 'n08_gennetvec': PK(LR) + 'module top;\n  for (genvar i = 0; i < 3; i++) begin : g\n    wire pk::t_t dv;\n  end\nendmodule\n',
 'n09_portnetvec': PK(LR) + 'module top (input pk::t_t d, output pk::t_t q);\n  wire pk::t_t w;\n  assign w = d;\n  assign q = w;\nendmodule\n',
 'n10_ifnet': PK(L) + 'interface ifc;\n  wire pk::t_t dv;\nendinterface\nmodule top;\n  ifc u ();\nendmodule\n',
 'n11_netvecasg': PK(LR) + 'module top (input logic [3:0] d, output logic [3:0] q);\n  wire pk::t_t w;\n  assign w = d;\n  assign q = w;\nendmodule\n',
 'n12_twonets': PK(L) + 'module top;\n  wire pk::t_t a, b;\nendmodule\n',
 'n13_twonetsvec': PK(LR) + 'module top;\n  wire pk::t_t a, b;\nendmodule\n',
 'n14_packedarr': PK(PA) + 'module top;\n  wire pk::t_t dv;\nendmodule\n',
 'n15_twoinst': PK(LR) + 'module c;\n  wire pk::t_t dv;\nendmodule\nmodule top;\n  c u1 ();\n  c u2 ();\nendmodule\n',
 'n16_netinit': PK(LR) + 'module top;\n  wire pk::t_t dv = 4\'h3;\nendmodule\n',
 'n17_trinet': PK(L) + 'module top;\n  tri pk::t_t dv;\nendmodule\n',
 'n18_impnetvec': PK(LR) + 'module top;\n  import pk::*;\n  wire t_t dv;\nendmodule\n',
 'n19_netsigned': PK('typedef logic signed [7:0] t_t;') + 'module top;\n  wire pk::t_t dv;\nendmodule\n',
 'n20_netvec_used': PK(LR) + 'module top (output logic [3:0] q);\n  wire pk::t_t dv;\n  assign dv = 4\'h1;\n  assign q = dv;\nendmodule\n',
}
for k, v in C.items():
    p = os.path.join(out, 'N', k); os.makedirs(p, exist_ok=True)
    open(os.path.join(p, 'dut.sv'), 'w').write(v)
print(len(C))
