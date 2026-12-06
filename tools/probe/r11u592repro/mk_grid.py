#!/usr/bin/env python3
"""mk_grid.py <out dir> — writes the pass-592 grid: one dut.sv per cell under
<out dir>/<grid>/<cell>/.  The axes of a real-typed constant whose size UHDM's
ExprEval::size gives: the TYPE (real, shortreal, realtime, time, int), the
VALUE's form, the PRODUCER, the LISTING."""
import os
import sys

OUT = sys.argv[1]
cells = {}


def c(grid, name, src):
    cells[(grid, name)] = src.strip() + "\n"


M = "module top (output logic [31:0] q);\n{}\nendmodule"
# ---- PV: a parameter's elaborated value (the instance Value, adjustSize to Bits(typespec))
for n, ty, v in [("p01_real_whole", "real", "2.0"), ("p02_shortreal_whole", "shortreal", "2.0"),
                 ("p03_realtime_whole", "realtime", "2.0"), ("p04_real_frac", "real", "2.5"),
                 ("p05_real_neg", "real", "-2.0"), ("p06_real_zero", "real", "0.0"),
                 ("p07_real_exp", "real", "2e0"), ("p08_real_sep", "real", "1_0.0"),
                 ("p09_real_intlit", "real", "2"), ("p10_real_based", "real", "'h3"),
                 ("p11_real_big", "real", "1.0e10"), ("p12_shortreal_big", "shortreal", "1.0e10"),
                 ("p13_int_whole", "int", "2.0"), ("p14_untyped_whole", "", "3.0"),
                 ("p15_real_itor", "real", "$itor(2)"), ("p16_real_cast", "real", "real'(2)"),
                 ("p17_real_add", "real", "1.0 + 1.0"), ("p18_time_whole", "time", "2.0"),
                 ("p19_real_negbig", "real", "-1.0e10"), ("p20_real_2p40", "real", "1099511627776.0"),
                 ("p21_shortreal_neg", "shortreal", "-2.0"), ("p22_realtime_big", "realtime", "1.0e10"),
                 ("p23_real_mul", "real", "2.0 * 3"), ("p24_real_negint", "real", "-2")]:
    c("PV", n, M.format(f"  localparam {ty} R = {v};\n  assign q = 0;"))
for n, ty, v in [("p25_shortreal_intlit", "shortreal", "2"), ("p26_realtime_intlit", "realtime", "2"),
                 ("p27_real_sized8", "real", "8'd2"), ("p28_real_sized40", "real", "40'd2"),
                 ("p29_shortreal_sized8", "shortreal", "8'd2")]:
    c("PV", n, M.format(f"  localparam {ty} R = {v};\n  assign q = 0;"))
CH = "module ch #(parameter {t} R = 1.5) (output logic [31:0] q);\n  assign q = 0;\nendmodule\n"
c("PV", "p30_ov_real", CH.format(t="real") + M.format("  ch #(.R(2.0)) u(.q(q));"))
c("PV", "p31_ov_shortreal", CH.format(t="shortreal") + M.format("  ch #(.R(2.0)) u(.q(q));"))
c("PV", "p32_ov_realtime", CH.format(t="realtime") + M.format("  ch #(.R(2.0)) u(.q(q));"))
c("PV", "p33_ov_real_big", CH.format(t="real") + M.format("  ch #(.R(1.0e10)) u(.q(q));"))
c("PV", "p34_defparam_real", CH.format(t="real") + M.format("  ch u(.q(q));\n  defparam u.R = 2.0;"))
c("PV", "p35_ov_real_intlit", CH.format(t="real") + M.format("  ch #(.R(2)) u(.q(q));"))
c("PV", "p36_ov_real_neg", CH.format(t="real") + M.format("  ch #(.R(-2.0)) u(.q(q));"))
CHU = "module ch #(parameter R = {d}) (output logic [31:0] q);\n  assign q = 0;\nendmodule\n"
c("PV", "p37_ov_untyped_intdefault", CHU.format(d="1") + M.format("  ch #(.R(4.0)) u(.q(q));"))
c("PV", "p38_ov_untyped_realdefault", CHU.format(d="1.5") + M.format("  ch #(.R(4.0)) u(.q(q));"))
c("PV", "p40_genscope", M.format("  if (1) begin : g\n    localparam real R = 2.0;\n  end\n  assign q = 0;"))
c("PV", "p41_pkg_import", "package pk;\n  localparam real R = 2.0;\nendpackage\n" +
  "module top import pk::*; (output logic [31:0] q);\n  localparam real S = R;\n  assign q = 0;\nendmodule")
