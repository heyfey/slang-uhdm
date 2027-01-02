#!/usr/bin/env python3
# gen_d.py <out dir>: the D grid of pass 890 (the delay of a continuous
# assignment, a net declaration, a gate and a UDP instance): the delay's form x
# its position.  Each cell declares only the name its delay reads (no
# initializer).  Writes <out dir>/<cell>/dut.sv for cells that do not exist yet.
import os, sys
out = sys.argv[1]
# form -> (declaration, delay)
FORMS = {
    'lit': ('', '#5'), 'plit': ('', '#(5)'), 'real': ('', '#0.1'), 'preal': ('', '#(0.1)'),
    'par': ('  parameter P = 2;\n', '#P'), 'ppar': ('  parameter P = 2;\n', '#(P)'),
    'lpar': ('  localparam L = 3;\n', '#L'), 'plpar': ('  localparam L = 3;\n', '#(L)'),
    'ivar': ('  integer iv;\n', '#iv'), 'pivar': ('  integer iv;\n', '#(iv)'),
    'rvar': ('  real rv;\n', '#rv'), 'prvar': ('  real rv;\n', '#(rv)'),
    'tvar': ('  time tv;\n', '#tv'), 'ptvar': ('  time tv;\n', '#(tv)'),
    'net': ('  wire wn;\n', '#wn'), 'pnet': ('  wire wn;\n', '#(wn)'),
    'expr': ('  parameter P = 2;\n', '#(P+1)'), 'vexpr': ('  integer iv;\n', '#(iv+1)'),
    'two': ('', '#(1,2)'), 'twovar': ('  integer iv;\n', '#(iv,2)'),
    'tworeal': ('  real rv;\n', '#(rv,0)'),
    'mtm': ('', '#(1:2:3)'),
}
# (`#(1,2,3)` is no cell: Surelog rejects three delays on a UDP, and on a `not`
# gate its run fails; slang rejects the UDP's.)
UDP = """primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
"""
POS = {
    'ca': lambda dc, d: f"module top(input a, output b);\n{dc}  assign {d} b = a;\nendmodule\n",
    'nd': lambda dc, d: f"module top(input a, output b);\n{dc}  wire {d} w = a;\n  assign b = w;\nendmodule\n",
    'gate': lambda dc, d: f"module top(input a, output b);\n{dc}  not {d} g (b, a);\nendmodule\n",
    'udp': lambda dc, d: f"module top(input a, output b);\n{dc}  u1 {d} g (b, a);\nendmodule\n" + UDP,
}
cells = {}
for pn, pf in POS.items():
    for fn, (dc, d) in FORMS.items():
        cells[f'{pn}_{fn}'] = pf(dc, d)
SUB = "module top(input a, output b);\n  s u(.a(a), .b(b));\nendmodule\nmodule s(input a, output b);\n"
cells['sub_ca_pivar'] = SUB + "  integer iv;\n  assign #(iv) b = a;\nendmodule\n"
cells['sub_ca_ivar'] = SUB + "  integer iv;\n  assign #iv b = a;\nendmodule\n"
cells['sub_ca_prvar'] = SUB + "  real rv;\n  assign #(rv) b = a;\nendmodule\n"
cells['sub_udp_preal'] = SUB + "  u1 #(0.1) g (b, a);\nendmodule\n" + UDP
cells['sub_udp_tworeal'] = SUB + "  real rv;\n  u1 #(rv, 0) g (b, a);\nendmodule\n" + UDP
cells['sub_udp_plit'] = SUB + "  u1 #(5) g (b, a);\nendmodule\n" + UDP
cells['gen_ca_pivar'] = "module top(input a, output b);\n  integer iv;\n  if (1) begin : g\n    assign #(iv) b = a;\n  end\nendmodule\n"
cells['gen_udp_preal'] = "module top(input a, output b);\n  if (1) begin : g\n    u1 #(0.1) q (b, a);\n  end\nendmodule\n" + UDP
cells['udp_nodly'] = "module top(input a, output b);\n  u1 g (b, a);\nendmodule\n" + UDP
cells['gate_nodly'] = "module top(input a, output b);\n  not g (b, a);\nendmodule\n"
cells['two_ca_ivar'] = "module top(input a, output b, c);\n  integer iv;\n  assign #iv b = a, c = a;\nendmodule\n"
os.makedirs(out, exist_ok=True)
for n, src in cells.items():
    d = os.path.join(out, n)
    if os.path.exists(os.path.join(d, 'dut.sv')):
        continue
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(cells), 'cells')
