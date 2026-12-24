#!/usr/bin/env python3
"""gen1.py OUTDIR: the held-out grid of law 1 ($bits of a keyword type in a class)."""
import os
import sys

out = sys.argv[1]
cells = {}
types = {'b8': 'bit [7:0]', 'l8': 'logic [7:0]', 'r8': 'reg [7:0]', 'l2x4': 'logic [1:0][3:0]',
         'l2x2x2': 'logic [1:0][1:0][1:0]', 'l0_7': 'logic [0:7]', 'lexpr': 'logic [8-1:0]',
         'l15_8': 'logic [15:8]', 'b0_0': 'bit [0:0]', 'lbits': 'logic [$bits(byte)-1:0]',
         'bs8': 'bit signed [7:0]', 'lu8': 'logic unsigned [7:0]', 'rs8': 'reg signed [7:0]',
         'int': 'int', 'byte': 'byte', 'integer': 'integer', 'intu': 'int unsigned', 'logic': 'logic',
         'bit': 'bit', 'tdef': 'w_t', 'struct': 's_t', 'enum': 'e_t', 'l7x3': 'logic [6:0][2:0]',
         'lpkgW': 'logic [pk::W-1:0]', 'lsum': 'logic [2+3:0]', 'lneg': 'logic [-1:-8]',
         'l1': 'logic [0:0]', 'lpar': 'logic [(7):0]'}
pre = ("package pk;\n  parameter int W = 6;\nendpackage\n"
       "typedef logic [4:0] w_t;\ntypedef struct packed { logic [2:0] a; bit b; } s_t;\n"
       "typedef enum logic [1:0] {A0, A1} e_t;\n")
for k, t in types.items():
    cells[f'a_{k}'] = pre + f"class C;\n  localparam A = $bits({t});\nendclass\nmodule test;\nendmodule\n"
# places of the call
T = 'logic [5:0]'
pl = {
    'p_plus1': f"class C;\n  localparam A = $bits({T}) + 1;\nendclass\n",
    'p_twice': f"class C;\n  localparam A = $bits({T}) + $bits(bit [2:0]);\nendclass\n",
    'p_mul': f"class C;\n  localparam int A = 2 * $bits({T});\nendclass\n",
    'p_port': f"class C #(parameter int P = $bits({T}));\nendclass\n",
    'p_port2': f"class C #(parameter int P = 1, parameter int Q = $bits({T}));\nendclass\n",
    'p_typed': f"class C;\n  localparam int unsigned A = $bits({T});\nendclass\n",
    'p_param': f"class C;\n  parameter A = $bits({T});\nendclass\n",
    'p_member': f"class C;\n  logic [$bits({T})-1:0] m;\nendclass\n",
    'p_prop': f"class C;\n  int v = $bits({T});\nendclass\n",
    'p_method': f"class C;\n  function int f();\n    return $bits({T});\n  endfunction\nendclass\n",
    'p_cond': f"class C;\n  localparam A = ($bits({T}) > 4) ? 1 : 0;\nendclass\n",
    'p_paren': f"class C;\n  localparam A = ($bits({T}));\nendclass\n",
    'p_ref': f"class C;\n  localparam A = $bits({T});\n  localparam B = A + 1;\nendclass\n",
}
for k, s in pl.items():
    cells[k] = s + "module test;\nendmodule\n"
cells['p_specov'] = f"class C #(parameter int P = 3);\nendclass\nmodule test;\n  C #($bits({T})) c;\nendmodule\n"
# the class's place
cells['q_pkg'] = f"package pq;\n  class C;\n    localparam A = $bits({T});\n  endclass\nendpackage\nmodule test;\nendmodule\n"
cells['q_mod'] = f"module test;\n  class C;\n    localparam A = $bits({T});\n  endclass\nendmodule\n"
cells['q_modW'] = f"module test #(parameter int W = 4);\n  class C;\n    localparam A = $bits(logic [W-1:0]);\n  endclass\nendmodule\n"
cells['q_nested'] = f"class O;\n  class C;\n    localparam A = $bits({T});\n  endclass\nendclass\nmodule test;\nendmodule\n"
cells['q_derived'] = f"class B;\n  localparam P = $bits({T});\nendclass\nclass D extends B;\n  localparam Q = P + 1;\nendclass\nmodule test;\nendmodule\n"
cells['q_derived2'] = f"class B #(parameter int P = $bits({T}));\nendclass\nclass D extends B #(4);\n  localparam Q = $bits(bit [2:0]);\nendclass\nmodule test;\nendmodule\n"
cells['q_used'] = f"class C;\n  localparam A = $bits({T});\nendclass\nmodule test;\n  C c;\n  initial c = new;\nendmodule\n"
cells['q_ifc'] = f"interface test;\n  class C;\n    localparam A = $bits({T});\n  endclass\nendinterface\n"
# not the law's site: module parameter / localparam
cells['n_modparam'] = f"module test #(parameter int A = $bits({T})) ();\nendmodule\n"
cells['n_modlp'] = f"module test;\n  localparam A = $bits({T});\nendmodule\n"
cells['n_pkglp'] = f"package pq;\n  localparam A = $bits({T});\nendpackage\nmodule test;\nendmodule\n"
cells['n_func'] = f"module test;\n  function int f();\n    return $bits({T});\n  endfunction\nendmodule\n"
for k, src in cells.items():
    d = os.path.join(out, k)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(cells))
