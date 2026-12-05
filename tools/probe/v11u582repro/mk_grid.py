import os, sys
G = sys.argv[1]
cells = {}
def c(name, src): cells[name] = src.strip() + "\n"
# ---- L1: literal forms, real localparam read at a 32-bit assign
def lit(name, ty, val, w=32):
    c(name, f"module top (output logic [{w-1}:0] q);\n  localparam {ty} P = {val};\n  assign q = P;\nendmodule")
for n, v in [("a01_lit_2e0","2e0"),("a02_lit_20em1","20e-1"),("a03_lit_us","2_0.0"),("a04_lit_zero","0.0"),
             ("a05_lit_1e3","1e3"),("a06_lit_1e18","1.0e18"),("a07_lit_1e19","1e19"),("a08_lit_2p32","4294967296.0"),
             ("a09_lit_2p32p1","4294967297.0"),("a10_lit_2p53","9007199254740992.0"),("a11_lit_2p63","9223372036854775808.0"),
             ("a12_lit_2p64","18446744073709551616.0"),("a13_lit_paren","(2.0)"),("a14_lit_neg","-2.0"),("a15_lit_negzero","-0.0"),
             ("a16_rcast","real'(2)"),("a17_itor","$itor(2)"),("a18_intlit","2"),("a19_frac","2.25"),("a20_lit_big_frac","1.5e3")]:
    lit(n, "real", v)
# unread variants (no assign)
def unread(name, ty, val, kw="localparam"):
    c(name, f"module top (output logic [31:0] q);\n  {kw} {ty} P = {val};\n  assign q = 0;\nendmodule")
for n, ty, v in [("b01_shortreal","shortreal","3.0"),("b02_realtime","realtime","3.0"),("b03_time","time","3.0"),
                 ("b04_integer","integer","3.0"),("b05_logic_s8","logic signed [7:0]","3.0"),("b06_bit4","bit [3:0]","19.0"),
                 ("b07_untyped","","3.0"),("b08_real","real","3.0"),("b09_int_neg","int","-3.0"),("b10_logic16_big","logic [15:0]","70000.0"),
                 ("b11_shortreal_big","shortreal","1.0e10"),("b12_real_2p32","real","4294967296.0"),("b13_realtime_2p40","realtime","1099511627776.0"),
                 ("b14_longint_big","longint","1.0e12"),("b15_int_frac","int","3.5")]:
    unread(n, ty, v)
