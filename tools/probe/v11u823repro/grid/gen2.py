#!/usr/bin/env python3
"""gen2.py OUTDIR: the held-out grid of law 2 (unsized binary defaults)."""
import os
import sys

out = sys.argv[1]
cells = {}


def hdr(t, lit, name='top'):
    return f"module {name} #(parameter {t} P = {lit}) ();\nendmodule\n"


# digits at int
dig = {'d_b0': "'b0", 'd_b1': "'b1", 'd_b00': "'b00", 'd_b01': "'b01", 'd_b10': "'b10",
       'd_b11': "'b11", 'd_b0001': "'b0001", 'd_b1000': "'b1000", 'd_b1_0': "'b1_0",
       'd_b0_1': "'b0_1", 'd_b_1': "'b_1", 'd_b1u': "'b1_", 'd_bsp1': "'b 1", 'd_bsp01': "'b 01",
       'd_bx': "'bx", 'd_bz': "'bz", 'd_b1x': "'b1x", 'd_b01x': "'b01x", 'd_bx1': "'bx1",
       'd_b0z1': "'b0z1", 'd_b00000000000000000000000000000001': "'b00000000000000000000000000000001",
       'd_b0_0_1': "'b0_0_1", 'd_b000': "'b000"}
for k, v in dig.items():
    cells[k] = hdr('int', v)
# bases at int
bas = {'b_B1': "'B1", 'b_B01': "'B01", 'b_B0': "'B0", 'b_h1': "'h1", 'b_h01': "'h01", 'b_o1': "'o1",
       'b_o01': "'o01", 'b_d1': "'d1", 'b_sh1': "'sh1", 'b_sd1': "'sd1", 'b_so1': "'so1",
       'b_H1': "'H1", 'b_sB1': "'sB1", 'b_SB01': "'SB01"}
for k, v in bas.items():
    cells[k] = hdr('int', v)
# sign letter at int
sg = {'s_sb1': "'sb1", 's_Sb1': "'Sb1", 's_sb0': "'sb0", 's_Sb0': "'Sb0", 's_sb10': "'sb10",
      's_sb11': "'sb11", 's_sb01': "'sb01", 's_sb00': "'sb00", 's_sbsp1': "'sb 1", 's_sb1u': "'sb1_"}
for k, v in sg.items():
    cells[k] = hdr('int', v)
# surroundings at int
sur = {'x_par1': "('b1)", 'x_par01': "(('b01))", 'x_plus0': "'b1 + 0", 'x_neg': "-'b1",
       'x_not': "~'b1", 'x_cast': "int'('b1)", 'x_cast01': "int'('b01)", 'x_parsb1': "('sb1)",
       'x_tern': "1 ? 'b01 : 'b0", 'x_concat': "{'b01}"}
for k, v in sur.items():
    cells[k] = hdr('int', v)
cells['x_macro1'] = "`define ONE 'b1\n" + hdr('int', '`ONE')
cells['x_macro01'] = "`define ONE 'b01\n" + hdr('int', '`ONE')
cells['x_macrosb1'] = "`define ONE 'sb1\n" + hdr('int', '`ONE')
cells['x_chain1'] = "module top #(parameter int Q = 'b1, parameter int P = Q) ();\nendmodule\n"
cells['x_chain01'] = "module top #(parameter int Q = 'b01, parameter int P = Q) ();\nendmodule\n"
cells['x_chainsb1'] = "module top #(parameter int Q = 'sb1, parameter int P = Q) ();\nendmodule\n"
cells['x_chainU01'] = "module top #(parameter Q = 'b01, parameter int P = Q) ();\nendmodule\n"
# targets x literal
tg = {'int': 'int', 'intu': 'int unsigned', 'integer': 'integer', 'integeru': 'integer unsigned',
      'shortint': 'shortint', 'shortintu': 'shortint unsigned', 'byte': 'byte', 'byteu': 'byte unsigned',
      'bit': 'bit', 'logic': 'logic', 'reg': 'reg', 'l8': 'logic [7:0]', 'ls8': 'logic signed [7:0]',
      'b31': 'bit [30:0]', 'impl32': '[31:0]', 'impl33': '[32:0]', 'b33': 'bit [32:0]', 'l16': 'logic [15:0]',
      'longint': 'longint', 'b63': 'bit [62:0]', 'b64': 'bit [63:0]', 'impls8': 'signed [7:0]',
      'l2x4': 'logic [1:0][3:0]', 'intsg': 'int signed', 'l0_7': 'logic [0:7]', 'time': 'time'}
lits = {'b1': "'b1", 'b01': "'b01", 'sb1': "'sb1", 'sb0': "'sb0", 'b0': "'b0"}
for tk, t in tg.items():
    for lk, l in lits.items():
        cells[f't_{tk}_{lk}'] = hdr(t, l)
for lk, l in lits.items():
    cells[f't_untyped_{lk}'] = hdr('', l).replace('parameter  P', 'parameter P')
    cells[f't_struct_{lk}'] = ("typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;\n" + hdr('s_t', l))
    cells[f't_typeparam_{lk}'] = f"module top #(parameter type T = logic [5:0], parameter T P = {l}) ();\nendmodule\n"
    cells[f't_tdef_{lk}'] = "typedef logic [11:0] w_t;\n" + hdr('w_t', l)
    cells[f't_enumcast_{lk}'] = ("typedef enum logic [2:0] {A, B, C} e_t;\n" + hdr('e_t', f"e_t'({l})"))
