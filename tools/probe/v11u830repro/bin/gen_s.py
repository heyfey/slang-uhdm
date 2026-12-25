#!/usr/bin/env python3
# gen_s.py OUTDIR: the verifier's held-out site grid (S) and index-axis grid (I).
import os, sys
out = sys.argv[1]
IFC = """interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  localparam int A [0:1] = '{1, 2};
  r_t q [0:3];
  logic [7:0] v;
  logic [3:0] m [0:3][0:1];
endinterface
"""
def ifcell(body, ports="ifc p, input logic a, input logic [1:0] sel, output logic [3:0] o", extra_top="", top_conn=".p(i), .a(a), .sel(sel), .o(o)", pre=""):
    return pre + IFC + f"""
module sub #(parameter int P = 1) ({ports});
  localparam int K = 2;
{body}
endmodule

module top (input logic a, input logic [1:0] sel, output logic [3:0] o);
  ifc i ();
{extra_top}  sub u ({top_conn});
endmodule
"""
cells = {}
# ---- S: sites (same padded index p.q[0   ].n, the place varies)
cells['S/s01_ca_rhs'] = ifcell("  assign o = p.q[0   ].n;")
cells['S/s02_ca_lhs'] = ifcell("  assign p.q[0   ].n = a;\n  assign o = 0;")
cells['S/s03_pa_rhs'] = ifcell("  always_comb o = p.q[0   ].n;")
cells['S/s04_pa_lhs'] = ifcell("  always_comb p.q[0   ].n = a;\n  assign o = 0;")
cells['S/s05_evctl'] = ifcell("  logic x;\n  always @(p.q[0   ].n) x = a;\n  assign o = x;")
cells['S/s06_caseitem'] = ifcell("  always_comb begin\n    case (a)\n      p.q[0   ].n: o = 1;\n      default: o = 0;\n    endcase\n  end")
cells['S/s07_fcall'] = ifcell("  function automatic logic f(logic x); return ~x; endfunction\n  assign o = f(p.q[0   ].n);")
cells['S/s08_scall'] = ifcell("  assign o = $countones(p.q[0   ].s);")
cells['S/s09_binop'] = ifcell("  assign o = p.q[0   ].n & a;")
cells['S/s10_concat'] = ifcell("  assign o = {3'b0, p.q[0   ].n};")
cells['S/s11_ifcond'] = ifcell("  always_comb if (p.q[0   ].n) o = 1; else o = 0;")
cells['S/s12_ternary'] = ifcell("  assign o = a ? p.q[0   ].n : 1'b0;")
cells['S/s13_conn'] = """module leaf (input logic x, output logic [3:0] y);
  assign y = {3'b0, x};
endmodule
""" + ifcell("  leaf l (.x(p.q[0   ].n), .y(o));")
cells['S/s14_genfor'] = ifcell("  for (genvar g = 0; g < 2; g++) begin : gg\n    logic w;\n    assign w = p.q[0   ].n;\n  end\n  assign o = gg[1].w;")
cells['S/s15_genif'] = ifcell("  if (P == 1) begin : gi\n    assign o = p.q[0   ].n;\n  end")
cells['S/s16_paramidx'] = ifcell("  assign o = p.A[1   ];")
cells['S/s17_bound_param'] = ifcell("  logic [p.A[1   ]:0] w;\n  assign w = '0;\n  assign o = w;")
cells['S/s18_genif_cond'] = ifcell("  if (p.A[1   ] == 2) begin : gi\n    assign o = 1;\n  end else begin : ge\n    assign o = 0;\n  end")
cells['S/s19_assert'] = ifcell("  logic clk;\n  assert property (@(posedge clk) p.q[0   ].n);\n  assign o = 0;")
cells['S/s20_trail_sel'] = ifcell("  assign o = p.q[0   ].s[1   ];")
cells['S/s21_trail_psel'] = ifcell("  assign o = p.q[0   ].s[2   :1];")
cells['S/s22_trail_ipsel'] = ifcell("  assign o = p.q[0   ].s[1 +: 2];")
cells['S/s23_mid_trail_padded'] = ifcell("  assign o = p.q[1].s[ 2 ];")
cells['S/s24_modport_lhs'] = IFC.replace("endinterface", "  modport mp (output q, input v);\nendinterface") + """
module sub (ifc.mp p, input logic a, output logic [3:0] o);
  assign p.q[0   ].n = a;
  assign o = 0;
endmodule

module top (input logic a, output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .a(a), .o(o));
endmodule
"""
# roots other than an interface port
cells['S/r01_inst'] = """typedef struct packed {
  logic n;
  logic [3:0] s;
} r_t;
module m (input logic a);
  r_t q [0:3];
  assign q[0].n = a;
endmodule
module top (input logic a, output logic o);
  m u (.a(a));
  assign o = u.q[0   ].n;
endmodule
"""
cells['S/r02_instarr'] = """module m (input logic a);
  logic q;
  assign q = a;
endmodule
module top (input logic a, output logic o);
  m u [0:1] (.a(a));
  assign o = u[ 1 ].q;
endmodule
"""
cells['S/r03_genscope'] = """module top (input logic a, output logic o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic q;
    assign q = a;
  end
  assign o = g[ 0 ].q;
endmodule
"""
cells['S/r04_struct'] = """typedef struct packed {
  logic b;
  logic [2:0] c;
} e_t;
typedef struct packed {
  e_t [1:0] a;
} s_t;
module top (input s_t s, output logic o);
  assign o = s.a[ 1 ].b;
endmodule
"""
cells['S/r05_pkg'] = """package pk;
  localparam int T [0:1] = '{3, 4};
endpackage
module top (output int o);
  assign o = pk::T[ 0 ];
endmodule
"""
cells['S/r06_ifinst'] = IFC + """
module top (input logic a, output logic o);
  ifc i ();
  assign o = i.q[0   ].n;
endmodule
"""
cells['S/r07_ifarr_port'] = IFC + """
module sub (ifc p [0:1], output logic o);
  assign o = p[ 1 ].q[0].n;
endmodule
module top (output logic o);
  ifc i [0:1] ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['S/r08_ifarr_port_mem'] = IFC + """
