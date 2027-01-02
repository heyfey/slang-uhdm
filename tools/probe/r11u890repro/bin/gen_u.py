#!/usr/bin/env python3
# gen_u.py <out dir>: the U grid of pass 890 (a typedef used at a port of a
# SUBMODULE): where the typedef is declared x its type x where it is used.
# Writes <out dir>/<cell>/dut.sv for every cell that does not exist yet.
import os, sys
out = sys.argv[1]
TYPES = {
    'vec': 'logic [3:0]',
    'svec': 'logic signed [3:0]',
    'bvec': 'bit [3:0]',
    'int': 'int',
    'enum': 'enum logic [1:0] {A, B}',
    'pstr': 'struct packed { logic [1:0] a; logic b; }',
    'arr2': 'logic [1:0][3:0]',
    'wvec': 'logic [7:0]',
}
cells = {}
def unit(ty, body):
    return f"typedef {TYPES[ty]} t_t;\n" + body
def pkgw(ty, body):
    return f"package p;\n  typedef {TYPES[ty]} t_t;\nendpackage\nimport p::*;\n" + body
SUBPORT = """module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
"""
TOPPORT = """module t(input t_t x, output o);
  assign o = x[0];
endmodule
"""
for ty in TYPES:
    if ty in ('int', 'enum', 'pstr'):
        sp = SUBPORT.replace('x[0]', '^x')
        tp = TOPPORT.replace('x[0]', '^x')
    else:
        sp, tp = SUBPORT, TOPPORT
    cells[f'a_{ty}_subport'] = unit(ty, sp)
    cells[f'a_{ty}_topport'] = unit(ty, tp)
# uses of a $unit vector typedef in a submodule
cells['b_subnet'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.a(a), .o(o));
endmodule
module s(input [3:0] a, output o);
  wire t_t x = a;
  assign o = x[0];
endmodule
""")
cells['b_subvar'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.a(a), .o(o));
endmodule
module s(input [3:0] a, output o);
  t_t x;
  assign x = a;
  assign o = x[0];
endmodule
""")
cells['b_suboutport'] = unit('vec', """module t(input [3:0] a, output [3:0] o);
  s u(.a(a), .y(o));
endmodule
module s(input [3:0] a, output t_t y);
  assign y = a;
endmodule
""")
cells['b_subvarport'] = unit('vec', """module t(input [3:0] a, output [3:0] o);
  s u(.a(a), .y(o));
endmodule
module s(input [3:0] a, output var t_t y);
  assign y = a;
endmodule
""")
cells['b_twoinst'] = unit('vec', """module t(input [3:0] a, output o1, o2);
  s u1(.x(a), .o(o1));
  s u2(.x(a), .o(o2));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
""")
cells['b_twolevel'] = unit('vec', """module t(input [3:0] a, output o);
  m u(.a(a), .o(o));
endmodule
module m(input [3:0] a, output o);
  s v(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
""")
cells['b_gen'] = unit('vec', """module t(input [3:0] a, output o);
  if (1) begin : g
    s u(.x(a), .o(o));
  end
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
""")
cells['b_twoports'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.x(a), .y(a), .o(o));
endmodule
module s(input t_t x, input t_t y, output o);
  assign o = x[0] ^ y[0];
endmodule
""")
cells['b_onedecl'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.x(a), .y(a), .o(o));
endmodule
module s(input t_t x, y, output o);
  assign o = x[0] ^ y[0];
endmodule
""")
cells['b_nonansi'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(x, o);
  input t_t x;
  output o;
  assign o = x[0];
endmodule
""")
cells['b_alias'] = """typedef logic [3:0] b_t;
typedef b_t t_t;
""" + SUBPORT
cells['b_unused_sub'] = unit('vec', """module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input [3:0] x, output o);
  assign o = x[0];
endmodule
""")
cells['b_topandsub'] = unit('vec', """module t(input t_t a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
""")
cells['b_uninst'] = unit('vec', """module t(input [3:0] a, output o);
  assign o = a[0];
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
""")
# package typedefs at a submodule port (controls)
cells['c_pkgwild_subport'] = pkgw('vec', SUBPORT)
cells['c_pkgqual_subport'] = "package p;\n  typedef logic [3:0] t_t;\nendpackage\n" + SUBPORT.replace('input t_t x', 'input p::t_t x')
cells['c_pkgwild_svec'] = pkgw('svec', SUBPORT)
cells['c_modlocal_subport'] = """module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s #(parameter type T = logic [3:0]) (input T x, output o);
  assign o = x[0];
endmodule
"""
# the signedness of a net typed by a signed typedef
cells['s_inline_topport'] = """module t(input logic signed [3:0] x, output o);
  assign o = x[0];
endmodule
"""
cells['s_inline_subport'] = """module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input logic signed [3:0] x, output o);
  assign o = x[0];
endmodule
"""
cells['s_unit_bodynet'] = unit('svec', """module t(input [3:0] a, output o);
  wire t_t x = a;
  assign o = x[0];
endmodule
""")
cells['s_unit_bodyvar'] = unit('svec', """module t(input [3:0] a, output o);
  t_t x;
  assign x = a;
  assign o = x[0];
endmodule
""")
cells['s_unit_outport'] = unit('svec', """module t(input [3:0] a, output t_t y);
  assign y = a;
endmodule
""")
cells['s_unit_varport'] = unit('svec', """module t(input [3:0] a, output var t_t y);
  assign y = a;
endmodule
""")
cells['s_inline_bodynet'] = """module t(input [3:0] a, output o);
  wire logic signed [3:0] x = a;
  assign o = x[0];
endmodule
"""
cells['s_mod_bodynet'] = """module t(input [3:0] a, output o);
  typedef logic signed [3:0] t_t;
  wire t_t x = a;
  assign o = x[0];
endmodule
"""
cells['s_pkg_bodynet'] = pkgw('svec', """module t(input [3:0] a, output o);
  wire t_t x = a;
  assign o = x[0];
endmodule
""")
cells['s_int_topport'] = unit('int', """module t(input t_t x, output o);
  assign o = x[0];
endmodule
""")
cells['s_unit_plainnet'] = unit('svec', """module t(input [3:0] a, output o);
  wire t_t x;
  assign x = a;
  assign o = x[0];
endmodule
""")
cells['c_iface_port'] = unit('vec', """module t(input [3:0] a, output o);
  i u(.x(a));
  assign o = a[0];
endmodule
interface i(input t_t x);
endinterface
""")
os.makedirs(out, exist_ok=True)
for n, src in cells.items():
    d = os.path.join(out, n)
    if os.path.exists(os.path.join(d, 'dut.sv')):
        continue
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
print(len(cells), 'cells')
