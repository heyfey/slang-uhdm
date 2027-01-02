#!/usr/bin/env python3
# gen_e.py <out dir>: the E grid of pass 890 (the language a file is read in):
# each source twice, as <cell>_v/dut.v and <cell>_sv/dut.sv, nothing else
# differing.  Writes only cells that do not exist yet.
import os, sys
out = sys.argv[1]
cells = {
    # an interface's `logic x;` (issue_01360) and its neighbours
    'e01_iface_logic_paren': "module top;\n  I u();\nendmodule\ninterface I();\n  logic x;\nendinterface\n",
    'e02_iface_logic_noparen': "module top;\n  I u();\nendmodule\ninterface I;\n  logic x;\nendinterface\n",
    'e03_iface_logic_ansi': "module top(input a);\n  I u(.a(a));\nendmodule\ninterface I(input a);\n  logic x;\nendinterface\n",
    'e04_iface_logic_vec': "module top;\n  I u();\nendmodule\ninterface I();\n  logic [1:0] x;\nendinterface\n",
    'e05_iface_logic_init': "module top;\n  I u();\nendmodule\ninterface I();\n  logic x = 1'b0;\nendinterface\n",
    'e06_iface_logic_two': "module top;\n  I u();\nendmodule\ninterface I();\n  logic x, y;\nendinterface\n",
    'e07_iface_logic_used': "module top;\n  I u();\n  assign u.x = 1'b1;\nendmodule\ninterface I();\n  logic x;\nendinterface\n",
    'e08_iface_uninst': "module top;\nendmodule\ninterface I();\n  logic x;\nendinterface\n",
    'e09_iface_reg': "module top;\n  I u();\nendmodule\ninterface I();\n  reg x;\nendinterface\n",
    'e10_mod_logic_paren': "module top;\n  m u();\nendmodule\nmodule m();\n  logic x;\nendmodule\n",
    'e11_prog_logic_paren': "module top;\nendmodule\nprogram P();\n  logic x;\nendprogram\n",
    # `var` as a type name (issue_00987)
    'e20_var_outport': "module test(output var a, input b);\n  always @* a = b;\nendmodule\n",
    'e21_var_inport': "module test(input var a, output b);\n  assign b = a;\nendmodule\n",
    'e22_var_logic_outport': "module test(output var logic a, input b);\n  always @* a = b;\nendmodule\n",
    'e23_var_vec_outport': "module test(output var [1:0] a, input [1:0] b);\n  always @* a = b;\nendmodule\n",
    'e24_var_body': "module test(input b, output c);\n  var v;\n  always @* v = b;\n  assign c = v;\nendmodule\n",
    'e25_var_outport_comb': "module test(output var a, input b);\n  always_comb a = b;\nendmodule\n",
    # other keywords of SystemVerilog in a module
    'e30_bit_body': "module top(input a, output b);\n  bit x;\n  assign x = a;\n  assign b = x;\nendmodule\n",
    'e31_int_body': "module top(input a, output b);\n  int x;\n  assign x = a;\n  assign b = x[0];\nendmodule\n",
    'e32_byte_body': "module top(input a, output b);\n  byte x;\n  assign x = a;\n  assign b = x[0];\nendmodule\n",
    'e33_logic_body_ansi': "module top(input a, output b);\n  logic x;\n  assign x = a;\n  assign b = x;\nendmodule\n",
    'e34_logic_port': "module top(input logic a, output logic b);\n  assign b = a;\nendmodule\n",
    'e35_always_ff': "module top(input c, input d, output reg q);\n  always_ff @(posedge c) q <= d;\nendmodule\n",
    'e36_always_comb': "module top(input d, output reg q);\n  always_comb q = d;\nendmodule\n",
    'e37_typedef': "module top(input [1:0] a, output [1:0] b);\n  typedef logic [1:0] t;\n  t x;\n  assign x = a;\n  assign b = x;\nendmodule\n",
    'e38_enum': "module top(output [1:0] b);\n  enum logic [1:0] {A, B} e;\n  assign b = e;\nendmodule\n",
    'e39_struct': "module top(output [1:0] b);\n  struct packed { logic p; logic q; } s;\n  assign b = s;\nendmodule\n",
    'e40_unique': "module top(input [1:0] a, output reg b);\n  always @* unique case (a) 2'd0: b = 1'b0; default: b = 1'b1; endcase\nendmodule\n",
    'e41_incr': "module top(input c);\n  integer i;\n  always @(posedge c) i++;\nendmodule\n",
    'e42_inside': "module top(input [1:0] a, output b);\n  assign b = a inside {2'd1, 2'd2};\nendmodule\n",
    'e43_pattern': "module top(output [1:0] b);\n  assign b = '{1'b0, 1'b1};\nendmodule\n",
    'e44_package': "package p;\n  parameter P = 1;\nendpackage\nmodule top(output b);\n  import p::*;\n  assign b = P;\nendmodule\n",
    'e45_string': "module top;\n  string s;\nendmodule\n",
}
os.makedirs(out, exist_ok=True)
for n, src in cells.items():
    for ext in ('v', 'sv'):
        d = os.path.join(out, f'{n}_{ext}')
        f = os.path.join(d, f'dut.{ext}')
        if os.path.exists(f):
            continue
        os.makedirs(d, exist_ok=True)
        with open(f, 'w') as fh:
            fh.write(src)
print(len(cells), 'pairs')