module sub (ifc p [0:1], output logic o);
  assign o = p[1].q[0   ].n;
endmodule
module top (output logic o);
  ifc i [0:1] ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['S/r09_generic'] = IFC + """
module sub (interface p, output logic o);
  assign o = p.q[0   ].n;
endmodule
module top (output logic o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['S/r10_nested_ifc'] = """interface inner;
  logic [3:0] q [0:3];
endinterface
interface outer;
  inner x ();
endinterface
module sub (outer p, output logic [3:0] o);
  assign o = p.x.q[1   ];
endmodule
module top (output logic [3:0] o);
  outer i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['S/r11_inst_mid'] = """module m (input logic a);
  logic [3:0] q [0:3];
  logic [3:0] r;
  assign r = q[1];
endmodule
module top (input logic a, output logic [3:0] o);
  m u (.a(a));
  assign o = u.q[1   ];
endmodule
"""
cells['S/r12_genscope_mid'] = """module top (input logic a, output logic o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [1:0] q [0:1];
    assign q[0] = {a, a};
  end
  assign o = g[0].q[0   ][1];
endmodule
"""
# ---- I: index axes (p.q[<idx>].n, cont assign; and a few in a gen-for)
idx = {
 'i01_pad': '0   ', 'i02_comment': '0 /* c */', 'i03_us': "8'h0_1", 'i04_sized': "2'd1",
 'i05_signed': "2'sd1", 'i06_param': 'P', 'i07_lp': 'K', 'i08_ifclp': 'p.D',
 'i09_plus': 'K - 1', 'i10_minus': 'P+1', 'i11_tern': 'P ? 1 : 0', 'i12_call': '$clog2(4)',
 'i13_paren': '(1)', 'i14_lpad': '  2', 'i15_tab': '1\t', 'i16_dec': "'d2",
 'i17_unsized_b': "'b1", 'i18_hex': "'h3", 'i19_neg': '-1 + 2', 'i20_cast': 'int\'(1)',
 'i21_bits': '$bits(p.v) - 7', 'i22_ufunc': 'f(1)',
}
for k, v in idx.items():
    body = "  function automatic int f(int x); return x; endfunction\n  assign o = p.q[" + v + "].n;"
    cells['I/' + k] = ifcell(body)
