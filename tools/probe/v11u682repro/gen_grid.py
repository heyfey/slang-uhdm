#!/usr/bin/env python3
"""gen_grid.py <out dir>: writes the verifier grid of pass 682 (one dut.sv per
cell) under <out dir>/{DL,DF,NW,DX}/<cell>/.
DL: a delayed continuous assignment of $bits(<literal>) in a child, delay form x
    literal size x instances (two plain, two with D overridden per instance).
DF: other calls under a reference delay and a literal delay.
NW: a net declaration assignment of $bits(<literal>) by home and instances.
DX: more delay forms at the boundary of the operation delay.
"""
import os, sys
out = sys.argv[1]
def w(grid, cell, text):
    d = os.path.join(out, grid, cell)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, "dut.sv"), "w") as f:
        f.write(text)

CHILD = """module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  {stmt}
endmodule
"""
TOP2 = """module top(input logic [7:0] x, output wire [7:0] a, b);
  c u1(x, a);
  c u2(x, b);
endmodule
"""
TOPOV = """module top(input logic [7:0] x, output wire [7:0] a, b);
  c #(.D(2)) u1(x, a);
  c #(.D(3)) u2(x, b);
endmodule
"""
TOP1 = """module top(input logic [7:0] x, output wire [7:0] a);
  c u1(x, a);
endmodule
"""
delays = [("nod", ""), ("lit", "#1 "), ("ref", "#D "), ("op", "#(D + 1) "),
          ("two", "#(1, 2) "), ("tworef", "#(D, 2) ")]
lits = [("s", "8'h1"), ("u", "'h1")]
tops = [("i1", TOP1), ("i2", TOP2), ("ov", TOPOV)]
for dn, dl in delays:
    for ln, lv in lits:
        for tn, tt in tops:
            w("DL", f"{dn}_{ln}_{tn}", CHILD.format(stmt=f"assign {dl}wa = $bits({lv});") + tt)
calls = [("signed", "$signed(x)"), ("unsigned", "$unsigned(x)"), ("clog2", "$clog2(x)"),
         ("ufunc", "f(x)")]
FUNC = """  function automatic logic [7:0] f(input logic [7:0] a); return a + 1; endfunction
"""
for dn, dl in [("lit", "#1 "), ("ref", "#D "), ("op", "#(D + 1) ")]:
    for cn, cv in calls:
        stmt = f"assign {dl}wa = {cv};"
        if cn == "ufunc":
            stmt = FUNC.strip() + "\n  " + stmt
        w("DF", f"{cn}_{dn}", CHILD.format(stmt=stmt) + TOP2)
NCHILD = """module c (input logic [7:0] x, output wire [7:0] wa);
  wire [7:0] n = $bits({lit});
  assign wa = n;
endmodule
"""
ntops = {
    "i1": TOP1,
    "i2": TOP2,
    "g2": """module top(input logic [7:0] x, output wire [7:0] a [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    c u(x, a[k]);
  end
endmodule
""",
    "g2p1": """module top(input logic [7:0] x, output wire [7:0] a [3]);
  for (genvar k = 0; k < 2; k++) begin : g
    c u(x, a[k]);
  end
  c u2(x, a[2]);
endmodule
""",
}
for ln, lv in [("s", "8'h1"), ("u", "'h1"), ("f", "'1"), ("d", "5")]:
    for tn, tt in ntops.items():
        w("NW", f"{ln}_{tn}", NCHILD.format(lit=lv) + tt)
    w("NW", f"{ln}_top", f"""module top(output wire [7:0] wa);
  wire [7:0] n = $bits({lv});
  assign wa = n;
endmodule
""")
    w("NW", f"{ln}_refdly", f"""module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  wire [7:0] #D n = $bits({lv});
  assign wa = n;
endmodule
""" + TOP2)
    w("NW", f"{ln}_delay", f"""module top(output wire [7:0] wa);
  wire [7:0] #2 n = $bits({lv});
  assign wa = n;
endmodule
""")
# DX: more delay forms (the boundary of the operation delay), one instance
CHILDL = """module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  localparam int L = D + 1;
  {stmt}
endmodule
"""
for dn, dl in [("litop", "#(1 + 1) "), ("mul", "#(D * 2) "), ("paren", "#(D) "),
               ("lp", "#L "), ("mtm", "#(1:D:3) "), ("opfirst", "#(D + 1, 2) ")]:
    for ln, lv in lits:
        w("DX", f"{dn}_{ln}", CHILDL.format(stmt=f"assign {dl}wa = $bits({lv});") + TOP1)