c("PV", "p42_interface", "interface ifc;\n  localparam real R = 2.0;\nendinterface\n" +
  M.format("  ifc i();\n  assign q = 0;"))
c("PV", "p43_typedef_real", "typedef real rt_t;\n" + M.format("  localparam rt_t R = 2.0;\n  assign q = 0;"))
c("PV", "p44_param_from_param", M.format("  localparam real A = 2.0;\n  localparam real R = A;\n  assign q = 0;"))
c("PV", "p45_class_param", "class C #(parameter real P = 2.0);\n  real x = P;\nendclass\n" +
  M.format("  C #() c;\n  assign q = 0;"))
# ---- CA: a continuous assignment's Rhs adjusted to a real-typed Lhs (caLhsAdjustSize68 and kin)
for n, ty, v in [("c01_real_int", "real", "2"), ("c02_shortreal_int", "shortreal", "2"),
                 ("c03_realtime_int", "realtime", "2"), ("c04_real_based", "real", "'h3"),
                 ("c05_real_whole", "real", "2.0"), ("c06_real_frac", "real", "2.5"),
                 ("c07_real_sized", "real", "8'd3"), ("c08_real_onebit", "real", "1'b1"),
                 ("c09_int_int", "int", "2"), ("c10_time_int", "time", "2"),
                 ("c11_real_neg", "real", "-2"), ("c12_real_cast", "real", "8'(3)"),
                 ("c13_real_unbased", "real", "'1"), ("c14_real_big", "real", "64'hFFFF_FFFF_FFFF")]:
    c("CA", n, M.format(f"  {ty} a;\n  assign a = {v};\n  assign q = 0;"))