c("b16_typedef_real", "typedef real rt_t;\nmodule top (output logic [31:0] q);\n  localparam rt_t P = 3.0;\n  assign q = P;\nendmodule")
c("b17_typeparam_real", "module top #(parameter type T = real) (output logic [31:0] q);\n  localparam T P = 3.0;\n  assign q = P;\nendmodule")
c("b18_parameter_body", "module top (output logic [31:0] q);\n  parameter real P = 3.0;\n  assign q = P;\nendmodule")
c("b19_header_param", "module top #(parameter real P = 3.0) (output logic [31:0] q);\n  assign q = P;\nendmodule")
c("b20_unit_param", "parameter real U = 3.0;\nmodule top (output logic [31:0] q);\n  assign q = U;\nendmodule")
c("b21_class_param", "class C #(parameter real P = 3.0);\n  real x = P;\nendclass\nmodule top (output logic [31:0] q);\n  C #() c;\n  assign q = 1;\nendmodule")
c("b22_param_from_param", "module top (output logic [31:0] q);\n  localparam real A = 3.0;\n  localparam real P = A;\n  assign q = P;\nendmodule")
c("b23_int_from_real_param", "module top (output logic [31:0] q);\n  localparam int P = 3.0;\n  assign q = P;\nendmodule")
c("b24_program", "program top (output logic [31:0] q);\n  localparam real P = 3.0;\n  assign q = P;\nendprogram")
c("b25_interface", "interface ifc;\n  localparam real P = 3.0;\n  logic [31:0] q;\n  assign q = P;\nendinterface\nmodule top;\n  ifc i();\nendmodule")
c("b26_genscope", "module top (output logic [31:0] q);\n  if (1) begin : g\n    localparam real P = 3.0;\n    assign q = P;\n  end\nendmodule")
c("b27_pkg_import", "package pk;\n  localparam real P = 3.0;\nendpackage\nmodule top import pk::*; (output logic [31:0] q);\n  assign q = P;\nendmodule")
c("b28_pkg_scoped", "package pk;\n  localparam real P = 3.0;\nendpackage\nmodule top (output logic [31:0] q);\n  assign q = pk::P;\nendmodule")
c("b29_child_unov", "module ch (output logic [31:0] q);\n  localparam real P = 3.0;\n  assign q = P;\nendmodule\nmodule top (output logic [31:0] q);\n  ch u(.q(q));\nendmodule")
c("b30_realtime_read", "module top (output logic [31:0] q);\n  localparam realtime P = 3.0;\n  assign q = P;\nendmodule")
c("b31_shortreal_read", "module top (output logic [31:0] q);\n  localparam shortreal P = 3.0;\n  assign q = P;\nendmodule")
# ---- L2 overrides
CH = "module ch #(parameter real R = 1.5) (output logic [31:0] q);\n  assign q = R;\nendmodule\n"
CHU = "module ch #(parameter R = 1) (output logic [31:0] q);\n  assign q = R;\nendmodule\n"
c("o11_pos", CH + "module top (output logic [31:0] q);\n  ch #(4.0) u(.q(q));\nendmodule")
c("o12_pos_frac", CH + "module top (output logic [31:0] q);\n  ch #(4.75) u(.q(q));\nendmodule")
c("o13_defparam", CH + "module top (output logic [31:0] q);\n  ch u(.q(q));\n  defparam u.R = 4.0;\nendmodule")
c("o14_defparam_frac", CH + "module top (output logic [31:0] q);\n  ch u(.q(q));\n  defparam u.R = 4.75;\nendmodule")
c("o15_two_level", CH + "module mid #(parameter real M = 2.5) (output logic [31:0] q);\n  ch #(.R(M)) u(.q(q));\nendmodule\nmodule top (output logic [31:0] q);\n  mid #(.M(6.0)) m(.q(q));\nendmodule")
c("o16_from_parent_param", CH + "module top (output logic [31:0] q);\n  localparam real A = 4.0;\n  ch #(.R(A)) u(.q(q));\nendmodule")
c("o17_from_expr", CH + "module top (output logic [31:0] q);\n  ch #(.R(1.5 + 2.5)) u(.q(q));\nendmodule")
c("o18_untyped_int_to_real", CHU + "module top (output logic [31:0] q);\n  ch #(.R(4.0)) u(.q(q));\nendmodule")
c("o19_untyped_int_to_frac", CHU + "module top (output logic [31:0] q);\n  ch #(.R(4.5)) u(.q(q));\nendmodule")
c("o20_real_to_int", CH + "module top (output logic [31:0] q);\n  ch #(.R(4)) u(.q(q));\nendmodule")
c("o21_genloop", CH + "module top (output logic [63:0] q);\n  for (genvar i = 0; i < 2; i++) begin : g\n    ch #(.R(i + 3.0)) u(.q(q[32*i +: 32]));\n  end\nendmodule")
c("o22_inst_array", CH + "module top (output logic [63:0] q);\n  ch #(.R(5.0)) u[1:0] (.q(q));\nendmodule")
c("o23_shortreal_ov", "module ch #(parameter shortreal R = 1.5) (output logic [31:0] q);\n  assign q = R;\nendmodule\nmodule top (output logic [31:0] q);\n  ch #(.R(4.0)) u(.q(q));\nendmodule")
c("o24_int_typed_ov_real", "module ch #(parameter int R = 1) (output logic [31:0] q);\n  assign q = R;\nendmodule\nmodule top (output logic [31:0] q);\n  ch #(.R(4.0)) u(.q(q));\nendmodule")
c("o25_ov_neg_frac", CH + "module top (output logic [31:0] q);\n  ch #(.R(-4.5)) u(.q(q));\nendmodule")
c("o26_ov_2p32", CH + "module top (output logic [31:0] q);\n  ch #(.R(4294967296.0)) u(.q(q));\nendmodule")
c("o27_ov_zero", CH + "module top (output logic [31:0] q);\n  ch #(.R(0.0)) u(.q(q));\nendmodule")
c("o28_ov_frac_unread_realtime", "module ch #(parameter realtime R = 1.5) (output logic [31:0] q);\n  assign q = 0;\nendmodule\nmodule top (output logic [31:0] q);\n  ch #(.R(4.25)) u(.q(q));\nendmodule")
c("o29_ov_frac_to_real_lhs", "module ch #(parameter real R = 1.5) (output real q);\n  assign q = R;\nendmodule\nmodule top (output real q);\n  ch #(.R(4.25)) u(.q(q));\nendmodule")
c("o30_ov_typeparam", "module ch #(parameter type T = real, parameter T R = 1.5) (output logic [31:0] q);\n  assign q = R;\nendmodule\nmodule top (output logic [31:0] q);\n  ch #(.R(4.0)) u(.q(q));\nendmodule")
# ---- L3 read sites (whole real param 3.0 and fractional 3.5 twins)
def rd(name, body, val="3.0", hdr="output logic [31:0] q"):
    c(name, f"module top ({hdr});\n  localparam real P = {val};\n{body}\nendmodule")
