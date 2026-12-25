#!/usr/bin/env python3
# law 3 generality grid: reading site x reference form x value form x type
import os, sys
out = sys.argv[1]
def pk(hval="'{d: 1, h: 1'b0}", packed=False, wide=False, extra="", cdef="  localparam c_t C_DEF = '{hs: H_DEF, w: 8};\n"):
    pq = " packed" if packed else ""
    dt = "logic [99:0]" if wide else "int unsigned"
    return f"""package p;
  typedef struct{pq} {{
    {dt} d;
    bit          h;
  }} h_t;
  localparam int unsigned W0 = 5;
  localparam h_t H_DEF = {hval};
  typedef struct{pq} {{
    h_t          hs;
    int unsigned w;
  }} c_t;
{cdef}{extra}endpackage
"""
TOP0 = "module top;\nendmodule\n"
cells = {}
# value forms (package listing site)
cells["g01_pkg_keyed"] = pk() + TOP0
cells["g02_pkg_positional"] = pk("'{1, 1'b0}") + TOP0
cells["g03_pkg_default"] = pk("'{default: 0}") + TOP0
cells["g04_pkg_expr_member"] = pk("'{d: 1+1, h: 1'b0}") + TOP0
cells["g05_pkg_param_member"] = pk("'{d: W0, h: 1'b0}") + TOP0
cells["g06_pkg_packed_keyed"] = pk(packed=True) + TOP0
cells["g07_pkg_wide_unpacked"] = pk("'{d: 100'd1, h: 1'b0}", wide=True) + TOP0
cells["g08_pkg_qualified"] = pk(cdef="  localparam c_t C_DEF = '{hs: p::H_DEF, w: 8};\n") + TOP0
cells["g09_pkg_positional_outer"] = pk(cdef="  localparam c_t C_DEF = '{H_DEF, 8};\n") + TOP0
cells["g10_pkg_two_refs"] = pk(cdef="  typedef struct { h_t a; h_t b; } c2_t;\n  localparam c2_t C_DEF = '{a: H_DEF, b: H_DEF};\n", ) .replace("  typedef struct {\n    h_t          hs;\n    int unsigned w;\n  } c_t;\n","") + TOP0
cells["g11_pkg_arr_of_struct"] = pk(cdef="  typedef h_t ha_t [2];\n  localparam ha_t A_DEF = '{H_DEF, H_DEF};\n") + TOP0
cells["g12_pkg_sized_lit"] = pk("'{d: 32'd1, h: 1'b0}") + TOP0
cells["g13_pkg_hex_lit"] = pk("'{d: 'h1f, h: 1'b1}") + TOP0
cells["g14_pkg_param_after_reader"] = """package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage
""" + TOP0
# reference through a second package
cells["g15_second_pkg"] = pk(cdef="") + """package q;
  import p::*;
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage
""" + TOP0
cells["g16_import_by_name"] = pk(cdef="") + """package q;
  import p::h_t;
  import p::H_DEF;
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage
""" + TOP0
# sites outside the package
M = lambda body, hdr="": f"""module top
  import p::*;
{hdr}(
  output logic [7:0] o
);
{body}  assign o = '0;
endmodule
"""
cells["g20_mod_localparam"] = pk(cdef="") + M("  localparam c_t L = '{hs: H_DEF, w: 8};\n")
cells["g21_mod_port_default"] = pk(cdef="") + M("", "#(\n  parameter c_t L = '{hs: H_DEF, w: 8}\n)")
cells["g22_iface_localparam"] = pk(cdef="") + """interface ifc;
  import p::*;
  localparam c_t L = '{hs: H_DEF, w: 8};
  logic v;
endinterface
module top;
  ifc i ();
endmodule
"""
cells["g23_gen_localparam"] = pk(cdef="") + M("  for (genvar i = 0; i < 2; i++) begin : g\n    localparam c_t L = '{hs: H_DEF, w: i};\n  end\n")
cells["g24_override_actual"] = pk() + """module sub
  import p::*;
#(parameter c_t CFG = C_DEF)(output logic o);
  assign o = CFG.hs.h;
endmodule
module top
  import p::*;
(output logic o);
  sub #(.CFG('{hs: H_DEF, w: 4})) u (.o(o));
endmodule
"""
cells["g25_func_default_arg"] = pk(cdef="") + M("  function automatic int f(c_t a = '{hs: H_DEF, w: 8}); return a.w; endfunction\n")
cells["g26_importer_of_C"] = pk() + M("")
cells["g27_importer_hdr_C"] = pk() + M("", "#(\n  parameter int unsigned W = 8\n)")
cells["g28_importer_packed"] = pk(packed=True) + M("")
cells["g29_importer_two"] = pk() + M("") + """module other
  import p::*;
(output logic q);
  assign q = 0;
endmodule
"""
cells["g30_iface_importer"] = pk() + """interface ifc;
  import p::*;
  logic v;
endinterface
module top;
  ifc i ();
endmodule
"""
cells["g31_importer_uses_C_sel"] = pk() + M("  localparam int unsigned X = C_DEF.w;\n")
cells["g32_importer_uses_C_whole"] = pk() + M("  localparam c_t X = C_DEF;\n")
cells["g33_mod_localparam_qual"] = pk(cdef="") + """module top(output logic [7:0] o);
  localparam p::c_t L = '{hs: p::H_DEF, w: 8};
  assign o = '0;
endmodule
"""
cells["g34_pkg_nested_val"] = pk(cdef="  localparam c_t C_DEF = '{hs: H_DEF, w: 8};\n  typedef struct { c_t c; bit z; } e_t;\n  localparam e_t E_DEF = '{c: C_DEF, z: 1'b1};\n") + TOP0
for n, t in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(t)
print(len(cells))
