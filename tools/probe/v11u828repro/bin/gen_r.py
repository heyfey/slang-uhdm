#!/usr/bin/env python3
# law 1 axes: array form x port form x body use
import os, sys
out = sys.argv[1]
IF = """interface ifc;
  logic v;
  modport mon(input v);
endinterface
"""
def arb(params, port, body):
    return f"""module arb #({params}) ({port}, output logic o);
{body}endmodule
"""
TOPI = """module top;
  ifc i ();
  logic o;
endmodule
"""
arrs = {
 "a2": "parameter int P [2]",
 "a10": "parameter int P [1:0]",
 "aN": "parameter int N = 2, parameter int P [N]",
 "a2d": "parameter int P [2][2]",
 "apk": "parameter bit [3:0] P [1:0]",
 "ast": None,
 "atp": "parameter type T = int, parameter T P [2]",
 "anoarr": "parameter int P",
}
ports = {"mp": "ifc.mon m", "if": "ifc m", "ifa": "ifc.mon m [2]", "gen": "interface m"}
bodies = {
 "nothing": "  assign o = 1'b0;\n",
 "index": "  assign o = P[0][0];\n",
 "foreach": "  always_comb begin o = 0; foreach (P[k]) o ^= P[k][0]; end\n",
 "size": "  localparam int S = $size(P);\n  assign o = S[0];\n",
 "genloop": "  for (genvar k = 0; k < 2; k++) begin : g\n    localparam int E = P[k];\n  end\n  assign o = 1'b0;\n",
}
cells = {}
for an, a in arrs.items():
    for pn, p in ports.items():
        for bn, b in bodies.items():
            if pn != "mp" and bn not in ("nothing", "index"): continue
            if an in ("a2d","atp","ast","anoarr") and bn in ("foreach","genloop"): continue
            pre = IF
            if a is None:
                pre += "package ps; typedef struct { int x; } s_t; endpackage\n"
                a = "parameter ps::s_t P [2]"
                if bn == "index": b = "  assign o = P[0].x[0];\n"
            if an == "a2d" and bn == "index": b = "  assign o = P[0][0][0];\n"
            if an == "atp" and bn == "index": b = "  assign o = 1'b0;\n  localparam T Z = P[0];\n"
            cells[f"r_{an}_{pn}_{bn}"] = pre + arb(a, p, b) + TOPI
            a = arrs[an]; b = bodies[bn]
for n, t in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(t)
print(len(cells))
