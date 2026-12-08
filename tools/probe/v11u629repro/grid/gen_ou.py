#!/usr/bin/env python3
# gen_ou.py <outroot>: held-out grid for uniqOvPlainEnc629
import os, sys
root = sys.argv[1]
ACT = {
 'dec': '{d}', 'ud': "'d{d}", 'hex': "8'h{d}", 'neg': '-{d}', 'ref': 'P{d}',
 'add': '{d}+1', 'mul': '{d}*2', 'str': '"s{d}"', 'real': '{d}.5',
 'big': '{d}000000000', 'huge': '{d}0000000000000000000', 'cast': "8'({d})",
 'clog': '$clog2({d}0)', 'sub': '{d}-1', 'sh': '1<<{d}', 'tern': '1 ? {d} : 2',
}
FORM = {
 'lit': ('#(parameter B = 1)', ''),
 'ref': ('#(parameter A = 1, parameter B = A)', ''),
 'op': ('#(parameter B = 1+1)', ''),
 'rng': ('#(parameter [7:0] B = 1)', ''),
 'typ': ('#(parameter int B = 1)', ''),
 'nod': ('#(parameter B)', ''),
 'sgn': ('#(parameter signed B = 1)', ''),
 'udf': ("#(parameter B = 'd1)", ''),
 'sdf': ("#(parameter B = 4'd1)", ''),
 'lpd': ('#(parameter B = 1)', 'localparam L = B*2;\n  logic [7:0] q; assign q = L;\n'),
 'bdy': ('', 'parameter B = 1;\n'),
 'big': ('#(parameter B = 64)', ''),
}
def inst(kind, a, d, extra=''):
    return a.format(d=d)
def U(u, a, kw='module'):
    f3, f5, f6 = a.format(d=3), a.format(d=5), a.format(d=6)
    if u == 'one':  return f'c #(.B({f3})) u1();'
    if u == 'same': return f'c #(.B({f3})) u1();\n  c #(.B({f3})) u2();'
    if u == 'two':  return f'c #(.B({f3})) u1();\n  c #(.B({f5})) u2();'
    if u == 'three':return f'c #(.B({f3})) u1();\n  c #(.B({f5})) u2();\n  c #(.B({f6})) u3();'
    if u == 'defo': return f'c #(.B({f3})) u1();\n  c u2();'
    if u == 'arr':  return f'c #(.B({f3})) u1[1:0]();'
    if u == 'gfor': return f'for (genvar i = 0; i < 2; i++) begin : g\n    c #(.B({f3})) u();\n  end'
    if u == 'gif':  return f'if (1) begin : g\n    c #(.B({f3})) u();\n  end'
    if u == 'cgen': return f'c #(.B({f3})) u1();'
    if u == 'nest': return f'mid #(.B({f3})) m1();\n  mid #(.B({f5})) m2();'
    if u == 'pos':  return f'c #({f3}) u1();\n  c #({f5}) u2();'
    if u == 'pos1': return f'c #({f3}) u1();'
    if u == 'defp': return f'c u1();\n  c u2();\n  defparam u1.B = {f3};\n  defparam u2.B = {f5};'
    if u == 'defp1':return f'c u1();\n  defparam u1.B = {f3};'
    raise KeyError(u)
def cell(grid, name, u, a, form='lit', kw='module'):
    hdr, body = FORM[form]
    cbody = body
    if u == 'cgen': cbody += '  if (1) begin : cg\n    logic x;\n  end\n'
    child = f'{kw} c {hdr};\n  {cbody}  logic [7:0] o;\n  assign o = B;\nend{kw}\n'
    mid = ''
    if u == 'nest':
        mid = 'module mid #(parameter B = 1);\n  c #(.B(B)) u();\nendmodule\n'
    top = ('module top;\n  localparam P3 = 3;\n  localparam P5 = 5;\n  localparam P6 = 6;\n  '
           + U(u, a) + '\nendmodule\n')
    if kw == 'interface': top = top.replace('c #', 'c #').replace(' u1();', ' u1();')
    d = os.path.join(root, grid, name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(child + mid + top)
# grid 1: uniquification x actual, formal lit, module
for u in ['one','same','two','three','defo','arr','gfor','gif','cgen','nest']:
    for an, a in ACT.items():
        cell('VU', f'{u}_{an}', u, a)
# grid 2: formal x uniquification x actual
for fm in FORM:
    for u in ['one','two','gfor','cgen']:
        for an in ['dec','ud','ref','add','neg','sub']:
            if fm == 'nod' and u == 'defo': continue
            cell('VF', f'{fm}_{u}_{an}', u, ACT[an], fm)
# grid 3: interface / program children
for kw in ['interface','program']:
    for u in ['one','two','gfor','cgen','same']:
        for an in ['dec','ud','ref','add','neg','hex']:
            cell('VK', f'{kw[:4]}_{u}_{an}', u, ACT[an], 'lit', kw)
# grid 4: override style
for u in ['pos','pos1','defp','defp1']:
    for an in ['dec','ud','ref','add','neg','hex','big','str']:
        cell('VS', f'{u}_{an}', u, ACT[an])
