#!/usr/bin/env python3
# genP.py <out dir>: the verifier's clause pairs of pass 825, items (c) (d) (e) (h).
import os, sys
out = sys.argv[1]
cells = {}
H = 'module top(output logic [31:0] o);\n'
E = 'endmodule\n'
# (c) the return clause: the same call in a return and outside one
cells['c01_return'] = H + '  function automatic int f(); return $size(logic [4:0]); endfunction\n  assign o = f();\n' + E
cells['c02_fname_assign'] = H + '  function automatic int f(); f = $size(logic [4:0]); endfunction\n  assign o = f();\n' + E
cells['c03_local_init'] = H + '  function automatic int f(); int r = $size(logic [4:0]); return r; endfunction\n  assign o = f();\n' + E
cells['c04_return_operand'] = H + '  function automatic int f(); return $size(logic [4:0]) + 1; endfunction\n  assign o = f();\n' + E
cells['c05_return_const'] = H + '  function automatic int f(); return $size(logic [4:0]); endfunction\n  localparam int P = f();\n  assign o = P;\n' + E
cells['c06_assign_const'] = H + '  function automatic int f(); int r; r = $size(logic [4:0]); return r; endfunction\n  localparam int P = f();\n  assign o = P;\n' + E
cells['c07_return_always'] = H + '  function automatic int f(); return $size(logic [4:0]); endfunction\n  always_comb o = f();\n' + E
cells['c08_assign_always'] = H + '  function automatic int f(); int r; r = $size(logic [4:0]); return r; endfunction\n  always_comb o = f();\n' + E
cells['c09_task'] = H + '  task automatic t(output int r); r = $size(logic [4:0]); return; endtask\n  initial t(o);\n' + E
cells['c10_class_return'] = H + '  class K; function int g(); return $size(logic [4:0]); endfunction endclass\n  initial begin K h = new; o = h.g(); end\n' + E
cells['c11_class_assign'] = H + '  class K; function int g(); int r; r = $size(logic [4:0]); return r; endfunction endclass\n  initial begin K h = new; o = h.g(); end\n' + E
cells['c12_return_ternary'] = H + '  function automatic int f(input int a); return a ? $size(logic [4:0]) : 0; endfunction\n  assign o = f(1);\n' + E
cells['c13_return_high'] = H + '  function automatic int f(); return $high(logic [4:0]); endfunction\n  assign o = f();\n' + E
cells['c14_assign_high'] = H + '  function automatic int f(); int r; r = $high(logic [4:0]); return r; endfunction\n  assign o = f();\n' + E
# (d) the value STRING:<line> and the split
cells['d01_line2'] = H + '  localparam int P = $size(logic [3:0]);\n  assign o = P;\n' + E
cells['d02_line5'] = H + '\n\n\n  localparam int P = $size(logic [3:0]);\n  assign o = P;\n' + E
cells['d03_two_lines'] = H + '  localparam int P = $size(logic\n      [3:0]);\n  assign o = P;\n' + E
cells['d04_call_line'] = H + '  localparam int P =\n    $size(\n      logic [3:0]);\n  assign o = P;\n' + E
cells['d05_macro'] = '`define TT logic [3:0]\n' + H + '  localparam int P = $size(`TT);\n  assign o = P;\n' + E
cells['d06_include'] = H + '  localparam int P = $size(\n`include "t.svh"\n  );\n  assign o = P;\n' + E
cells['d07_signed_2r'] = H + '  localparam int P = $size(logic signed [3:0][1:0]);\n  assign o = P;\n' + E
cells['d08_bit'] = H + '  localparam int P = $size(bit [3:0]);\n  assign o = P;\n' + E
cells['d09_unsigned_kw'] = H + '  localparam int P = $size(logic unsigned [3:0]);\n  assign o = P;\n' + E
cells['d10_signed_line'] = H + '  localparam int P = $size(logic\n signed\n [3:0]);\n  assign o = P;\n' + E
cells['d11_two_calls'] = H + '  localparam int P = $size(logic [3:0]) + $size(bit [1:0]);\n  assign o = P;\n' + E
cells['d12_dim_arg'] = H + '  localparam int P = $size(logic [3:0][7:0], 2);\n  assign o = P;\n' + E
# (e) this / $root: the member's type
TY = [('int', 'int', '0', '< 2', '++'), ('lv', 'logic [3:0]', '0', '< 2', '++'),
      ('byte', 'byte', '0', '< 2', '++'), ('real', 'real', '0', '< 2', '++'),
      ('st', 'struct packed { logic [3:0] a; }', '0', "!= 1", ' = 1'),
      ('str', 'string', '""', '!= "a"', ' = "a"'),
      ('cls', 'Q', 'null', '== null', ' = null'),
      ('arr', 'int', '0', '< 2', '++')]
for tn, t, z, cond, st in TY:
    if tn == 'arr':
        decl = 'int k [2];'; lv = 'this.k[1]'
    else:
        decl = f'{t} k;'; lv = 'this.k'
    stp = f'{lv}{st}' if st == '++' else f'{lv}{st}'
    cells[f'e1_this_{tn}'] = ('class Q; endclass\n' + H + '  class c;\n    ' + decl +
        f'\n    function int run(); int n = 0; for ({lv} = {z}; {lv} {cond}; {stp}) n++; return n; endfunction\n'
        '  endclass\n  initial begin c h = new; o = h.run(); end\n' + E)
    if tn == 'arr':
        rdecl = 'int k [2];'; rlv = '$root.top.k[1]'
    else:
        rdecl = f'{t} k;'; rlv = '$root.top.k'
    cells[f'e2_root_{tn}'] = ('class Q; endclass\n' + H + '  ' + rdecl + '\n  int n;\n' +
        f'  initial begin n = 0; for ({rlv} = {z}; n < 2; n++) n = n; end\n  assign o = n;\n' + E)
# (h) the name of the bound calls
for c in ('size', 'high', 'low', 'left', 'right', 'increment', 'dimensions'):
    cells[f'h_{c}'] = H + f'  localparam int P = ${c}(logic [3:0]);\n  assign o = P;\n' + E
for n, s in cells.items():
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(s)
    if n == 'd06_include':
        open(os.path.join(d, 't.svh'), 'w').write('      logic [3:0]\n')
