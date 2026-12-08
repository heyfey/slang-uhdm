#!/usr/bin/env python3
# gen_ch.py <outroot>: held-out grid for caCastLeafFold629, the axis the
# landing check opened: the home and the form of the size cast's parameter
# operand (local localparam, package by scope, wildcard import, named
# import, $unit, parameter port default, port overridden by the parent,
# localparam derived from a package parameter, enum constant, struct
# parameter member) x value (255, 127, -3) x type x `-` / `+` x left side
# 8 / 16 bits.  Every cell differs from its loc_ sibling in the home alone.
import os, sys
root = sys.argv[1]
TY = {'int': 'int', 'iu': 'int unsigned', 'sh': 'shortint', 'byte': 'byte',
      'integer': 'integer', 'li': 'longint'}
VAL = {'255': '255', '127': '127', 'm3': '-3'}
OP = {'s': '-', 'a': '+'}
def src(home, t, v, op, L):
    rhs = lambda x: f"8'({x}) {op} 8'd1"
    out = f'output logic [{L}-1:0] o'
    pkg = f'package pk;\n  localparam {t} P = {v};\nendpackage\n'
    if home == 'loc':
        return f'module top ({out});\n  localparam {t} P = {v};\n  assign o = {rhs("P")};\nendmodule\n'
    if home == 'pkg':
        return pkg + f'module top ({out});\n  assign o = {rhs("pk::P")};\nendmodule\n'
    if home == 'impw':
        return pkg + f'module top ({out});\n  import pk::*;\n  assign o = {rhs("P")};\nendmodule\n'
    if home == 'impn':
        return pkg + f'module top ({out});\n  import pk::P;\n  assign o = {rhs("P")};\nendmodule\n'
    if home == 'unit':
        return f'localparam {t} P = {v};\nmodule top ({out});\n  assign o = {rhs("P")};\nendmodule\n'
    if home == 'port':
        return f'module top #(parameter {t} P = {v}) ({out});\n  assign o = {rhs("P")};\nendmodule\n'
    if home == 'ovr':
        return (f'module c #(parameter {t} P = 1) ({out});\n  assign o = {rhs("P")};\nendmodule\n'
                f'module top ({out});\n  c #(.P({v})) u(.o(o));\nendmodule\n')
    if home == 'derv':
        return pkg + f'module top ({out});\n  localparam {t} Q = pk::P;\n  assign o = {rhs("Q")};\nendmodule\n'
    if home == 'enm':
        return (f'module top ({out});\n  typedef enum {t} {{E0 = {v}}} e_t;\n'
                f'  assign o = {rhs("E0")};\nendmodule\n')
    if home == 'stm':
        return (f'module top ({out});\n  typedef struct packed {{ {t} a; }} s_t;\n'
                f"  localparam s_t S = '{{a: {v}}};\n  assign o = {rhs('S.a')};\nendmodule\n")
    raise ValueError(home)
for home in ['loc', 'pkg', 'impw', 'impn', 'unit', 'port', 'ovr', 'derv', 'enm', 'stm']:
    for tn, t in TY.items():
        for vn, v in VAL.items():
            for on, op in OP.items():
                for L in ['8', '16']:
                    d = os.path.join(root, 'CH', f'{home}_{tn}_{vn}_{on}{L}')
                    os.makedirs(d, exist_ok=True)
                    open(os.path.join(d, 'dut.sv'), 'w').write(src(home, t, v, op, L))