cells['I/i30_genvar'] = ifcell("  for (genvar g = 0; g < 2; g++) begin : gg\n    logic w;\n    assign w = p.q[g ].n;\n  end\n  assign o = gg[1].w;")
cells['I/i31_genvar_op'] = ifcell("  for (genvar g = 0; g < 2; g++) begin : gg\n    logic w;\n    assign w = p.q[g+1].n;\n  end\n  assign o = gg[1].w;")
cells['I/i32_loopvar'] = ifcell("  always_comb begin\n    o = 0;\n    for (int j = 0; j < 2; j++) o[j] = p.q[j + 1].n;\n  end")
cells['I/i33_psel_pad'] = ifcell("  assign o = p.m[1   ][0][3 : 0];")
cells['I/i34_ipsel'] = ifcell("  assign o = p.v[K +: 4];")
cells['I/i35_twodim'] = ifcell("  assign o = p.m[1 ][ 0];")
cells['I/i36_twodim_mem'] = ifcell("  assign o = p.q[1 ].s[ 2 +: 2];")
cells['I/i37_var_sel'] = ifcell("  assign o = p.q[sel].n;")
cells['I/i38_var_sel_pad'] = ifcell("  assign o = p.q[ sel ].n;")
cells['I/i39_var_sel_op'] = ifcell("  assign o = p.q[sel + 1].n;")
cells['I/i40_pad_genfor_3'] = ifcell("  for (genvar g = 0; g < 3; g++) begin : gg\n    logic w;\n    assign w = p.q[1   ].n;\n  end\n  assign o = gg[1].w;")
cells['I/i41_unsized_genfor'] = ifcell("  for (genvar g = 0; g < 3; g++) begin : gg\n    logic w;\n    assign w = p.q['d1].n;\n  end\n  assign o = gg[1].w;")
cells['I/i42_inst_in_gen'] = IFC + """
module sub (ifc p, output logic o);
  assign o = p.q[2'd1].n;
endmodule
module top (output logic [2:0] o);
  ifc i ();
  for (genvar g = 0; g < 3; g++) begin : gg
    sub u (.p(i), .o(o[g]));
  end
endmodule
"""
cells['I/i43_assoc_str'] = """interface ifc;
  int t [string];
endinterface
module sub (ifc p, output int o);
  always_comb o = p.t["a b"];
endmodule
module top (output int o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['I/i44_enum_idx'] = """typedef enum logic [1:0] {E0, E1, E2} e_t;
interface ifc;
  logic [3:0] q [0:3];
endinterface
module sub (ifc p, output logic [3:0] o);
  assign o = p.q[E1 ];
endmodule
module top (output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['I/i45_packed_after_unpacked'] = """interface ifc;
  logic [1:0][3:0] q [0:3];
endinterface
module sub (ifc p, output logic [3:0] o);
  assign o = p.q[2 ][1 ];
endmodule
module top (output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['I/i46_net_member'] = """interface ifc;
  wire [3:0] q [0:3];
endinterface
module sub (ifc p, output logic o);
  assign o = p.q[1   ][2];
endmodule
module top (output logic o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
cells['I/i47_nested_struct'] = """interface ifc;
  typedef struct packed { logic [1:0] c; } in_t;
  typedef struct packed { in_t [1:0] b; } r_t;
  r_t q [0:3];
endinterface
module sub (ifc p, output logic [1:0] o);
  assign o = p.q[1   ].b[1 ].c;
endmodule
module top (output logic [1:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
"""
for k, t in cells.items():
    d = os.path.join(out, k)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(t)
print(len(cells))
