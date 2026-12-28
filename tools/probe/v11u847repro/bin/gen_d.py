#!/usr/bin/env python3
# gen_d.py <outdir>: held-out grid of a leading delay in a sequence.
import os, sys
out = sys.argv[1]
H = 'module top (input logic a, b, c, clk);\n'
def prop(body): return H + '  property q1;\n    @(posedge clk) %s;\n  endproperty\n  assert property (q1);\nendmodule\n' % body
C = {
 'dv01_rng': prop('a |-> ##[1:2] b'),
 'dv02_blank': prop('a |-> ## [1:2] b'),
 'dv03_dollar': prop('a |-> ##[1:$] b'),
 'dv04_star': prop('a |-> ##[*] b'),
 'dv05_plus': prop('a |-> ##[+] b'),
 'dv06_param': H.replace(');\n', ');\n  localparam int P = 1, Q = 3;\n') + '  property q1;\n    @(posedge clk) a |-> ##[P:Q] b;\n  endproperty\n  assert property (q1);\nendmodule\n',
 'dv07_paren': prop('a |-> ##(2) b'),
 'dv08_one': prop('a |-> ##1 b'),
 'dv09_nonov': prop('a |=> ##[1:2] b'),
 'dv10_bare': prop('##[1:2] b'),
 'dv11_inparen': prop('a |-> (##[1:2] b)'),
 'dv12_fm': prop('a |-> first_match(##[1:2] b)'),
 'dv13_and': prop('a |-> (##[1:2] b) and c'),
 'dv14_or': prop('a |-> (##[1:2] b) or c'),
 'dv15_isect': prop('a |-> (##[1:2] b) intersect (c ##2 c)'),
 'dv16_thru': prop('a |-> c throughout (##[1:2] b)'),
 'dv17_seqdecl': H + '  sequence s1;\n    ##[1:2] b;\n  endsequence\n  property q1;\n    @(posedge clk) a |-> s1;\n  endproperty\n  assert property (q1);\nendmodule\n',
 'dv18_inline': H + '  assert property (@(posedge clk) ##[1:2] b);\nendmodule\n',
 'dv19_cover': H + '  cover property (@(posedge clk) a |-> ##[1:2] b);\nendmodule\n',
 'dv20_mid': prop('a ##1 (##[1:2] b)'),
 'dv21_same': prop('a |-> ##[2:2] b'),
 'dv22_zero': prop('a |-> ##[0:2] b'),
 'dv23_inblank': prop('a |-> ##[ 1:2] b'),
 'dv24_blankdollar': prop('a |-> ## [1:$] b'),
 'dv25_inlinedollar': H + '  assert property (@(posedge clk) a |-> ##[1:$] b);\nendmodule\n',
 'dv26_more': prop('a |-> ##[1:2] b ##1 c'),
 'dv27_expr': prop('a |-> ##[1+1:3] b'),
 'dv28_assume': H + '  property q1;\n    @(posedge clk) a |-> ##[1:2] b;\n  endproperty\n  assume property (q1);\nendmodule\n',
 'dv29_genif': H + '  if (1) begin : g\n    property q1;\n      @(posedge clk) a |-> ##[1:2] b;\n    endproperty\n    assert property (q1);\n  end\nendmodule\n',
 'dv30_inlinerng': H + '  assert property (@(posedge clk) a |-> ##[1:2] b);\nendmodule\n',
 'dv31_inlinebare2': H + '  assert property (@(posedge clk) a |-> ## [1:2] b);\nendmodule\n',
 'dv32_seqdeclbare': H + '  sequence s1;\n    ## [1:2] b;\n  endsequence\n  property q1;\n    @(posedge clk) a |-> s1;\n  endproperty\n  assert property (q1);\nendmodule\n',
 'dv33_nested2': prop('a |-> ##[1:2] (##[1:3] b)'),
 'dv34_seqdeclstar': H + '  sequence s1;\n    ##[*] b;\n  endsequence\n  property q1;\n    @(posedge clk) a |-> s1;\n  endproperty\n  assert property (q1);\nendmodule\n',
}
for k, v in C.items():
    p = os.path.join(out, 'D', k); os.makedirs(p, exist_ok=True)
    open(os.path.join(p, 'dut.sv'), 'w').write(v)
print(len(C))
