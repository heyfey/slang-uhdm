#!/usr/bin/env python3
"""gen.py <out dir> — round 4 of v11u583: WHO ELSE SEES THE READER.  A
package p holds a base O and a reader C = '{a: 5, b: O.k}; a module (or
another design unit) sees p and does something with C, so the database also
holds the IMPORTED COPIES of p's parameters under the instance.  Axes: the
base's shape (B), how the unit sees the package and what it does with the
reader (M).  Writes <out>/<cell>/dut.sv.  A pair differs in one property."""
import os, sys

CFG = "typedef struct packed { int a; int b; } cfg_t;"
RD = "localparam cfg_t C = '{a: 5, b: %s};"

# base shapes: (declarations, read)
B = {
    "F": (["typedef struct packed { int i; int j; int k; } flat_t;",
           "localparam flat_t O = '{i: 1, j: 2, k: 3};"], "O.k"),
    "N1": (["typedef struct packed { cfg_t i; int k; } outer_t;",
            "localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};"], "O.k"),
    "N2": (["typedef struct packed { int k; cfg_t i; } outer_t;",
            "localparam outer_t O = '{k: 3, i: '{a: 1, b: 2}};"], "O.k"),
    # nested member written as a literal, not a pattern (pair of N1)
    "N1L": (["typedef struct packed { cfg_t i; int k; } outer_t;",
             "localparam outer_t O = '{i: 64'h1_00000002, k: 3};"], "O.k"),
    "POS": (["typedef struct packed { int i; int j; int k; } flat_t;",
             "localparam flat_t O = '{1, 2, 3};"], "O.k"),
    "NEG": (["typedef struct packed { int i; int j; int k; } flat_t;",
             "localparam flat_t O = '{i: -1, j: 2, k: 3};"], "O.k"),
    "XZ": (["typedef struct packed { logic [31:0] i; int j; int k; } flat_t;",
            "localparam flat_t O = '{i: 32'hxxxx_0000, j: 2, k: 3};"], "O.k"),
    "XZC": (["typedef struct packed { logic [31:0] i; int j; int k; } flat_t;",
             "localparam flat_t O = '{i: 32'h1111_0000, j: 2, k: 3};"], "O.k"),
    "EN": (["typedef enum int { RED, GRN } col_e;",
            "typedef struct packed { col_e i; int j; int k; } flat_t;",
            "localparam flat_t O = '{i: GRN, j: 2, k: 3};"], "O.k"),
    "ARR": (["typedef struct packed { logic [1:0][15:0] i; int j; int k; } flat_t;",
             "localparam flat_t O = '{i: '{16'd1, 16'd2}, j: 2, k: 3};"], "O.k"),
    "ARRL": (["typedef struct packed { logic [1:0][15:0] i; int j; int k; } flat_t;",
              "localparam flat_t O = '{i: 32'h0001_0002, j: 2, k: 3};"], "O.k"),
    "LAL": (["typedef struct packed { int i; int j; int k; } flat_t;",
             "typedef flat_t alias_t;",
             "localparam alias_t O = '{i: 1, j: 2, k: 3};"], "O.k"),
    "FWD": (["typedef struct flat_t;", "typedef flat_t alias_t;",
             "typedef struct packed { int i; int j; int k; } flat_t;",
             "localparam alias_t O = '{i: 1, j: 2, k: 3};"], "O.k"),
    "FWDC": (["typedef struct packed { int i; int j; int k; } flat_t;",
              "typedef flat_t alias_t;",
              "localparam alias_t O = '{i: 1, j: 2, k: 3};"], "O.k"),
    "SCR": (["typedef struct packed { int i; int j; int k; } flat_t;",
             "localparam flat_t O = '{i: 1, j: 2, k: 3};"], "p::O.k"),
    "N1AL": (["typedef struct packed { cfg_t i; int k; } outer_t;", "typedef outer_t oal_t;",
              "localparam oal_t O = '{i: '{a: 1, b: 2}, k: 3};"], "O.k"),
    "CH": (["typedef struct packed { int i; int j; int k; } flat_t;",
            "localparam flat_t O0 = '{i: 1, j: 2, k: 3};",
            "localparam flat_t O = O0;"], "O.k"),
    "CHN": (["typedef struct packed { cfg_t i; int k; } outer_t;",
             "localparam outer_t O0 = '{i: '{a: 1, b: 2}, k: 3};",
             "localparam outer_t O = O0;"], "O.k"),
}