# declarations
for lk, l in [('b1', "'b1"), ('b01', "'b01"), ('sb1', "'sb1"), ('sb0', "'sb0")]:
    cells[f'k_body_{lk}'] = f"module top;\n  parameter int P = {l};\nendmodule\n"
    cells[f'k_lp_{lk}'] = f"module top;\n  localparam int P = {l};\nendmodule\n"
    cells[f'k_lphdr_{lk}'] = f"module top #(localparam int P = {l}) ();\nendmodule\n"
    cells[f'k_ifc_{lk}'] = f"interface ifc #(parameter int P = {l}) ();\nendinterface\nmodule top;\n  ifc i();\nendmodule\n"
    cells[f'k_ifctop_{lk}'] = f"interface top #(parameter int P = {l}) ();\nendinterface\n"
    cells[f'k_prog_{lk}'] = f"program top #(parameter int P = {l}) ();\nendprogram\n"
    cells[f'k_cls_{lk}'] = f"class C #(parameter int P = {l});\nendclass\nmodule top;\n  C c;\nendmodule\n"
    cells[f'k_clslp_{lk}'] = f"class C;\n  localparam int P = {l};\nendclass\nmodule top;\nendmodule\n"
    cells[f'k_pkg_{lk}'] = f"package pk;\n  parameter int P = {l};\nendpackage\nmodule top;\n  import pk::*;\nendmodule\n"
    cells[f'k_sub_{lk}'] = f"module sub #(parameter int P = {l}) ();\nendmodule\nmodule top;\n  sub u();\nendmodule\n"
    cells[f'k_sub2_{lk}'] = f"module sub #(parameter int P = {l}) ();\nendmodule\nmodule top;\n  sub u1();\n  sub u2();\nendmodule\n"
    cells[f'k_genif_{lk}'] = f"module sub #(parameter int P = {l}) ();\nendmodule\nmodule top;\n  if (1) begin : g\n    sub u();\n  end\nendmodule\n"
    cells[f'k_genfor_{lk}'] = f"module sub #(parameter int P = {l}) ();\nendmodule\nmodule top;\n  for (genvar i = 0; i < 3; i++) begin : g\n    sub u();\n  end\nendmodule\n"
    cells[f'k_arr_{lk}'] = f"module sub #(parameter int P = {l}) ();\nendmodule\nmodule top;\n  sub u[2:0]();\nendmodule\n"
    cells[f'k_mixed_{lk}'] = f"module top #(parameter int A = 3, parameter int P = {l}, parameter logic [7:0] Q = {l}) ();\nendmodule\n"
# overrides: two instances, one overriding
for dk, dl in [('b1', "'b1"), ('b01', "'b01"), ('sb1', "'sb1"), ('n5', '5')]:
    for ok, ol in [('b1', "'b1"), ('one', '1'), ('sb1', "'sb1"), ('b01', "'b01")]:
        cells[f'o_{dk}_by_{ok}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                                     f"  sub u1();\n  sub #(.P({ol})) u2();\nendmodule\n")
    cells[f'o_def_{dk}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                             f"  sub u1();\n  sub u2();\n  defparam u2.P = 'b1;\nendmodule\n")
    cells[f'o_def1_{dk}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                              f"  sub u1();\n  defparam u1.P = 1;\nendmodule\n")
    cells[f'o_genfor_{dk}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                                f"  for (genvar i = 0; i < 2; i++) begin : g\n    sub #(.P(i)) u();\n  end\n  sub w();\nendmodule\n")
    cells[f'o_pos_{dk}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                             f"  sub #('b1) u1();\n  sub u2();\nendmodule\n")
    cells[f'o_ifc_{dk}'] = (f"interface ifc #(parameter int P = {dl}) ();\n  logic [P:0] d;\n  modport mp(input d);\nendinterface\n"
                             f"module rd(ifc.mp x);\nendmodule\nmodule top;\n  ifc i1();\n  ifc #(.P(2)) i2();\n  rd r1(i1.mp);\n  rd r2(i2.mp);\nendmodule\n")
    cells[f'o_arr_{dk}'] = (f"module sub #(parameter int P = {dl}) ();\nendmodule\nmodule top;\n"
                             f"  sub #(.P('b1)) ua[1:0]();\n  sub ub[1:0]();\nendmodule\n")
# a parameter read
for lk, l in [('b1', "'b1"), ('b01', "'b01"), ('sb1', "'sb1")]:
    cells[f'r_range_{lk}'] = f"module top #(parameter int P = {l}) ();\n  logic [P:0] v;\nendmodule\n"
    cells[f'r_lp_{lk}'] = f"module top #(parameter int P = {l}) ();\n  localparam int Q = P + 1;\nendmodule\n"
    cells[f'r_wide_{lk}'] = f"module top #(parameter bit [32:0] P = {l}) ();\nendmodule\n"
for k, src in cells.items():
    d = os.path.join(out, k)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(cells))
