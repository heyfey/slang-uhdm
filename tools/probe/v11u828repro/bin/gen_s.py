#!/usr/bin/env python3
# law 2 boundary grid: where is a member select of H_DEF written
import os, sys
out = sys.argv[1]
PK = """package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  localparam h_t H2_DEF = '{d: 2, h: 1'b1};
%PKX%endpackage
"""
TOP = """module top
  import p::*;
#(
  parameter int unsigned W = 8
)(
  output logic [W-1:0] o
);
%BODY%  assign o = '0;
endmodule
"""
cells = {}
def cell(name, pkx="", body="", pre="", post=""):
    cells[name] = pre + PK.replace("%PKX%", pkx) + TOP.replace("%BODY%", body) + post
cell("s01_none")
cell("s02_body_sel", body="  localparam int unsigned X = H_DEF.d;\n")
cell("s03_pkg_sel_after", pkx="  localparam int unsigned X = H_DEF.d;\n")
cell("s04_pkg_func_sel", pkx="  function automatic int f(); return H_DEF.d; endfunction\n")
cell("s05_other_mod_after", post="""module other
  import p::*;
(output logic [7:0] q);
  assign q = H_DEF.d;
endmodule
""")
cell("s06_other_mod_before", pre="""module other
  import p::*;
(output logic [7:0] q);
  assign q = H_DEF.d;
endmodule
""")
cell("s07_other_mod_qual", post="""module other (output logic [7:0] q);
  assign q = p::H_DEF.d;
endmodule
""")
cell("s08_gen_not_taken", body="  if (0) begin : g\n    localparam int unsigned X = H_DEF.d;\n  end\n")
cell("s09_sel_other_param", body="  localparam int unsigned X = H2_DEF.d;\n")
cell("s10_name_collision_var", post="""module other (output logic [7:0] q);
  typedef struct { int unsigned d; } z_t;
  z_t H_DEF;
  assign H_DEF.d = 3;
  assign q = H_DEF.d;
endmodule
""")
cell("s11_iface_sel", post="""interface ifc;
  import p::*;
  logic [H_DEF.d:0] v;
endinterface
""")
cell("s12_body_func_sel", body="  function automatic int f(); return H_DEF.d; endfunction\n")
cell("s13_inst_child_sel", body="  other u (.q());\n", post="""module other
  import p::*;
(output logic [7:0] q);
  assign q = H_DEF.d;
endmodule
""")
cell("s14_whole_read_body", body="  localparam h_t X = H_DEF;\n")
cell("s15_sel_index_form", body="  localparam int unsigned X = H_DEF.h ? 1 : 2;\n")
cell("s16_other_pkg_sel", post="""package q;
  import p::*;
  localparam int unsigned Y = H_DEF.d;
endpackage
""")
# port list axis
cells["d01_empty_hdr"] = PK.replace("%PKX%","") + """module top
  import p::*;
#()(
  output logic [7:0] o
);
  assign o = '0;
endmodule
"""
cells["d02_import_body_hdr"] = PK.replace("%PKX%","") + """module top
#(
  parameter int unsigned W = 8
)(
  output logic [W-1:0] o
);
  import p::*;
  assign o = '0;
endmodule
"""
cells["d03_no_hdr_same_body"] = PK.replace("%PKX%","") + """module top
  import p::*;
(
  output logic [7:0] o
);
  localparam int unsigned W = 8;
  assign o = '0;
endmodule
"""
cells["d04_hdr_W_body_same"] = PK.replace("%PKX%","") + """module top
  import p::*;
#(
  parameter int unsigned W = 8
)(
  output logic [7:0] o
);
  assign o = '0;
endmodule
"""
cells["d05_no_hdr_no_W"] = PK.replace("%PKX%","") + """module top
  import p::*;
(
  output logic [7:0] o
);
  assign o = '0;
endmodule
"""
cells["d06_import_body_nohdr"] = PK.replace("%PKX%","") + """module top
(
  output logic [7:0] o
);
  import p::*;
  assign o = '0;
endmodule
"""
cells["d07_hdr_localparam_list"] = PK.replace("%PKX%","") + """module top
  import p::*;
#(
  localparam int unsigned W = 8
)(
  output logic [7:0] o
);
  assign o = '0;
endmodule
"""
for n, t in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(t)
print(len(cells))
# second round
cells.clear()
cell("s17_assign_sel", body="  logic [7:0] q;\n  assign q = H_DEF.d;\n")
cell("s18_gen_taken", body="  if (1) begin : g\n    localparam int unsigned X = H_DEF.d;\n  end\n")
cell("s19_range_sel", body="  logic [H_DEF.d:0] v;\n")
cell("s20_always_sel", body="  int q;\n  always_comb q = H_DEF.d;\n")
cell("s21_qual_sel_body", body="  localparam int unsigned X = p::H_DEF.d;\n")
cell("s22_gen_for_sel", body="  for (genvar i = 0; i < 2; i++) begin : g\n    localparam int unsigned X = H_DEF.d + i;\n  end\n")
cell("s23_pkg_task_nosel", pkx="  function automatic int f(); return 1; endfunction\n")
cell("s24_other_hdr_sel", post="""module other
  import p::*;
#(parameter int unsigned V = H_DEF.d)
(output logic [7:0] q);
  assign q = V;
endmodule
""")
cell("s25_child_param_sel", body="  sub #(.V(H_DEF.d)) u ();\n", post="""module sub #(parameter int unsigned V = 1) ();
endmodule
""")
cell("s26_pkg_func_unused_other_pkg", post="""package q;
  import p::*;
  function automatic int f(); return H_DEF.d; endfunction
endpackage
""")
cell("s27_sel_body_before_portlist_use", body="  localparam int unsigned X = H_DEF.h;\n")
cell("s28_body_sel_in_initial", body="  initial $display(H_DEF.d);\n")
cell("s29_struct_var_same_name_in_top", body="  typedef struct { int unsigned d; } z_t;\n  z_t H2;\n  assign H2.d = 1;\n")
cell("s30_sel_param_typed_port", body="", post="")
cells["s30_sel_param_typed_port"] = cells["s30_sel_param_typed_port"].replace("parameter int unsigned W = 8", "parameter int unsigned W = 8,\n  parameter h_t HP = H_DEF").replace("  assign o = '0;", "  localparam int unsigned X = HP.d;\n  assign o = '0;")
for n, t in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(t)
print(len(cells))
# third round
cells.clear()
cells["s31_hdr_qual_sel"] = PK.replace("%PKX%","") + TOP.replace("%BODY%","").replace("parameter int unsigned W = 8", "parameter int unsigned W = p::H_DEF.d")
cell("s32_pkg_typedef_range", pkx="  typedef logic [H_DEF.d:0] w_t;\n")
cell("s33_pkg_whole_read", pkx="  localparam h_t H3 = H_DEF;\n")
cells["s34_hdr_sel_expr"] = PK.replace("%PKX%","") + TOP.replace("%BODY%","").replace("parameter int unsigned W = 8", "parameter int unsigned W = H_DEF.d + 1")
cell("s36_sel_after_gen", body="  if (1) begin : g\n  end\n  localparam int unsigned X = H_DEF.d;\n")
cell("s37_sel_in_pattern", body="  localparam int X [2] = '{H_DEF.d, 1};\n")
cells["s38_iface_hdr_sel"] = PK.replace("%PKX%","") + """interface top
  import p::*;
#(
  parameter int unsigned W = 8
)();
  localparam int unsigned X = H_DEF.d;
  logic [W-1:0] v;
endinterface
"""
cell("s39_pkg_var_decl", pkx="  logic [H_DEF.d:0] pv;\n")
cell("s40_pkg_param_in_func_default", pkx="  function automatic int f(int a = H_DEF.d); return a; endfunction\n")
cell("s41_body_param_not_local", body="  parameter int unsigned X = H_DEF.d;\n")
cell("s42_body_sel_parenthesized", body="  localparam int unsigned X = (H_DEF).d;\n")
cell("s43_body_sel_type_param", body="  localparam type T = logic [H_DEF.d:0];\n")
cell("s44_body_sel_dim_of_param", body="  localparam logic [H_DEF.d:0] X = '0;\n")
for n, t in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(t)
print(len(cells))