c("CA", "c20_gen_real_int", M.format("  if (1) begin : g\n    real a;\n    assign a = 2;\n  end\n  assign q = 0;"))
c("CA", "c21_gen_shortreal_int", M.format("  if (1) begin : g\n    shortreal a;\n    assign a = 2;\n  end\n  assign q = 0;"))
c("CA", "c22_real_param_whole", M.format("  localparam real P = 3.0;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c23_shortreal_param_whole", M.format("  localparam real P = 3.0;\n  shortreal a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c24_real_intparam", M.format("  localparam int P = 3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c25_real_out_port", "module top (output real q);\n  assign q = 2;\nendmodule")
c("CA", "c26_real_genvar_cast", M.format("  real a;\n  if (1) begin : g\n    assign a = 8'(3);\n  end\n  assign q = 0;"))
c("CA", "c27_real_lhs_gen_param", M.format("  if (1) begin : g\n    localparam real P = 3.0;\n    real a;\n    assign a = P;\n  end\n  assign q = 0;"))
# ---- VI: a variable / net initializer, a procedural assignment, a port connection, a function argument
for n, ty, v in [("v01_real_init_int", "real", "2"), ("v02_shortreal_init_int", "shortreal", "2"),
                 ("v03_realtime_init_int", "realtime", "2"), ("v04_real_init_based", "real", "'h3")]:
    c("VI", n, M.format(f"  {ty} a = {v};\n  assign q = 0;"))
c("VI", "v10_real_proc", M.format("  real a;\n  initial a = 2;\n  assign q = 0;"))
c("VI", "v11_real_portconn", "module ch (input real i);\nendmodule\n" + M.format("  ch u(.i(2));\n  assign q = 0;"))
c("VI", "v12_real_funcarg", M.format("  function automatic real f(real x);\n    return x;\n  endfunction\n  real a;\n  assign a = f(2);\n  assign q = 0;"))
c("VI", "v13_real_func_default", M.format("  function automatic real f(real x = 2);\n    return x;\n  endfunction\n  real a;\n  assign a = f();\n  assign q = 0;"))
# ---- PE: a based literal as an element of an unpacked array pattern
for n, ty in [("e01_real", "real"), ("e02_shortreal", "shortreal"), ("e03_realtime", "realtime"), ("e04_time", "time")]:
    c("PE", n, M.format(f"  {ty} m[2] = '{{'h3, 'h4}};\n  assign q = 0;"))
c("PE", "e05_real_class", "class C;\n  real m[2] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
c("PE", "e06_real_class_dyn", "class C;\n  real m[] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
c("PE", "e07_real_dec", M.format("  real m[2] = '{3, 4};\n  assign q = 0;"))
c("PE", "e08_real_whole", M.format("  real m[2] = '{3.0, 4.0};\n  assign q = 0;"))
c("PE", "e09_shortreal_class", "class C;\n  shortreal m[2] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
# ---- ST: an unpacked struct pattern with a real member (the flattened operands' sizes)
for n, mem in [("s01_real_int", "real r; int b;"), ("s02_shortreal_int", "shortreal r; int b;"),
               ("s03_realtime_int", "realtime r; int b;"), ("s04_real_real", "real r; real b;"),
               ("s05_int_int", "int r; int b;")]:
    c("ST", n, M.format(f"  struct {{ {mem} }} s = '{{1.5, 2}};\n  assign q = 0;"))
c("ST", "s09_int3_ints", M.format("  struct { int a; int b; int c; } s = '{1, 2, 3};\n  assign q = 0;"))
c("ST", "s10_byte2_ints", M.format("  struct { byte a; byte b; } s = '{1, 2};\n  assign q = 0;"))
c("ST", "s11_shortreal_int_ints", M.format("  struct { shortreal r; int b; } s = '{1, 2};\n  assign q = 0;"))
c("ST", "s12_real_int_ca_ints", M.format("  typedef struct { real r; int b; } s_t;\n  s_t s;\n  assign s = '{2, 3};\n  assign q = 0;"))
c("ST", "s13_real_int_ca_fill", M.format("  typedef struct { real r; int b; } s_t;\n  s_t s;\n  assign s = '{'1, 2};\n  assign q = 0;"))
c("ST", "s14_int_real_ca_ints", M.format("  typedef struct { int b; real r; } s_t;\n  s_t s;\n  assign s = '{2, 3};\n  assign q = 0;"))
c("ST", "s15_real_int_ca_named", M.format("  typedef struct { real r; int b; } s_t;\n  s_t s;\n  assign s = '{r: 2, b: 3};\n  assign q = 0;"))
c("ST", "s16_shortreal_int_ca_named", M.format("  typedef struct { shortreal r; int b; } s_t;\n  s_t s;\n  assign s = '{r: 2, b: 3};\n  assign q = 0;"))
c("ST", "s17_realtime_int_ca_named", M.format("  typedef struct { realtime r; int b; } s_t;\n  s_t s;\n  assign s = '{r: 2, b: 3};\n  assign q = 0;"))
c("PE", "e10_realtime_class", "class C;\n  realtime m[2] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
c("PE", "e11_time_class", "class C;\n  time m[2] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
c("PE", "e12_int_class", "class C;\n  int m[2] = '{'h3, 'h4};\nendclass\n" + M.format("  initial begin C c; c = new; end\n  assign q = 0;"))
c("PE", "e13_realtime_queue_concat", M.format("  realtime m[$] = {'h3, 'h4};\n  assign q = 0;"))
c("ST", "s06_real_int_ints", M.format("  struct { real r; int b; } s = '{1, 2};\n  assign q = 0;"))
c("ST", "s07_real_int_ca", M.format("  typedef struct { real r; int b; } s_t;\n  s_t s;\n  assign s = '{1.5, 2};\n  assign q = 0;"))
c("ST", "s08_shortreal_int_ca", M.format("  typedef struct { shortreal r; int b; } s_t;\n  s_t s;\n  assign s = '{1.5, 2};\n  assign q = 0;"))
# ---- BT: $bits of a floating type (srlgBitsRootWidth95)
for n, ty in [("b01_real", "real"), ("b02_shortreal", "shortreal"), ("b03_realtime", "realtime"), ("b04_time", "time")]:
    c("BT", n, M.format(f"  localparam int B = $bits({ty});\n  assign q = B;"))
c("BT", "b05_real_var", M.format("  real r;\n  localparam int B = $bits(r);\n  assign q = B;"))
c("BT", "b08_shortreal_var", M.format("  shortreal r;\n  localparam int B = $bits(r);\n  assign q = B;"))
c("CA", "c29_real_byteparam", M.format("  localparam byte P = 3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c30_real_negintparam", M.format("  localparam int P = -3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c31_realtime_intparam", M.format("  localparam int P = 3;\n  realtime a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c32_real_longintparam", M.format("  localparam longint P = 3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c33_shortreal_negintparam", M.format("  localparam int P = -3;\n  shortreal a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c34_real_negbyteparam", M.format("  localparam byte P = -3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c35_real_hexparam", M.format("  localparam logic [7:0] P = 8'h3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c36_realtime_negintparam", M.format("  localparam int P = -3;\n  realtime a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c37_real_binparam", M.format("  localparam logic [7:0] P = 8'b11;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c38_real_octparam", M.format("  localparam logic [7:0] P = 8'o3;\n  real a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c39_shortreal_hexparam", M.format("  localparam logic [7:0] P = 8'h3;\n  shortreal a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c40_real_genvar_whole", M.format("  real a;\n  for (genvar i = 0; i < 1; i++) begin : g\n    assign a = i;\n  end\n  assign q = 0;"))
c("CA", "c41_shortreal_genvar_whole", M.format("  shortreal a;\n  for (genvar i = 0; i < 1; i++) begin : g\n    assign a = i;\n  end\n  assign q = 0;"))
c("CA", "c42_real_genvar_cast8", M.format("  real a;\n  for (genvar i = 0; i < 1; i++) begin : g\n    assign a = 8'(i + 3);\n  end\n  assign q = 0;"))
c("CA", "c43_logic8_genvar_whole", M.format("  logic [7:0] a;\n  for (genvar i = 0; i < 1; i++) begin : g\n    assign a = i;\n  end\n  assign q = 0;"))
c("CA", "c44_logic32_param_whole", M.format("  localparam real P = 3.0;\n  logic [31:0] a;\n  assign a = P;\n  assign q = 0;"))
c("CA", "c45_logic16_genvar_cast", M.format("  logic [15:0] a;\n  if (1) begin : g\n    assign a = 8'(3);\n  end\n  assign q = 0;"))
c("CA", "c28_shortreal_intparam", M.format("  localparam int P = 3;\n  shortreal a;\n  assign a = P;\n  assign q = 0;"))

# PL: the literal form of a float parameter's initializer (added on the
# head that holds pass 591).
PLM = "module dut(output logic [31:0] o);\n  localparam {t} R = {l};\n  assign o = 0;\nendmodule\n"
for t in ("real", "realtime", "shortreal"):
    for tag, l in (("hex4", "4'h5"), ("uhex", "'h5"), ("bin4", "4'b101"), ("oct4", "4'o5"),
                   ("dec4", "4'd5"), ("hex36", "36'h123456789"), ("shex4", "4'sh5"),
                   ("udec", "5")):
        c("PL", f"{t}_{tag}", PLM.format(t=t, l=l))

for (g, n), s in cells.items():
    d = os.path.join(OUT, g, n)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(s)
print(len(cells), 'cells')
