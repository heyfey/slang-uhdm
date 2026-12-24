#!/usr/bin/env python3
"""gen4.py OUTDIR: the verifier's named cases (v11u823repro/cases/<X>/<name>)."""
import os
import sys

out = sys.argv[1]
c = {}


def m(t, lit):
    return f"module top #(parameter {t} P = {lit}) ();\nendmodule\n"


# W: the mask above 32 bits
c['W/w31_b01'] = m('bit [30:0]', "'b01")
c['W/w33_b01'] = m('bit [32:0]', "'b01")
c['W/w48_b01'] = m('logic [47:0]', "'b001")
c['W/w64_b01'] = m('bit [63:0]', "'b01")
c['W/w64_longint_b01'] = m('longint', "'b01")
c['W/w33_b1'] = m('bit [32:0]', "'b1")
c['W/w33_sb1'] = m('bit [32:0]', "'sb1")
c['W/w33_sb0'] = m('bit [32:0]', "'sb0")
c['W/w65_b01'] = m('bit [64:0]', "'b01")
# T: the written token
c['T/t_b1'] = m('int', "'b1")
c['T/t_b1u'] = m('int', "'b1_")
c['T/t_b0u'] = m('int', "'b0_")
c['T/t_bsp1'] = m('int', "'b 1")
c['T/t_B1u_l8'] = m('logic [7:0]', "'B1_")
c['T/t_b1uu_byte'] = m('byte', "'b1__")
c['T/t_b0u_l8'] = m('logic [7:0]', "'b0_")
# R: a reference initializer
pk = "package pk;\n  parameter int P = {};\nendpackage\nmodule top;\n  localparam int Q = pk::P;\nendmodule\n"
c['R/r_pkref_b1'] = pk.format("'b1")
c['R/r_pkref_sb1'] = pk.format("'sb1")
c['R/r_pkref_b01'] = pk.format("'b01")
c['R/r_pkref_sb0'] = pk.format("'sb0")
# D: defparam
c['D/d_def1_b01'] = ("module sub #(parameter int P = 'b01) ();\nendmodule\nmodule top;\n"
                     "  sub u1();\n  defparam u1.P = 1;\nendmodule\n")
c['D/d_def_b1'] = ("module sub #(parameter int P = 'b1) ();\nendmodule\nmodule top;\n"
                   "  sub u1();\n  sub u2();\n  defparam u2.P = 'b1;\nendmodule\n")
c['D/d_def_sb1'] = ("module sub #(parameter int P = 'sb1) ();\nendmodule\nmodule top;\n"
                    "  sub u1();\n  sub u2();\n  defparam u2.P = 5;\nendmodule\n")
# M: multi-dimensional targets
pre = "typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;\n"
c['M/m_l8_sb0'] = m('logic [7:0]', "'sb0")
c['M/m_l2x4_sb0'] = m('logic [1:0][3:0]', "'sb0")
c['M/m_sarr_sb0'] = pre + m('s_t [1:0]', "'sb0")
c['M/m_l2x4_b0u'] = m('logic [1:0][3:0]', "'b0_")
c['M/m_l2x4_sb1'] = m('logic [1:0][3:0]', "'sb1")
# V: interface port view
ifc = ("interface ifc #(parameter int P = {}) ();\n  logic [P:0] d;\n  modport mp(input d);\nendinterface\n"
       "module rd(ifc.mp x);\nendmodule\nmodule top;\n  ifc i1();\n  ifc #(.P(2)) i2();\n  rd r1(i1.mp);\n  rd r2(i2.mp);\nendmodule\n")
c['V/v_ifc_b01'] = ifc.format("'b01")
c['V/v_ifc_b1'] = ifc.format("'b1")
c['V/v_ifc_sb1'] = ifc.format("'sb1")
c['V/v_ifc1_b01'] = ("interface ifc #(parameter int P = 'b01) ();\n  logic d;\n  modport mp(input d);\nendinterface\n"
                     "module rd(ifc.mp x);\nendmodule\nmodule top;\n  ifc i1();\n  rd r1(i1.mp);\nendmodule\n")
# P: package copies
pi = "package pk;\n  parameter {} P = {};\nendpackage\nmodule top;\n  import pk::*;\nendmodule\n"
c['P/p_imp_int_b1'] = pi.format('int', "'b1")
c['P/p_imp_byte_b0'] = pi.format('byte', "'b0")
c['P/p_imp_l8_b1'] = pi.format('logic [7:0]', "'b1")
c['P/p_imp_integer_B1'] = pi.format('integer', "'B1")
c['P/p_imp_int_sb1'] = pi.format('int', "'sb1")
c['P/t_int_b1'] = "module top;\n  parameter int P = 'b1;\nendmodule\n"
c['P/p_two_b1'] = ("package pk;\n  parameter int P = 'b1;\nendpackage\nmodule a;\n  import pk::*;\nendmodule\n"
                   "module top;\n  import pk::*;\n  a u();\nendmodule\n")
c['P/p_lp_b0'] = "package pk;\n  localparam int P = 'b0;\nendpackage\nmodule top;\n  import pk::P;\n  logic [P:0] v;\nendmodule\n"
# B: law 1, names in a bound
c['B/b_modW'] = "module test #(parameter int W = 4);\n  class C;\n    localparam A = $bits(logic [W-1:0]);\n  endclass\nendmodule\n"
c['B/b_pkgcls'] = ("package pk;\n  parameter int W = 6;\n  class C;\n    localparam A = $bits(logic [W-1:0]);\n  endclass\nendpackage\n"
                   "module test;\nendmodule\n")
c['B/b_unit'] = "localparam int UW = 3;\nclass C;\n  localparam A = $bits(logic [UW-1:0]);\nendclass\nmodule test;\nendmodule\n"
c['B/b_enum'] = "typedef enum {E0, E1, E2, E3} e_t;\nclass C;\n  localparam A = $bits(logic [E3:0]);\nendclass\nmodule test;\nendmodule\n"
c['B/b_imp'] = ("package pk;\n  parameter int W = 6;\nendpackage\nimport pk::*;\nclass C;\n  localparam A = $bits(logic [W-1:0]);\nendclass\n"
                "module test;\nendmodule\n")
c['B/b_imp2'] = ("package pk;\n  parameter int W = 6;\nendpackage\npackage pq;\n  import pk::*;\n  class C;\n    localparam A = $bits(logic [W-1:0]);\n  endclass\nendpackage\n"
                 "module test;\nendmodule\n")
c['B/b_expimp'] = ("package pk;\n  parameter int W = 6;\nendpackage\npackage pq;\n  import pk::W;\n  class C;\n    localparam A = $bits(logic [W-1:0]);\n  endclass\nendpackage\n"
                   "module test;\nendmodule\n")
c['B/b_qual'] = ("package pk;\n  parameter int W = 6;\n  class C;\n    localparam A = $bits(logic [pk::W-1:0]);\n  endclass\nendpackage\n"
                 "module test;\nendmodule\n")
for k, src in c.items():
    d = os.path.join(out, k)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(c))
