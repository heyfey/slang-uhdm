#!/usr/bin/env python3
"""gen_tv.py <out dir>: grid TV of pass 682's verifier, the `var` qualifier of an
array of a module typedef declared in a generate block (law
tdElemElabCopyGenScope682) and at module scope (law 517), one declaration a cell."""
import os, sys
out = sys.argv[1]
def w(cell, text):
    d = os.path.join(out, "TV", cell)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(text)
T = """module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
{body}
endmodule
"""
GEN = """  for (genvar x = 0; x < 1; x++) begin : g
    {decl}
    assign a[0] = pf;
  end
  assign o = g[0].a[0];"""
MOD = """  {decl}
  assign a[0] = pf;
  assign o = a[0];"""
for n, d in [("plain", "t a [2];"), ("var", "var t a [2];"), ("var_init", "var t a [2] = '{default: '0};"),
             ("static", "static t a [2];")]:
    w(f"gen_{n}", T.format(body=GEN.format(decl=d)))
    w(f"mod_{n}", T.format(body=MOD.format(decl=d)))
