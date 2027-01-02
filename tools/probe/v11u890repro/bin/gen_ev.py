#!/usr/bin/env python3
"""gen_ev.py <out dir>: the file-language predicate of § vlogIfaceLogicNet890."""
import os, sys
out = sys.argv[1]
IF = 'interface I();\n  logic x;\nendinterface\nmodule top();\n  I i();\nendmodule\n'
MOD = 'module m();\n  logic x;\nendmodule\nmodule top();\n  m u();\nendmodule\n'
C = {
  ('kw1800_iface', 'v'): '`begin_keywords "1800-2017"\n' + IF + '`end_keywords\n',
  ('kw1800_mod', 'v'):   '`begin_keywords "1800-2017"\n' + MOD + '`end_keywords\n',
  ('kw1364_iface', 'v'): '`begin_keywords "1364-2005"\n' + IF.replace('logic x;', 'wire x;') + '`end_keywords\n',
  ('iface_two_inst', 'v'): 'interface I();\n  logic x;\nendinterface\nmodule top();\n  I i1();\n  I i2();\nendmodule\n',
  ('iface_in_sub', 'v'): 'interface I();\n  logic x;\nendinterface\nmodule sub();\n  I i();\nendmodule\nmodule top();\n  sub s();\nendmodule\n',
  ('iface_gen', 'v'): 'interface I();\n  logic x;\nendinterface\nmodule top();\n  for (genvar k = 0; k < 2; k++) begin : g\n    I i();\n  end\nendmodule\n',
  ('iface_assign', 'v'): 'interface I();\n  logic x;\n  assign x = 1\'b0;\nendinterface\nmodule top();\n  I i();\nendmodule\n',
  ('iface_port', 'v'): 'interface I(input a);\n  logic x;\nendinterface\nmodule top(input a);\n  I i(a);\nendmodule\n',
  ('iface_nonansi', 'v'): 'interface I(a);\n  input a;\n  logic x;\nendinterface\nmodule top(input a);\n  I i(a);\nendmodule\n',
  ('iface_modport', 'v'): 'interface I();\n  logic x;\n  modport mp(input x);\nendinterface\nmodule top();\n  I i();\nendmodule\n',
  ('iface_read', 'v'): 'interface I();\n  logic x;\nendinterface\nmodule top(output y);\n  I i();\n  assign y = i.x;\nendmodule\n',
  ('iface_signed', 'v'): 'interface I();\n  logic signed x;\nendinterface\nmodule top();\n  I i();\nendmodule\n',
  ('iface_reg', 'v'): 'interface I();\n  reg x;\nendinterface\nmodule top();\n  I i();\nendmodule\n',
  ('iface_uarr', 'v'): 'interface I();\n  logic x [2];\nendinterface\nmodule top();\n  I i();\nendmodule\n',
  ('prog', 'v'): 'program P();\n  logic x;\nendprogram\nmodule top();\nendmodule\n',
}
for (n, ext), src in C.items():
    d = os.path.join(out, n)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.' + ext), 'w').write(src)
    d2 = os.path.join(out, n + '_sv')
    os.makedirs(d2, exist_ok=True)
    open(os.path.join(d2, 'dut.sv'), 'w').write(src)
