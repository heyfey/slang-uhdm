#!/usr/bin/env python3
"""gen_homes.py <out dir>: grid HL (one home of `$bits(<literal>)` per cell, the
statements of the master's h01) and HA (one argument kind per cell, h02's),
each in a module of its own, so a line of h01/h02 is judged alone."""
import os, sys
out = sys.argv[1]
def w(grid, cell, text):
    d = os.path.join(out, grid, cell)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(text)
HDR = "module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);\n"
homes = {
    "lparam": "  localparam int P = $bits(8'h1);\n  assign o = P;\n",
    "param_op": "  parameter int Q = $bits(4'b0) + 1;\n  assign o = Q;\n",
    "range": "  logic [$bits(4'h3)-1:0] x;\n  assign x = i[3:0];\n  assign o = {x, x};\n",
    "func": "  function automatic logic [7:0] f(input logic [7:0] a);\n    return a + $bits(8'h2);\n  endfunction\n  assign o = f(i);\n",
    "genif": "  if ($bits(2'b0) == 2) begin : g\n    assign o = i;\n  end\n",
    "genif_body": "  if (1) begin : g\n    assign o = $bits(8'h1) + 1;\n  end\n",
    "ff": "  always_ff @(posedge clk) o <= $bits(8'h7);\n",
    "case_arm": "  always_comb begin\n    case (s)\n      2'd0: o = $bits(3'b0);\n      default: o = 8'h0;\n    endcase\n  end\n",
    "ternary": "  always_comb o = s[0] ? $bits(8'h1) : $bits(16'h1);\n",
    "repl": "  always_comb o = {4'h0, {$bits(4'h0){1'b1}}};\n",
    "partsel": "  logic [3:0] x;\n  assign x = i[$bits(4'h0)-1:0];\n  assign o = {x, x};\n",
    "pattern": "  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;\n  s_t st;\n  assign st = '{a: $bits(4'h1), b: 4'h0};\n  assign o = st;\n",
    "initial": "  initial o = $bits(8'h1);\n",
    "ca_plus": "  assign o = $bits(8'h1) + 1;\n",
}
for n, b in homes.items():
    w("HL", n, HDR + b + "endmodule\n")
PK = "package pk;\n  typedef logic [5:0] six_t;\n  localparam int W = 5;\nendpackage\n"
H2 = "module top(input logic [7:0] a, input logic [3:0] b, output logic [7:0] o);\n  localparam logic [7:0] LP = 8'h3;\n"
args = {
    "type": "$bits(logic [3:0])", "int": "$bits(int)", "pkg_td": "$bits(pk::six_t)",
    "lparam": "$bits(LP)", "pkg_param": "$bits(pk::W)", "concat_sig": "$bits({a, b})",
    "lit_op": "$bits(4'h1 + 4'h2)", "str": "$bits(\"ab\")", "concat_lit": "$bits({4'h1, 2'b0})",
    "zero": "$bits('0)", "clog2": "$clog2(8)", "signed": "$signed(4'h9)",
    "unsigned": "$unsigned(-4'sd1)", "sum": "$bits(a) + $bits(8'h1)",
}
for n, e in args.items():
    w("HA", n, PK + H2 + f"  assign o = {e};\nendmodule\n")
# UC: other system calls over an unsized literal (does golden's typespec copy
# reach them, and does ours keep the call there)
for n, e in {"signed_h1": "$signed('h1)", "clog2_h4": "$clog2('h4)",
             "unsigned_fill": "$unsigned('1)", "countones_h3": "$countones('h3)",
             "bits_h1_or": "$bits('h1) | 8'h0"}.items():
    w("UC", n, f"module top(output logic [7:0] wa);\n  assign wa = {e};\nendmodule\n")