for v, sfx in [("3.0","w"),("3.5","f")]:
    rd(f"r01{sfx}_nda", "  wire [7:0] n = P;\n  assign q = n;", v)
    rd(f"r02{sfx}_varinit", "  logic [7:0] n = P;\n  assign q = n;", v)
    rd(f"r03{sfx}_proc", "  always_comb q = P;", v)
    rd(f"r04{sfx}_operand", "  assign q = P + 1;", v)
    rd(f"r05{sfx}_sel_lhs", "  assign q[7:0] = P;", v)
    rd(f"r06{sfx}_concat_lhs", "  logic [3:0] a, b;\n  assign {a, b} = P;\n  assign q = {a, b};", v)
    rd(f"r07{sfx}_real_lhs", "  real r;\n  assign r = P;\n  assign q = 0;", v)
    rd(f"r08{sfx}_struct_lhs", "  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;\n  s_t s;\n  assign s.a = P;\n  assign s.b = 0;\n  assign q = s;", v)
    rd(f"r09{sfx}_two_reads", "  logic [7:0] a;\n  assign a = P;\n  assign q = P;", v)
    rd(f"r10{sfx}_portconn", "  sub u(.i(P), .o(q));", v)
    rd(f"r11{sfx}_signed_lhs", "  logic signed [7:0] a;\n  assign a = P;\n  assign q = a;", v)
    rd(f"r12{sfx}_int_lhs", "  int a;\n  assign a = P;\n  assign q = a;", v)
    rd(f"r13{sfx}_bit4_lhs", "  bit [3:0] a;\n  assign a = P;\n  assign q = a;", v)
    rd(f"r14{sfx}_genscope_read", "  if (1) begin : g\n    assign q = P;\n  end", v)
    rd(f"r15{sfx}_paren", "  assign q = (P);", v)
    rd(f"r16{sfx}_cast", "  assign q = int'(P);", v)
    rd(f"r17{sfx}_shortreal_lhs", "  shortreal a;\n  assign a = P;\n  assign q = 0;", v)
    rd(f"r18{sfx}_unpacked_elem_lhs", "  logic [7:0] a [2];\n  assign a[0] = P;\n  assign a[1] = 0;\n  assign q = a[0];", v)
    rd(f"r19{sfx}_neg_param", "  assign q = P;", "-" + v)  # unary minus: operation
for k in list(cells):
    if "_portconn" in k:
        cells[k] = cells[k] + "module sub (input logic [7:0] i, output logic [31:0] o);\n  assign o = i;\nendmodule\n"
for k, s in cells.items():
    os.makedirs(os.path.join(G, k), exist_ok=True)
    open(os.path.join(G, k, "dut.sv"), "w").write(s)
print(len(cells))
