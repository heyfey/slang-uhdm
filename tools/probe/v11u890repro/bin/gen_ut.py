#!/usr/bin/env python3
"""gen_ut.py <out dir>: typedef home x type kind x use, for § unitVecSubPortClone890."""
import os, sys
out = sys.argv[1]
TYPES = {
    'vec':   'logic [3:0]',
    'svec':  'logic signed [3:0]',
    'reg':   'reg [3:0]',
    'bvec':  'bit [3:0]',
    'int':   'int',
    'p2d':   'logic [1:0][3:0]',
    'enum':  'enum logic [1:0] {A0, A1}',
    'pstr':  'struct packed { logic [1:0] f; logic g; }',
    'bit1':  'logic',
    'alias': None,   # an alias of an alias of logic [3:0]
}
def tdecl(kind, nm='w_t'):
    if kind == 'alias':
        return f'typedef logic [3:0] base_t;\ntypedef base_t {nm};\n'
    return f'typedef {TYPES[kind]} {nm};\n'

USES = {
  'sub_ansi':  ('module sub(input {T} x, output y);\n  assign y = x[0];\nendmodule\n'
                'module top(input {T} a, output b);\n  sub u(.x(a), .y(b));\nendmodule\n'),
  'sub_out':   ('module sub(input i, output {T} y);\n  assign y = {{4{{i}}}};\nendmodule\n'
                'module top(input a, output [3:0] b);\n  sub u(.i(a), .y(b));\nendmodule\n'),
  'sub_nonansi': ('module sub(x, y);\n  input {T} x;\n  output y;\n  assign y = x[0];\nendmodule\n'
                  'module top(input [3:0] a, output b);\n  sub u(a, b);\nendmodule\n'),
  'sub_var':   ('module sub(input i, output var {T} y);\n  always_comb y = {{4{{i}}}};\nendmodule\n'
                'module top(input a, output [3:0] b);\n  sub u(.i(a), .y(b));\nendmodule\n'),
  'sub_twoinst': ('module sub(input {T} x, output y);\n  assign y = x[0];\nendmodule\n'
                  'module top(input [3:0] a, output b, c);\n  sub u1(.x(a), .y(b));\n  sub u2(.x(a), .y(c));\nendmodule\n'),
  'sub_twolevel': ('module leaf(input {T} x, output y);\n  assign y = x[0];\nendmodule\n'
                   'module mid(input {T} x, output y);\n  leaf l(.x(x), .y(y));\nendmodule\n'
                   'module top(input [3:0] a, output b);\n  mid m(.x(a), .y(b));\nendmodule\n'),
  'sub_gen':   ('module sub(input {T} x, output y);\n  assign y = x[0];\nendmodule\n'
                'module top(input [3:0] a, output [2:0] b);\n  for (genvar k = 0; k < 3; k++) begin : g\n    sub u(.x(a), .y(b[k]));\n  end\nendmodule\n'),
  'sub_body':  ('module sub(input [3:0] x, output y);\n  {T} n;\n  assign n = x;\n  assign y = n[0];\nendmodule\n'
                'module top(input [3:0] a, output b);\n  sub u(.x(a), .y(b));\nendmodule\n'),
  'top_only':  ('module top(input {T} a, output b);\n  assign b = a[0];\nendmodule\n'),
}
HOMES = ['unit', 'pkgwild', 'pkgname', 'pkgqual']
for h in HOMES:
    for k in TYPES:
        for u, body in USES.items():
            scalar = k in ('bit1', 'int', 'enum', 'pstr')
            b = body
            if h == 'unit':
                T = 'w_t'
                src = tdecl(k) + b.format(T=T)
            else:
                T = 'p::w_t' if h == 'pkgqual' else 'w_t'
                imp = {'pkgwild': 'import p::*;\n', 'pkgname': 'import p::w_t;\n', 'pkgqual': ''}[h]
                src = 'package p;\n' + tdecl(k) + 'endpackage\n' + imp + b.format(T=T)
            if k in ('bit1', 'enum', 'pstr'):
                src = src.replace('x[0]', 'x').replace('a[0]', 'a').replace('n[0]', "1'b0")
            if k in ('bit1', 'enum', 'pstr', 'int'):
                src = src.replace('{4{i}}', T + "'(i)")
            d = os.path.join(out, f'{h}_{k}_{u}')
            os.makedirs(d, exist_ok=True)
            open(os.path.join(d, 'dut.sv'), 'w').write(src)
