#!/usr/bin/env python3
"""gen_grid.py <out dir>: the step-0 grid of task 844. One cell per word and
place, as dut.v (Verilog-lexed by Surelog) and as dut.sv (the same text)."""
import os
import sys

WORDS = ['type', 'ref', 'new', 'byte', 'bit', 'logic', 'var', 'context', 'expect', 'soft',
         'global', 'do', 'this', 'randomize', 'final', 'sample']

PLACES = {
    'net': "module top(output o);\n  wire W;\n  assign W = 1'b1;\n  assign o = W;\nendmodule\n",
    'var': "module top(output reg o);\n  reg W;\n  initial begin\n    W = 1'b0;\n    o = W;\n  end\nendmodule\n",
    'port': "module top(input W, output o);\n  assign o = W;\nendmodule\n",
    'param': "module top(output [3:0] o);\n  parameter W = 4'd3;\n  assign o = W;\nendmodule\n",
    'inst': "module sub(output o);\n  assign o = 1'b1;\nendmodule\nmodule top(output o);\n  sub W(.o(o));\nendmodule\n",
    'module': "module W(output o);\n  assign o = 1'b1;\nendmodule\nmodule top(output o);\n  W u(.o(o));\nendmodule\n",
    'func': "module top(output o);\n  function W;\n    input a;\n    W = a;\n  endfunction\n  assign o = W(1'b1);\nendmodule\n",
    'task': "module top(output reg o);\n  task W;\n    output x;\n    x = 1'b1;\n  endtask\n  initial W(o);\nendmodule\n",
    'genvar': "module top(output [1:0] o);\n  genvar W;\n  generate\n    for (W = 0; W < 2; W = W + 1) begin : g\n      assign o[W] = 1'b1;\n    end\n  endgenerate\nendmodule\n",
    'label': "module top(output reg o);\n  initial begin : W\n    o = 1'b1;\n  end\nendmodule\n",
}

out = sys.argv[1]
for w in WORDS:
    for p, t in PLACES.items():
        for ext in ('v', 'sv'):
            d = os.path.join(out, ext, '%s_%s' % (w, p))
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, 'dut.' + ext), 'w') as f:
                f.write(t.replace('W', w))
