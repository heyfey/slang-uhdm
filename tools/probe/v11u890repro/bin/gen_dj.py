#!/usr/bin/env python3
"""gen_dj.py <out dir>: the variable kinds golden folds at a gate delay (with / without an initializer)."""
import os, sys
out = sys.argv[1]
UDP = ('primitive u1(output o, input i);\n'
       '  table 0 : 1; 1 : 0; endtable\nendprimitive\n')
TY = {
    'int': ('int', '1'), 'integer': ('integer', '1'), 'time': ('time', '1'),
    'byte': ('byte', '1'), 'shortint': ('shortint', '1'), 'longint': ('longint', '1'),
    'bit': ('bit', "1'b1"), 'bitv': ('bit [3:0]', "4'd1"), 'logic': ('logic', "1'b1"),
    'logicv': ('logic [3:0]', "4'd1"), 'reg': ('reg', "1'b1"), 'real': ('real', '1.0'),
    'shortreal': ('shortreal', '1.0'), 'realtime': ('realtime', '1.0'),
    'integer_s': ('integer signed', '1'), 'intu': ('int unsigned', '1'),
}
for k, (t, v) in TY.items():
    for init in ('i', 'n'):
        decl = f'  {t} iv = {v};\n' if init == 'i' else f'  {t} iv;\n'
        for pos, body in (('buf', '  buf #iv g (b, a);\n'), ('two', '  buf #(iv, 2) g (b, a);\n')):
            src = 'module top(input a, output b);\n' + decl + body + 'endmodule\n'
            d = os.path.join(out, f'{pos}_{k}_{init}')
            os.makedirs(d, exist_ok=True)
            open(os.path.join(d, 'dut.sv'), 'w').write(src)
X = {
 'init_later':  'module top(input a, output b);\n  integer iv;\n  initial iv = 1;\n  buf #iv g (b, a);\nendmodule\n',
 'gen_int_init': 'module top(input a, output b);\n  if (1) begin : g\n    integer iv = 2;\n    buf #iv n (b, a);\n  end\nendmodule\n',
 'udp_arr_rg':  'module top(input a, output b);\n  reg [3:0] rg;\n  wire [1:0] bb;\n  u1 #(rg) g[1:0] (bb, {a, a});\nendmodule\n' + UDP,
 'udp_arr_rgb': 'module top(input a, output b);\n  reg [3:0] rg;\n  wire [1:0] bb;\n  u1 #rg g[1:0] (bb, {a, a});\nendmodule\n' + UDP,
 'garr_sub':    'module sub(input a, output [1:0] bb);\n  reg [3:0] rg;\n  buf #rg g[1:0] (bb, {a, a});\nendmodule\nmodule top(input a, output [1:0] b);\n  sub u(a, b);\nendmodule\n',
 'garr_gen':    'module top(input a, output b);\n  reg [3:0] rg;\n  wire [1:0] bb;\n  if (1) begin : gg\n    buf #rg g[1:0] (bb, {a, a});\n  end\nendmodule\n',
 'gfor_two':    'module top(input a, output b);\n  reg [3:0] rg;\n  wire [3:0] wn;\n  wire [2:0] bb;\n  for (genvar k = 0; k < 3; k++) begin : g\n    buf #(rg, wn) n (bb[k], a);\n  end\nendmodule\n',
 'ggen_sub2':   'module sub(input a, output b);\n  reg [3:0] rg;\n  if (1) begin : g\n    buf #rg n (b, a);\n  end\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n',
 'two_inst3':   'module sub(input a, output b);\n  reg [3:0] rg;\n  wire [3:0] wn;\n  buf #(rg, wn) g (b, a);\nendmodule\nmodule top(input a, output b, c, d);\n  sub u1(a, b);\n  sub u2(a, c);\n  sub u3(a, d);\nendmodule\n',
 'two_inst_mtm': 'module sub(input a, output b);\n  reg [3:0] rg;\n  buf #(rg:2:3) g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n',
 'two_inst_udp': 'module sub(input a, output b);\n  reg [3:0] rg;\n  u1 #(rg, 2) g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub u1(a, b);\n  sub u2(a, c);\nendmodule\n' + UDP,
 'two_inst_par': 'module sub #(parameter W = 1)(input a, output b);\n  reg [3:0] rg;\n  buf #(rg, 2) g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub #(1) u1(a, b);\n  sub #(2) u2(a, c);\nendmodule\n',
}
for n, src in X.items():
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
