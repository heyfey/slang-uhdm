#!/usr/bin/env python3
"""gen_dt.py <out dir>: the verifier's delay table of pass 890 (form x position).

Each cell is one module `top` (and a UDP `u1` where the position needs it);
the declarations are only those the form names."""
import os, sys

out = sys.argv[1]

# form name -> (delay text, declarations, single-value-only)
FORMS = {
    'lit':    ('#5', ''),
    'plit':   ('#(5)', ''),
    'par':    ('#P', '  parameter P = 2;\n'),
    'ppar':   ('#(P)', '  parameter P = 2;\n'),
    'lpar':   ('#L', '  localparam L = 4;\n'),
    'spar':   ('#SP', '  specparam SP = 5;\n'),
    'rpar':   ('#(RP)', '  parameter real RP = 1.5;\n'),
    'iv':     ('#iv', '  integer iv = 1;\n'),
    'piv':    ('#(iv)', '  integer iv = 1;\n'),
    'rg':     ('#rg', '  reg [3:0] rg;\n'),
    'wn':     ('#(wn)', '  wire [3:0] wn;\n'),
    'rv':     ('#rv', '  real rv;\n'),
    'tv':     ('#(tv)', '  time tv;\n'),
    'hier':   ('#(top.iv)', '  integer iv = 1;\n'),
    'pexpr':  ('#(P+1)', '  parameter P = 2;\n'),
    'vexpr':  ('#(iv+1)', '  integer iv = 1;\n'),
    'two':    ('#(1,2)', ''),
    'twop':   ('#(P,Q)', '  parameter P = 2;\n  parameter Q = 3;\n'),
    'twov':   ('#(iv,wn)', '  integer iv = 1;\n  wire [3:0] wn;\n'),
    'mtm':    ('#(1:2:3)', ''),
    'mtmv':   ('#(iv:2:3)', '  integer iv = 1;\n'),
    'real':   ('#1.5', ''),
    'preal':  ('#(0.1)', ''),
    'macro':  ('#`DL', ''),
    'portv':  ('#d', ''),      # an input port named d
}
LIST = {'two', 'twop', 'twov'}

UDP = ('primitive u1(output o, input i);\n'
       '  table 0 : 1; 1 : 0; endtable\nendprimitive\n')

POS = {
    'ca':     ('  assign {D} b = a;\n', False),
    'cagen':  ('  if (1) begin : g\n    assign {D} b = a;\n  end\n', False),
    'cafor':  ('  wire [2:0] bb;\n  for (genvar k = 0; k < 3; k++) begin : g\n    assign {D} bb[k] = a;\n  end\n', False),
    'nd':     ('  wire {D} w = a;\n  assign b = w;\n', False),
    'and':    ('  and {D} g (b, a, a);\n', False),
    'buf':    ('  buf {D} g (b, a);\n', False),
    'bufif':  ('  bufif1 {D} g (b, a, a);\n', False),
    'nmos':   ('  nmos {D} g (b, a, a);\n', False),
    'garr':   ('  wire [1:0] bb;\n  not {D} g[1:0] (bb, {{a, a}});\n', False),
    'ggen':   ('  if (1) begin : g\n    not {D} n (b, a);\n  end\n', False),
    'udp':    ('  u1 {D} g (b, a);\n', True),
    'proc':   ('  reg r;\n  initial begin {D} r = a; end\n', False),
    'intra':  ('  reg r;\n  initial r = {D} a;\n', False),
}

def legal(f, p):
    if f in LIST and p in ('proc', 'intra'):
        return False
    if f in ('mtm', 'mtmv') and p == 'udp':
        return True
    if p == 'udp' and f in ('spar',):
        return True
    return True

for f, (dly, decl) in FORMS.items():
    for p, (body, needudp) in POS.items():
        if not legal(f, p):
            continue
        hdr = 'module top(input a, input [3:0] d, output b);\n' if f == 'portv' \
            else 'module top(input a, output b);\n'
        pre = '`define DL 3\n' if f == 'macro' else ''
        src = pre + hdr + decl + body.format(D=dly) + 'endmodule\n'
        if needudp:
            src += UDP
        d = os.path.join(out, f'{p}_{f}')
        os.makedirs(d, exist_ok=True)
        with open(os.path.join(d, 'dut.sv'), 'w') as fh:
            fh.write(src)
