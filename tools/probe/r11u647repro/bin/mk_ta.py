#!/usr/bin/env python3
"""mk_ta.py <out dir>: grid TA of pass 647 (a package typedef of a typedef
that adds a packed dimension, read at every position a type is written)."""
import os, sys

FORMS = {
    'dim':   'typedef v_t [1:0] u_t;',          # alias plus a packed dimension
    'flat':  'typedef logic [1:0][1:0] u_t;',   # control: the same bits, no alias
    'aoa':   'typedef v_t u_t;',                # control: alias of an alias
    'dim2':  'typedef v_t [1:0][2:0] u_t;',     # alias plus two dimensions
}
V = {'logic': 'typedef logic [1:0] v_t;', 'bit': 'typedef bit [1:0] v_t;',
     'scal': 'typedef logic v_t;'}

POS = {
    'var':   ('', 'module top (input logic [3:0] i, output logic o);\n  p::u_t x;\n  assign o = x[0];\nendmodule\n'),
    'port':  ('', 'module top (input p::u_t i, output logic o);\n  assign o = i[0];\nendmodule\n'),
    'net':   ('', 'module top (input logic [3:0] i, output logic o);\n  wire p::u_t w;\n  assign o = w[0];\nendmodule\n'),
    'imp':   ('', 'module top (input logic [3:0] i, output logic o);\n  import p::*;\n  u_t x;\n  assign o = x[0];\nendmodule\n'),
    'member': ('  typedef struct packed { u_t m; logic [1:0] k; } s_t;\n',
               'module top (input p::s_t i, output logic o);\n  assign o = i.m[0];\nendmodule\n'),
    'farg':  ('', 'module top (input logic [3:0] i, output logic o);\n  function automatic logic f(input p::u_t a);\n    return a[0];\n  endfunction\n  assign o = f(i);\nendmodule\n'),
    'floc':  ('', 'module top (input logic [3:0] i, output logic o);\n  function automatic logic f(input logic a);\n    p::u_t l;\n    l[0] = a;\n    return l[0];\n  endfunction\n  assign o = f(i[0]);\nendmodule\n'),
    'pfunc': ('  function automatic logic pf(input u_t a);\n    return a[0];\n  endfunction\n',
              'module top (input logic [3:0] i, output logic o);\n  assign o = p::pf(i);\nendmodule\n'),
    'lparam': ('', 'module top (input logic [3:0] i, output logic o);\n  localparam p::u_t P = 4\'b1010;\n  assign o = P[0];\nendmodule\n'),
    'gen':   ('', 'module top (input logic [3:0] i, output logic o);\n  if (1) begin : g\n    p::u_t x;\n    assign o = x[0];\n  end\nendmodule\n'),
}

def main():
    out = sys.argv[1]
    cells = []
    for f in ['dim', 'flat', 'aoa']:
        for p in POS:
            cells.append((f, 'logic', p))
    for p in ['var', 'member', 'port']:
        cells.append(('dim2', 'logic', p))
        cells.append(('dim', 'bit', p))
        cells.append(('dim', 'scal', p))
    for f, v, p in cells:
        n = f'{f}_{v}_{p}'
        d = os.path.join(out, n)
        os.makedirs(d, exist_ok=True)
        pk, mod = POS[p]
        src = f'package p;\n  {V[v]}\n  {FORMS[f]}\n{pk}endpackage\n\n{mod}'
        with open(os.path.join(d, 'dut.sv'), 'w') as fh:
            fh.write(src)
        print(d)

main()
