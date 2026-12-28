#!/usr/bin/env python3
# gen_i.py <outdir>: held-out grid of an event with iff.
import os, sys
out = sys.argv[1]
IF = 'interface ifc (input logic clk);\n  logic r;\n  logic [3:0] v;\n  clocking cb @(posedge clk);\n    input r;\n    input v;\n  endclocking\nendinterface\n\n'
H = 'module top (input logic clk, clk2, input logic e, f, input logic [3:0] w);\n  ifc u (clk);\n  logic q;\n'
def ini(ev): return IF + H + '  initial begin\n    @(%s);\n  end\nendmodule\n' % ev
def alw(ev): return IF + H + '  always @(%s) q <= e;\nendmodule\n' % ev
C = {
 'iv01_name': ini('clk iff e'),
 'iv02_sel': ini('clk iff w[1]'),
 'iv03_op': ini('clk iff (e && !f)'),
 'iv04_call': ini('clk iff $countones(w) == 1'),
 'iv05_hier': ini('clk iff u.r'),
 'iv06_or1': ini('clk or clk2 iff e'),
 'iv07_or2': ini('clk iff e or clk2'),
 'iv08_edge': ini('posedge clk iff e'),
 'iv09_always': alw('clk iff e'),
 'iv10_alwayscb': alw('u.cb iff u.cb.r'),
 'iv11_cbsel': ini('u.cb iff u.cb.v[0]'),
 'iv12_cbop': ini('u.cb iff (u.cb.r && e)'),
 'iv13_negedge': ini('negedge clk iff e'),
 'iv14_comma': ini('clk iff e, clk2'),
 'iv15_bothiff': ini('clk iff e or clk2 iff f'),
 'iv16_prop': IF + H + '  property q1;\n    @(clk iff e) f;\n  endproperty\n  assert property (q1);\nendmodule\n',
 'iv17_seq': IF + H + '  sequence s1;\n    @(clk iff e) f ##1 f;\n  endsequence\n  assert property (s1);\nendmodule\n',
 'iv18_alwayscbop': alw('u.cb iff (u.cb.r || e)'),
 'iv19_task': IF + H + '  task automatic t();\n    @(clk iff e);\n  endtask\n  initial t();\nendmodule\n',
 'iv20_gen': IF + H + '  for (genvar i = 0; i < 2; i++) begin : g\n    always @(clk iff w[i]) q <= e;\n  end\nendmodule\n',
 'iv21_wait': IF + H + '  initial begin\n    @(clk iff e) q = 1;\n    wait (e) q = 0;\n  end\nendmodule\n',
 'iv22_lit': ini('clk iff 1\'b1'),
 'iv23_cbiffname': ini('u.cb iff e'),
 'iv24_alwaysff': IF + H + '  always_ff @(clk iff e) q <= f;\nendmodule\n',
}
for k, v in C.items():
    p = os.path.join(out, 'I', k); os.makedirs(p, exist_ok=True)
    open(os.path.join(p, 'dut.sv'), 'w').write(v)
print(len(C))
