import os, sys
root = sys.argv[1]
def w(grid, name, text):
    d = os.path.join(root, grid, name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(text.lstrip())

PK = """
package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage
"""
def mod(hdr, body, ow=12):
    return PK + f"""
module dut #({hdr}) (input logic s, output logic [{ow-1}:0] o);
  typedef struct packed {{ logic [11:0] lo; logic [11:0] hi; }} pr_t;
{body}
  assign o = s ? Q.lo : Q.hi;
endmodule
"""
H = "parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}"
G = 'G'
w(G,'g01_base', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g02_opparam', mod(H, "  localparam int unsigned K = 9;\n  localparam pr_t Q = '{lo: Cf.Wd'(K), hi: Cf.Wd'(7)};"))
w(G,'g03_opneg', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'(-1), hi: Cf.Wd'(7)};"))
w(G,'g04_opfill', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'('1), hi: Cf.Wd'(7)};"))
w(G,'g05_opexpr', mod(H, "  localparam int unsigned K = 9;\n  localparam pr_t Q = '{lo: Cf.Wd'(K + 3), hi: Cf.Wd'(7)};"))
w(G,'g06_opsigned', mod(H, "  localparam int K = -3;\n  localparam pr_t Q = '{lo: Cf.Wd'(K), hi: Cf.Wd'(7)};"))
w(G,'g07_opwide', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'(20'hFFFFF), hi: Cf.Wd'(7)};"))
w(G,'g08_ternary', mod("parameter bit Sel = 1, parameter conf_pkg::conf_t Cf = Sel ? conf_pkg::Dflt : conf_pkg::Alt",
                       "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g09_concat', mod("parameter conf_pkg::conf_t Cf = {32'd12, 32'd8}", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g10_castpat', mod("parameter conf_pkg::conf_t Cf = conf_pkg::conf_t'{Wd: 32'd12, Dp: 32'd8}", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g11_viaparam', mod("parameter conf_pkg::conf_t Base = '{Wd: 32'd12, Dp: 32'd8}", "  localparam conf_pkg::conf_t Cf = Base;\n  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g12_bodylp', mod("parameter int Unused = 0", "  localparam conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8};\n  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g13_dpmember', mod(H.replace("32'd8","32'd12"), "  localparam pr_t Q = '{lo: Cf.Dp'(5), hi: Cf.Dp'(7)};"))
w(G,'g14_parenwidth', mod(H, "  localparam pr_t Q = '{lo: (Cf.Wd)'(5), hi: (Cf.Wd)'(7)};"))
w(G,'g15_exprwidth', mod(H, "  localparam pr_t Q = '{lo: (Cf.Wd+0)'(5), hi: (Cf.Wd+0)'(7)};"))
w(G,'g16_onemember', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: 12'd7};"))
w(G,'g17_hdrparam', mod(H + ", parameter logic [23:0] Z = 0", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g18_default', mod("parameter conf_pkg::conf_t Cf = '{default: 32'd12}", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g19_pkgdflt', mod("parameter conf_pkg::conf_t Cf = conf_pkg::Alt", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g20_w1', mod("parameter conf_pkg::conf_t Cf = '{Wd: 32'd1, Dp: 32'd8}", "  localparam pr_t Q = '{lo: Cf.Wd'(3), hi: Cf.Wd'(2)};"))
w(G,'g21_defaultkey_member', mod(H, "  localparam pr_t Q = '{default: Cf.Wd'(5)};"))
w(G,'g22_positional_member', mod(H, "  localparam pr_t Q = '{Cf.Wd'(5), Cf.Wd'(7)};"))
w(G,'g23_shiftmix', mod(H, "  localparam pr_t Q = '{lo: Cf.Wd'(5) + 12'd1, hi: Cf.Wd'(7) & 12'hF0F};"))
# nested struct pattern
w(G,'g24_nested', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  typedef struct packed { pr_t in; logic [3:0] tag; } wr_t;
  localparam wr_t Q = '{in: '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)}, tag: 4'd3};
  assign o = s ? Q.in.lo : Q.in.hi;
endmodule
""")
# nested struct width member
w(G,'g25_nestwidth', """
package conf_pkg;
  typedef struct packed { int unsigned Wd; } sub_t;
  typedef struct packed { sub_t Sb; int unsigned Dp; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Sb: '{Wd: 32'd12}, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Sb.Wd'(5), hi: Cf.Sb.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
""")
# two instances, overrides by package param name
w(G,'g26_twoinst', PK + """
module chld #(parameter conf_pkg::conf_t Cf = conf_pkg::Dflt) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
module dut (input logic s, output logic [11:0] o1, o2);
  chld u1 (.s(s), .o(o1));
  chld u2 (.s(s), .o(o2));
endmodule
""")
w(G,'g27_overridebyparam', PK + """
module chld #(parameter conf_pkg::conf_t Cf = conf_pkg::Dflt) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
module dut (input logic s, output logic [11:0] o1);
  localparam conf_pkg::conf_t Mine = '{Wd: 32'd10, Dp: 32'd2};
  chld #(.Cf(Mine)) u1 (.s(s), .o(o1));
endmodule
""")
w(G,'g28_interface', PK + """
interface ifc #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8});
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  logic [11:0] v;
  assign v = Q.lo;
endinterface
module dut (output logic [11:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
""")
w(G,'g29_genblk_typedef', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  if (1) begin : gb
    localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
    assign o = s ? Q.lo : Q.hi;
  end
endmodule
""")
w(G,'g30_arraypat', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  localparam logic [1:0][11:0] Q = '{Cf.Wd'(5), Cf.Wd'(7)};
  assign o = s ? Q[0] : Q[1];
endmodule
""")
w(G,'g31_signedwidth', """
package conf_pkg;
  typedef struct packed { int Wd; int Dp; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 12, Dp: 8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
""")
w(G,'g32_w64neg', """
package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd64, Dp: 32'd8}) (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] lo; logic [63:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(-1), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
""")
w(G,'g33_unpackedI', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
""")
w(G,'g34_rangebound', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  localparam logic [11:0] L = Cf.Wd'(5);
  logic [Cf.Wd'(3):0] r;
  assign r = '0;
  assign o = s ? L : Cf.Wd'(9);
endmodule
""")
w(G,'g35_funcdflt_ctrl', PK + """
package fp;
  function automatic conf_pkg::conf_t mk(int unsigned w);
    conf_pkg::conf_t r; r.Wd = w; r.Dp = 8; return r;
  endfunction
endpackage
module dut #(parameter conf_pkg::conf_t Cf = fp::mk(12)) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
""")

# ---------- law 2
def emod(member, val, extra=""):
    return f"""
module dut (input logic s, output logic [{member-1}:0] o);
{extra}  typedef struct packed {{ logic [{member-1}:0] x; logic [{member-1}:0] y; }} q_t;
  localparam q_t P = '{{x: {val}, y: {member}'(2)}};
  assign o = s ? P.x : P.y;
endmodule
"""
def pmod(member, val, extra=""):
    return f"""
package qp;
{extra}  typedef struct packed {{ logic [{member-1}:0] x; logic [{member-1}:0] y; }} q_t;
  localparam q_t P = '{{x: {val}, y: {member}'(2)}};
endpackage
module dut (input logic s, output logic [{member-1}:0] o);
  assign o = s ? qp::P.x : qp::P.y;
endmodule
"""
Hh='H'
cells = [
 ('fill64', 64, "64'('1)", ""),
 ('neg64', 64, "64'(-1)", ""),
 ('neg5_64', 64, "64'(-5)", ""),
 ('sh63', 64, "64'(1 << 63)", ""),
 ('kp1', 64, "64'(K + 1)", "  localparam int unsigned K = 41;\n"),
 ('ksigned', 64, "64'(K)", "  localparam int K = -7;\n"),
 ('klong', 64, "64'(K)", "  localparam longint K = -1;\n"),
 ('wideop', 64, "64'(72'hAB_FFFF_FFFF_FFFF_FFFF)", ""),
 ('op65', 64, "64'(65'h1_0000_0000_0000_0005)", ""),
 ('c65m64', 64, "65'(3)", ""),
 ('c63neg', 64, "63'(-1)", ""),
 ('m96c96', 96, "96'(5)", ""),
 ('m96fill', 96, "96'('1)", ""),
 ('m128c64', 128, "64'(-1)", ""),
 ('m128fill', 128, "128'('1)", ""),
 ('nest2', 64, "64'(64'(5))", ""),
 ('hexlit', 64, "64'(64'h8000_0000_0000_0001)", ""),
 ('declit', 64, "64'(18446744073709551615)", ""),
 ('m32c64', 32, "64'(7)", ""),
]
for n,m,v,e in cells:
    w(Hh, 'e_'+n, emod(m,v,e))
    w(Hh, 'p_'+n, pmod(m,v,e))
# signed member
w(Hh,'e_sgnmember', """
module dut (input logic s, output logic signed [63:0] o);
  typedef struct packed { logic signed [63:0] x; logic signed [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(-9), y: 64'(2)};
  assign o = s ? P.x : P.y;
endmodule
""")
w(Hh,'e_hdrparam', """
module dut #(parameter type q_t = struct packed { logic [63:0] x; logic [63:0] y; }, parameter q_t P = '{x: 64'('1), y: 64'(2)}) (input logic s, output logic [63:0] o);
  assign o = s ? P.x : P.y;
endmodule
""")
w(Hh,'e_nested', """
module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  typedef struct packed { q_t a; logic [3:0] t; } w_t;
  localparam w_t P = '{a: '{x: 64'('1), y: 64'(2)}, t: 4'd1};
  assign o = s ? P.a.x : P.a.y;
endmodule
""")
w(Hh,'e_iface', """
interface ifc;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'('1), y: 64'(2)};
  logic [63:0] v;
  assign v = P.x;
endinterface
module dut (output logic [63:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
""")
w(Hh,'e_genblk', """
module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  if (1) begin : gb
    localparam q_t P = '{x: 64'('1), y: 64'(2)};
    assign o = s ? P.x : P.y;
  end
endmodule
""")
w(Hh,'p_import', """
package qp;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(-1), y: 64'(2)};
endpackage
module dut import qp::*; (input logic s, output logic [63:0] o);
  assign o = s ? P.x : P.y;
endmodule
""")
w(Hh,'p_ksigned_pkg', """
package qp;
  localparam int K = -7;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(K), y: 64'(2)};
endpackage
module dut (input logic s, output logic [63:0] o);
  assign o = s ? qp::P.x : qp::P.y;
endmodule
""")
w(G,'g36_replpat', mod("parameter conf_pkg::conf_t Cf = '{2{32'd12}}", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g37_castouter', mod(H, "  localparam pr_t Q = pr_t'{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g38_contassign', PK + """
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  pr_t w;
  assign w = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? w.lo : w.hi;
endmodule
""")
w(G,'g39_instpat', PK + """
module chld #(parameter conf_pkg::conf_t Cf = conf_pkg::Dflt) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
module dut (input logic s, output logic [11:0] o1);
  chld #(.Cf('{Wd: 32'd10, Dp: 32'd2})) u1 (.s(s), .o(o1));
endmodule
""")
w(G,'g40_ternlit', mod("parameter bit Sel = 1, parameter conf_pkg::conf_t Cf = Sel ? '{Wd: 32'd12, Dp: 32'd8} : '{Wd: 32'd10, Dp: 32'd6}",
                       "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g41_plaincast_w1', mod(H, "  localparam pr_t Q = '{lo: 1'(3), hi: 1'(2)};"))
w(G,'g42_replviaparam', mod("parameter conf_pkg::conf_t Base = '{2{32'd12}}", "  localparam conf_pkg::conf_t Cf = Base;\n  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
w(G,'g43_replinner', mod("parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: {2{16'd4}}}", "  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};"))
