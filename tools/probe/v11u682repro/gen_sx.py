#!/usr/bin/env python3
"""gen_sx.py <out dir>: grid SY of pass 682's verifier, `$bits(<literal>)` and its
controls as the index of a select on the left of a continuous assignment over an
unpacked array (and a packed vector), in range."""
import os, sys
out = sys.argv[1]
def w(cell, text):
    d = os.path.join(out, "SY", cell)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(text)
ARR = """module top(input logic [7:0] i, output logic [7:0] o);
  logic [7:0] m [64];
  assign m[{idx}] = i;
  assign o = m[1];
endmodule
"""
VEC = """module top(input logic [7:0] i, output logic [63:0] o);
  assign o[{idx}] = i[0];
endmodule
"""
idx = {"lit": "1", "litop": "0 + 1", "bits_s": "$bits(1'b0)", "bits_u": "$bits('h0)",
       "bits_str": "$bits(\"a\")", "bits_sig": "$bits(i[0])", "clog2": "$clog2(4)"}
for n, e in idx.items():
    w(f"arr_{n}", ARR.format(idx=e))
    w(f"vec_{n}", VEC.format(idx=e))