def pkg(b, name="p"):
    decls, rd = B[b]
    body = [CFG] + decls + [RD % rd.replace("p::", name + "::")]
    return "package %s;\n" % name + "".join("  " + l + "\n" for l in body) + "endpackage\n"


# how a unit sees p and what it does with C
M = {
    "init": "module top; import p::*; int x; initial x = C.a; endmodule\n",
    "initb": "module top; import p::*; int x; initial x = C.b; endmodule\n",
    "assign": "module top (output int o); import p::*; assign o = C.b; endmodule\n",
    "whole": "module top; import p::*; cfg_t y; initial y = C; endmodule\n",
    "expl": "module top; import p::C; int x; initial x = C.b; endmodule\n",
    "explO": "module top; import p::O; int x; initial x = O.k; endmodule\n",
    "scoped": "module top; int x; initial x = p::C.b; endmodule\n",
    "hdr": "module top import p::*; (output int o); assign o = C.b; endmodule\n",
    "unit": "import p::*;\nmodule top; int x; initial x = C.b; endmodule\n",
    "iface": "interface ifc; import p::*; int x; initial x = C.b; endinterface\n"
             "module top; ifc u(); endmodule\n",
    "prog": "program prg; import p::*; int x; initial x = C.b; endprogram\n"
            "module top; prg u(); endmodule\n",
    "gen": "module top; import p::*; int x;\n  if (1) begin : g initial x = C.b; end\nendmodule\n",
    "ovr": "module sub #(parameter p::cfg_t P = '0) (output int o); assign o = P.b; endmodule\n"
           "module top (output int o); import p::*; sub #(.P(C)) u(.o(o)); endmodule\n",
    "lp": "module top; import p::*; localparam cfg_t L = C; int x; initial x = L.b; endmodule\n",
    "none": "module top; import p::*; int x; initial x = 1; endmodule\n",
    "noimp": "module top; int x; initial x = 1; endmodule\n",
    "two": "module s1 (output int o); import p::*; assign o = C.b; endmodule\n"
           "module s2 (output int o); import p::*; assign o = C.a; endmodule\n"
           "module top (output int o1, o2); s1 u1(.o(o1)); s2 u2(.o(o2)); endmodule\n",
    "twoinst": "module s1 (output int o); import p::*; assign o = C.b; endmodule\n"
               "module top (output int o1, o2); s1 u1(.o(o1)); s1 u2(.o(o2)); endmodule\n",
    "twonone": "module s1 (output int o); import p::*; assign o = C.b; endmodule\n"
               "module s2 (output int o); import p::*; assign o = 1; endmodule\n"
               "module top (output int o1, o2); s1 u1(.o(o1)); s2 u2(.o(o2)); endmodule\n",
    "pkgpkg": "package q; import p::*; localparam int Q = C.b; endpackage\n"
              "module top; import q::*; int x; initial x = Q; endmodule\n",
    "export": "package q; import p::*; export p::*; localparam int Q = C.b; endpackage\n"
              "module top; import q::*; int x; initial x = C.b + Q; endmodule\n",
    "funcarg": "module top; import p::*; int x;\n"
               "  function automatic int f(cfg_t c = C); return c.b; endfunction\n"
               "  initial x = f();\nendmodule\n",
}

