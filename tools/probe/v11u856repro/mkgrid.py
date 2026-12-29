#!/usr/bin/env python3
"""Writes the verifier grids of pass 856 under cases/<grid>/<cell>/dut.sv.
usage: mkgrid.py <grid> ...   (run from the repository root)"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))

def put(grid, cell, text):
    d = os.path.join(HERE, "cases", grid, cell)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, "dut.sv"), "w") as f:
        f.write(text)

# BL: a dotted call spelled with blanks / a line break / a comment around the
# dot, in four positions.  Every cell differs from its row's s0 in the callee's
# spelling only.
SPELL = {
    "s0": "u.f(1)",
    "s1": "u. f(1)",
    "s2": "u .f(1)",
    "s3": "u . f (1)",
    "s4": "u.\n      f(1)",
    "s5": "u./*c*/f(1)",
    "s6": "u.  v. h(1)",
    "s7": "u.v.h(1)",
}
POS = {
    "R": "y = {C};",
    "I": "if ({C} == 1) y = 2;",
    "A": "g2({C});",
    "S": "u.g({C});",
}
BL_T = """module n;
  function int h(input int x); return x; endfunction
endmodule
module m;
  n v();
  function int f(input int x); return x; endfunction
  task g(input int x); endtask
endmodule
module top;
  m u();
  int y;
  task g2(input int x); y = x; endtask
  initial begin
    {S}
  end
endmodule
"""

def bl():
    for p, st in POS.items():
        for k, sp in SPELL.items():
            put("BL", p + k, BL_T.format(S=st.format(C=sp)))


# HG: a dotted call statement, held-out grid of § hierStmtCallMethodShape856.
# One template; the hole is the statement (in top's initial, in the port
# module's initial or in a class method).
SUBS = """  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
"""
HG_T = """interface ifc;
{SUBS}endinterface
module o;
{SUBS}endmodule
module n;
  o w();
{SUBS}endmodule
module m;
  n v();
{SUBS}endmodule
module pm(ifc p);
  int z;
  initial begin
    {P}
  end
endmodule
class C;
{SUBS}endclass
class D extends C;
  task run();
    {K}
  endtask
endclass
module top;
  m u();
  m ua[2]();
  ifc i();
  pm pp(.p(i));
  C c = new;
  int y;
  if (1) begin : g
{SUBS}  end
  for (genvar k = 0; k < 2; k++) begin : ga
{SUBS}  end
  initial begin
    {T}
  end
endmodule
"""
RECV = {  # where: T top, P port module, K class method
    "mi": ("T", "u"), "ae": ("T", "ua[0]"), "ii": ("T", "i"), "ip": ("P", "p"),
    "gb": ("T", "g"), "ga": ("T", "ga[1]"),
    "cl": ("T", "c"), "th": ("K", "this"), "su": ("K", "super"),
    "rt": ("T", "$root.top.u"), "n3": ("T", "u.v"), "n4": ("T", "u.v.w"),
}
CALL = {
    "t1": "{R}.t(1);", "t2": "{R}.t2(1, 2);", "vc": "void'({R}.f(1));",
    "t0": "{R}.t0();", "tn": "{R}.t2(.b(2), .a(1));", "td": "{R}.td();",
    "vf": "{R}.vf(1);", "ex": "y = {R}.f(1);", "tb": "{R}.t0;",
    "tp": "{R}.t3(.b(5));", "t3": "{R}.t3(5);", "lb": "lb: {R}.t(1);",
}
def hg():
    for rk, (where, r) in RECV.items():
        calls = list(CALL) if rk in ("mi", "n3", "n4", "ii", "cl") else ["t1", "t2", "vc", "ex", "lb"]
        for ck in calls:
            st = CALL[ck].format(R=r)
            if where == "P" and ck == "ex":
                st = st.replace("y =", "z =")
            if where == "K" and ck == "ex":
                st = st.replace("y =", "void'(") .replace(";", ");") if False else "begin int y; " + st + " end"
            h = {"T": "", "P": "", "K": ""}
            h[where] = st
            put("HG", rk + "_" + ck, HG_T.format(SUBS=SUBS, T=h["T"], P=h["P"], K=h["K"]))

# DB: the statement between a disable and its target, x the target.
WRAP = {
    "if": "if (c) {S}", "ie": "if (c) i = 1; else {S}", "ca": "case (i) 0: {S} endcase",
    "cz": "casez (i) 0: {S} endcase", "cd": "case (i) default: {S} endcase",
    "rc": "randcase 1: {S} endcase", "fo": "for (int k = 0; k < 2; k++) {S}",
    "fe": "foreach (a[k]) {S}", "wh": "while (c) {S}", "dw": "do {S} while (c);",
    "rp": "repeat (2) {S}", "fv": "forever {S}", "wt": "wait (c) {S}",
    "dl": "#1 {S}", "ev": "@(c) {S}", "ub": "begin {S} end", "nb": "begin : N2 {S} end",
    "fj": "fork {S} join", "fn": "fork {S} join_none", "fi": "for (int k = 0; k < 2; k++) if (c) {S}",
    "if2": "if (c) for (int k = 0; k < 2; k++) {S}", "no": "{S}",
}
DB_T = {
    "B": """module top;
  int i; logic c; int a[2];
  initial begin : B
    {W}
  end
