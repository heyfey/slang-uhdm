#!/usr/bin/env python3
"""gen_di.py <out dir>: a delay naming a variable or net WITH an initializer, and gates in generate blocks / arrays / two instances."""
import os, sys
out = sys.argv[1]
UDP = ('primitive u1(output o, input i);\n'
       '  table 0 : 1; 1 : 0; endtable\nendprimitive\n')
DECL = {
    'iv1':   '  integer iv = 1;\n',
    'ivx':   '  integer iv = 1 + 1;\n',
    'ivp':   '  parameter P = 3;\n  integer iv = P;\n',
    'rg2':   '  reg [3:0] iv = 2;\n',
    'rv5':   '  real iv = 0.5;\n',
    'wn3':   '  wire [3:0] iv = 3;\n',
    'lg1':   '  logic [3:0] iv = 4\'d1;\n',
    'none':  '  integer iv;\n',
}
POS = {
    'buf':   ('  buf {D} g (b, a);\n', False, '#iv'),
    'bufp':  ('  buf {D} g (b, a);\n', False, '#(iv)'),
    'two':   ('  buf {D} g (b, a);\n', False, '#(iv, 2)'),
    'udp':   ('  u1 {D} g (b, a);\n', True, '#(iv)'),
    'udpb':  ('  u1 {D} g (b, a);\n', True, '#iv'),
    'ca':    ('  assign {D} b = a;\n', False, '#iv'),
    'ggen':  ('  if (1) begin : g\n    buf {D} n (b, a);\n  end\n', False, '#iv'),
    'gfor':  ('  wire [2:0] bb;\n  for (genvar k = 0; k < 3; k++) begin : g\n    buf {D} n (bb[k], a);\n  end\n', False, '#iv'),
    'garr':  ('  wire [1:0] bb;\n  buf {D} g[1:0] (bb, {{a, a}});\n', False, '#iv'),
    'sarr':  ('  wire [1:0] bb;\n  nmos {D} g[1:0] (bb, {{a, a}}, {{a, a}});\n', False, '#iv'),
    'garr2': ('  wire [1:0] bb;\n  buf {D} g[1:0] (bb, {{a, a}});\n', False, '#(iv, 2)'),
}
for dn, decl in DECL.items():
    for pn, (body, udp, dly) in POS.items():
        src = 'module top(input a, output b);\n' + decl + body.format(D=dly) + 'endmodule\n'
        if udp:
            src += UDP
        d = os.path.join(out, f'{pn}_{dn}')
        os.makedirs(d, exist_ok=True)
        open(os.path.join(d, 'dut.sv'), 'w').write(src)
# a gate / assign in a submodule instantiated twice; a local variable of a generate block
SUB = {
 'two_inst_gate': 'module sub(input a, output b);\n  reg [3:0] rg;\n  buf #rg g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n',
 'two_inst_ca':   'module sub(input a, output b);\n  reg [3:0] rg;\n  assign #rg b = a;\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n',
 'two_inst_two':  'module sub(input a, output b);\n  reg [3:0] rg;\n  wire [3:0] wn;\n  buf #(rg, wn) g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n',
 'gen_local':     'module top(input a, output b);\n  if (1) begin : g\n    reg [3:0] rg;\n    buf #rg n (b, a);\n  end\nendmodule\n',
 'gen_shadow':    'module top(input a, output b);\n  reg [3:0] rg;\n  if (1) begin : g\n    reg [2:0] rg;\n    buf #rg n (b, a);\n  end\nendmodule\n',
 'gen_ca_local':  'module top(input a, output b);\n  if (1) begin : g\n    reg [3:0] rg;\n    assign #rg b = a;\n  end\nendmodule\n',
 'ca_port':       'module top(input a, input [3:0] d, output b);\n  assign #d b = a;\nendmodule\n',
 'ca_after':      'module top(input a, output b);\n  assign #rg b = a;\n  reg [3:0] rg;\nendmodule\n',
 'gate_after':    'module top(input a, output b);\n  buf #rg g (b, a);\n  reg [3:0] rg;\nendmodule\n',
 'ca_two_assign': 'module top(input a, output b, c);\n  reg [3:0] rg;\n  assign #rg b = a, c = a;\nendmodule\n',
 'ca_func':       'module top(input a, output b);\n  function integer f; input x; f = 1; endfunction\n  assign #(f(a)) b = a;\nendmodule\n',
 'gate_mem':      'module top(input a, output b);\n  reg [3:0] mem [0:1];\n  buf #(mem[0]) g (b, a);\nendmodule\n',
 'gate_bit':      'module top(input a, output b);\n  reg [3:0] rg;\n  buf #(rg[1]) g (b, a);\nendmodule\n',
 'gate_pkgpar':   'package p; parameter D = 2; endpackage\nmodule top(input a, output b);\n  buf #(p::D) g (b, a);\nendmodule\n',
 'gate_three':    'module top(input a, output b);\n  reg [3:0] rg;\n  bufif1 #(rg, rg, rg) g (b, a, a);\nendmodule\n',
 'gate_sub_gen':  'module sub(input a, output b);\n  reg [3:0] rg;\n  if (1) begin : g\n    buf #rg n (b, a);\n  end\nendmodule\nmodule top(input a, output b);\n  sub u(a, b);\nendmodule\n',
}
for n, src in SUB.items():
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