# round 4, task 4: listings the earlier rounds did not vary (the reader
# seen through a class, a generate scope under two instances, $unit, a
# reader in the module over the package's base, cont_assign forms)
T = {
    "clsprop": "module top; import p::*; int x;\n"
               "  class K; int v = C.b; endclass\n  initial begin K k = new; x = k.v; end\nendmodule\n",
    "clsparam": "module top; import p::*; int x;\n"
                "  class K #(parameter cfg_t P = C); int v = P.b; endclass\n"
                "  initial begin K #() k = new; x = k.v; end\nendmodule\n",
    "clsrd": "module top; import p::*; int x;\n"
             "  class K; localparam cfg_t L = '{a: 1, b: O.k}; int v = L.b; endclass\n"
             "  initial begin K k = new; x = k.v; end\nendmodule\n",
    "gen2": "module sub (output int o); import p::*;\n"
            "  if (1) begin : g localparam cfg_t L = C; assign o = L.a; end\nendmodule\n"
            "module top (output int o1, o2); sub u1(.o(o1)); sub u2(.o(o2)); endmodule\n",
    "unitrd": "localparam p::cfg_t CU = '{a: 5, b: p::O.k};\n"
              "module top; int x; initial x = CU.a; endmodule\n",
    "modrd": "module top; import p::*; localparam cfg_t L = '{a: 1, b: O.k}; int x; initial x = L.a; endmodule\n",
    "modrd2": "module sub (output int o); import p::*; localparam cfg_t L = '{a: 1, b: O.k}; assign o = L.a; endmodule\n"
              "module top (output int o1, o2); sub u1(.o(o1)); sub u2(.o(o2)); endmodule\n",
    "iface2": "interface ifc; import p::*; int x; initial x = C.b; endinterface\n"
              "module top; ifc u1(); ifc u2(); endmodule\n",
    "ifrd": "interface ifc; import p::*; localparam cfg_t L = '{a: 1, b: O.k}; int x; initial x = L.a; endinterface\n"
            "module top; ifc u(); endmodule\n",
    "asplus": "module top (output int o); import p::*; assign o = C.b + 1; endmodule\n",
    "asscoped": "module top (output int o); assign o = p::C.b; endmodule\n",
    "asA": "module top (output int o); import p::*; assign o = C.a; endmodule\n",
    "aswhole": "module top (output p::cfg_t o); import p::*; assign o = C; endmodule\n",
    "asgen2": "module sub (output int o); import p::*; if (1) begin : g assign o = C.b; end endmodule\n"
              "module top (output int o1, o2); sub u1(.o(o1)); sub u2(.o(o2)); endmodule\n",
}

CELLS = {}
for b in B:
    CELLS["b_%s_init" % b] = pkg(b) + M["init"]
for b in ("F", "N1", "FWD"):
    for m in M:
        if m == "init":
            continue
        CELLS["m_%s_%s" % (b, m)] = pkg(b) + M[m]
for b in ("N2", "NEG", "XZ", "LAL", "POS", "ARR"):
    for m in ("assign", "scoped", "iface", "none"):
        CELLS["x_%s_%s" % (b, m)] = pkg(b) + M[m]

for b in ("F", "N1", "LAL"):
    for m in T:
        CELLS["t_%s_%s" % (b, m)] = pkg(b) + T[m]
for b in ("LAL",):
    for m in ("pkgpkg", "export", "two", "unit", "lp"):
        CELLS["m_%s_%s" % (b, m)] = pkg(b) + M[m]

# minimal pair of the importing package: q holds a copy of p's reader or not
Q = {
    "qimp": "package q; import p::*; localparam int Q = C.b; endpackage\n"
            "module top; import q::*; int x; initial x = Q; endmodule\n",
    "qnoimp": "package q; localparam int Q = 3; endpackage\n"
              "module top; import q::*; int x; initial x = Q; endmodule\n",
}
for b in ("F", "N1", "LAL"):
    for m in Q:
        CELLS["q_%s_%s" % (b, m)] = pkg(b) + Q[m]

if __name__ == "__main__":
    out = sys.argv[1]
    for n, src in CELLS.items():
        os.makedirs(os.path.join(out, n), exist_ok=True)
        with open(os.path.join(out, n, "dut.sv"), "w") as f:
            f.write(src)
    print(len(CELLS), "cells")
