#!/usr/bin/env python3
"""gen3.py OUTDIR: the second held-out grid of law 2: package copies, the
written token text, multi-dimensional targets."""
import os
import sys

out = sys.argv[1]
cells = {}
lits = {'b0': "'b0", 'b1': "'b1", 'b01': "'b01", 'sb1': "'sb1", 'sb0': "'sb0", 'B1': "'B1"}
tg = {'int': 'int', 'byte': 'byte', 'l8': 'logic [7:0]', 'integer': 'integer', 'bit': 'bit', 'intu': 'int unsigned'}
for tk, t in tg.items():
    for lk, l in lits.items():
        cells[f'p_imp_{tk}_{lk}'] = f"package pk;\n  parameter {t} P = {l};\nendpackage\nmodule top;\n  import pk::*;\nendmodule\n"
        cells[f'p_ref_{tk}_{lk}'] = f"package pk;\n  parameter {t} P = {l};\nendpackage\nmodule top;\n  localparam {t} Q = pk::P;\nendmodule\n"
for lk, l in lits.items():
    cells[f'p_lp_{lk}'] = f"package pk;\n  localparam int P = {l};\nendpackage\nmodule top;\n  import pk::*;\nendmodule\n"
    cells[f'p_two_{lk}'] = f"package pk;\n  parameter int P = {l};\nendpackage\nmodule a;\n  import pk::*;\nendmodule\nmodule top;\n  import pk::*;\n  a u();\nendmodule\n"
    cells[f'p_hdrimp_{lk}'] = f"package pk;\n  parameter int P = {l};\nendpackage\nmodule top import pk::*; ();\nendmodule\n"
    cells[f'p_use_{lk}'] = f"package pk;\n  parameter int P = {l};\nendpackage\nmodule top;\n  import pk::P;\n  logic [P:0] v;\nendmodule\n"
# written text of the token
tok = {'w_b0u': "'b0_", 'w_b1u': "'b1_", 'w_B1u': "'B1_", 'w_b1uu': "'b1__", 'w_bsp0': "'b 0",
       'w_Bsp1': "'B 1", 'w_b1tab': "'b\t1", 'w_sb0u': "'sb0_", 'w_b00u': "'b0_0"}
for k, v in tok.items():
    for tk, t in [('int', 'int'), ('l8', 'logic [7:0]'), ('byte', 'byte')]:
        cells[f'{k}_{tk}'] = f"module top #(parameter {t} P = {v}) ();\nendmodule\n"
# multi-dimensional targets
md = {'m_l2x4': 'logic [1:0][3:0]', 'm_b2x4': 'bit [1:0][3:0]', 'm_l1x8': 'logic [0:0][7:0]',
      'm_l4x2': 'logic [3:0][1:0]', 'm_l2x2x2': 'logic [1:0][1:0][1:0]', 'm_td2': 'w2_t', 'm_sarr': 's_t [1:0]',
      'm_l8': 'logic [7:0]', 'm_td1': 'w1_t', 'm_s8': 's_t'}
pre = ("typedef logic [1:0][3:0] w2_t;\ntypedef logic [7:0] w1_t;\n"
       "typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;\n")
for k, t in md.items():
    for lk, l in lits.items():
        cells[f'{k}_{lk}'] = pre + f"module top #(parameter {t} P = {l}) ();\nendmodule\n"
for k, src in cells.items():
    d = os.path.join(out, k)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(cells))