endmodule
""",
    "F": """module top;
  int i; logic c; int a[2];
  initial fork : B
    {W}
  join
endmodule
""",
    "T": """module top;
  int i; logic c; int a[2];
  task B;
    {W}
  endtask
  initial B;
endmodule
""",
    "O": """module top;
  int i; logic c; int a[2];
  initial begin : B
    #5 i = 1;
  end
  initial begin : O
    {W}
  end
endmodule
""",
}
def db():
    for tk, tpl in DB_T.items():
        for wk, w in WRAP.items():
            put("DV", tk + "_" + wk, tpl.format(W=w.format(S="disable B;")))
    # the target is the breaker's own body / a block inside the breaker
    for wk in ("fo", "fe", "ca", "rc", "wt", "dl", "wh", "if"):
        w = WRAP[wk].format(S="begin : L disable L; end")
        put("DV", "S_" + wk, DB_T["B"].format(W=w))
        w = WRAP[wk].format(S="begin : L if (c) disable L; end")
        put("DV", "S2_" + wk, DB_T["B"].format(W=w))

# FV: the type of a for-header loop variable x where the loop stands.  (`var i`
# with no type is rejected by both tools and by Surelog's parser: no cell.)
TYPES = {
    "int": "int", "itg": "integer", "byt": "byte", "shi": "shortint", "lgi": "longint",
    "tim": "time", "bit": "bit", "lgc": "logic", "lv4": "logic [3:0]", "bs8": "bit signed [7:0]",
    "rea": "real", "srl": "shortreal", "enm": "e_t", "pst": "s_t",
    "byu": "byte unsigned", "inu": "int unsigned", "lgu": "longint unsigned", "shu": "shortint unsigned",
    "tdb": "b_t",
}
FV_T = """module top;
  typedef enum {{E0, E1, E2}} e_t;
  typedef struct packed {{ logic [3:0] f; }} s_t;
  typedef byte b_t;
  int y;
  logic clk;
{BODY}endmodule
"""
PLACE = {
    "fn": "  function int fq();\n    for ({T} i = 0; i < 2; i++) y = y + 1;\n    return y;\n  endfunction\n",
    "al": "  always @(posedge clk)\n    for ({T} i = 0; i < 2; i++) y <= y + 1;\n",
    "in": "  initial\n    for ({T} i = 0; i < 2; i++) y = y + 1;\n",
    "gb": "  if (1) begin : g\n    always @(posedge clk)\n      for ({T} i = 0; i < 2; i++) y <= y + 1;\n  end\n",
}
def fv():
    for tk, ty in TYPES.items():
        for pk, pl in PLACE.items():
            body = pl.format(T=ty)
            if tk == "enm":
                body = body.replace("i = 0; i < 2; i++", "i = E0; i != E2; i = e_t'(i + 1)")
            put("FV", pk + "_" + tk, FV_T.format(BODY=body))
    put("FV", "in_two", FV_T.format(BODY="  initial\n    for (byte i = 0, longint j = 0; i < 2; i++) y = y + 1;\n"))
    put("FV", "in_two2", FV_T.format(BODY="  initial\n    for (time i = 0, int j = 0; i < 2; i++) y = y + 1;\n"))

GRIDS = {"BL": bl, "HG": hg, "DV": db, "FV": fv}
for g in sys.argv[1:]:
    GRIDS[g]()
