#!/usr/bin/env python3
"""gen_ur.py <out dir>: which instances reach § udpParamListDelay890's arm."""
import os, sys
out = sys.argv[1]
UDP = ('primitive u1(output o, input i);\n'
       '  table 0 : 1; 1 : 0; endtable\nendprimitive\n')
C = {
 'undef_mod':    'module top(input a, output b);\n  undefmod #(5) u (b, a);\nendmodule\n',
 'undef_mod2':   'module top(input a, output b);\n  undefmod #(5, 2) u (b, a);\nendmodule\n',
 'mod_override': 'module sub #(parameter P = 1)(output o, input i);\n  assign o = i;\nendmodule\nmodule top(input a, output b);\n  sub #(5) u (b, a);\nendmodule\n',
 'mod_override2':'module sub #(parameter P = 1, Q = 2)(output o, input i);\n  assign o = i;\nendmodule\nmodule top(input a, output b);\n  sub #(5, 3) u (b, a);\nendmodule\n',
 'udp_before':   UDP + 'module top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n',
 'udp_after':    'module top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n' + UDP,
 'udp_arr':      'module top(input a, output b);\n  wire [1:0] bb;\n  u1 #(5) g[1:0] (bb, {a, a});\nendmodule\n' + UDP,
 'udp_gen':      'module top(input a, output b);\n  wire [2:0] bb;\n  for (genvar k = 0; k < 3; k++) begin : gg\n    u1 #(5) g (bb[k], a);\n  end\nendmodule\n' + UDP,
 'udp_sub2':     'module sub(input a, output b);\n  u1 #(2, 3) g (b, a);\nendmodule\nmodule top(input a, output b, c);\n  sub s1(a, b);\n  sub s2(a, c);\nendmodule\n' + UDP,
 'udp_kw':       '`begin_keywords "1364-2001-noconfig"\nmodule top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n' + UDP + '`end_keywords\n',
 'udp_kw2':      '`begin_keywords "1800-2017"\nmodule top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n' + UDP + '`end_keywords\n',
 'udp_real':     'module top(input a, output b);\n  u1 #(1.5) g (b, a);\nendmodule\n' + UDP,
 'udp_based':    'module top(input a, output b);\n  u1 #(4\'d5) g (b, a);\nendmodule\n' + UDP,
 'udp_unsized':  'module top(input a, output b);\n  u1 #(\'h5) g (b, a);\nendmodule\n' + UDP,
 'udp_mtm2':     'module top(input a, output b);\n  u1 #(1:2:3, 4:5:6) g (b, a);\nendmodule\n' + UDP,
 'udp_empty':    'module top(input a, output b);\n  u1 #() g (b, a);\nendmodule\n' + UDP,
 'udp_two_inst': 'module top(input a, output b, c);\n  u1 #(5) g1 (b, a), g2 (c, a);\nendmodule\n' + UDP,
 'udp_noname':   'module top(input a, output b);\n  u1 #(5) (b, a);\nendmodule\n' + UDP,
 'udp_seq':      'primitive u2(output reg q, input d, input c);\n  table\n    ? r : ? : 0;\n    ? f : ? : -;\n  endtable\nendprimitive\nmodule top(input a, c, output b);\n  u2 #(3) g (b, a, c);\nendmodule\n',
}
for n, src in C.items():
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
# the same UDP cell in a .v file (Verilog-lexed) and a .v with begin_keywords
for n, src in (('udp_v', 'module top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n' + UDP),
               ('udp_kw_v', '`begin_keywords "1364-2001-noconfig"\nmodule top(input a, output b);\n  u1 #(5) g (b, a);\nendmodule\n' + UDP + '`end_keywords\n'),
               ('undef_mod_v', 'module top(input a, output b);\n  undefmod #(5) u (b, a);\nendmodule\n')):
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.v'), 'w').write(src)
