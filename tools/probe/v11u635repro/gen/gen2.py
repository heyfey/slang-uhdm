import os, sys
R = sys.argv[1]
C = {}
ST = "typedef struct packed { logic [3:0] a; logic b; } st_t;"
M1 = "module top(output logic [4:0] o);\n  import p::word;\n  assign o = word;\nendmodule"
C['V/a31_unitsamename'] = f"package p;\n{ST}\nst_t word;\nendpackage\ntypedef logic [4:0] st_t;\n{M1}\n"
C['V/a34_transwild'] = f"package p;\n{ST}\nst_t word;\nendpackage\npackage p2;\nimport p::*;\nlogic dummy;\nendpackage\nmodule top(output logic [4:0] o);\n  import p::word;\n  import p2::*;\n  assign o = word;\nendmodule\n"
C['V/a35_modtdsamename_diff'] = f"package p;\n{ST}\nst_t word;\nendpackage\nmodule top(output logic [4:0] o);\n  typedef logic [4:0] st_t;\n  import p::word;\n  assign o = word;\nendmodule\n"
C['V/a36_unpacked'] = f"package p;\n{ST}\nst_t word [2];\nendpackage\nmodule top(output logic [4:0] o);\n  import p::word;\n  assign o = word[0];\nendmodule\n"
C['V/a37_unitimpvar'] = f"package p;\n{ST}\nst_t word;\nendpackage\nimport p::word;\nmodule top(output logic [4:0] o);\n  assign o = word;\nendmodule\n"
C['V/a38_qualtype'] = f"package p;\n{ST}\np::st_t word;\nendpackage\n{M1}\n"
TV = "typedef logic [3:0] t;"
SU = "  s_t s;\n  assign o = s;"
C['Q/b29_unitscoped'] = f"{TV}\nmodule top(output logic [15:0] o);\n  typedef struct packed {{ $unit::t [3:0] m; }} s_t;\n{SU}\nendmodule\n"
C['Q/b30_classscoped'] = f"class C;\n  {TV}\nendclass\nmodule top(output logic [15:0] o);\n  typedef struct packed {{ C::t [3:0] m; }} s_t;\n{SU}\nendmodule\n"
C['Q/b31_bit'] = f"package p;\ntypedef bit [3:0] t;\nendpackage\nmodule top(output logic [15:0] o);\n  typedef struct packed {{ p::t [3:0] m; }} s_t;\n{SU}\nendmodule\n"
C['Q/b31b_bitpkg'] = f"package p;\ntypedef bit [3:0] t;\nendpackage\npackage q;\ntypedef struct packed {{ p::t [3:0] m; }} s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b32_classinpkg'] = f"package p;\n{TV}\nendpackage\npackage q;\nclass C;\n  typedef struct packed {{ p::t [1:0] m; }} s_t;\n  s_t s;\nendclass\nendpackage\nmodule top(output logic [7:0] o);\n  q::C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['Q/b34_paramclass'] = f"class C #(int W = 4);\n  typedef logic [W-1:0] t;\nendclass\nmodule top(output logic [15:0] o);\n  typedef struct packed {{ C#(4)::t [3:0] m; }} s_t;\n{SU}\nendmodule\n"
C['Q/b35_signed'] = f"package p;\ntypedef logic signed [3:0] t;\nendpackage\nmodule top(output logic [15:0] o);\n  typedef struct packed {{ p::t [3:0] m; }} s_t;\n{SU}\nendmodule\n"
C['Q/b36_pkgvar_and_member'] = f"package p;\n{TV}\nendpackage\npackage q;\ntypedef struct packed {{ p::t [3:0] m; }} s_t;\np::t [3:0] qv;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s ^ q::qv;\nendmodule\n"
C['Q/b37_ifacepkg'] = f"package p;\n{TV}\nendpackage\ninterface ifc;\n  typedef struct packed {{ p::t [3:0] m; }} s_t;\n  s_t s;\nendinterface\nmodule top(output logic [15:0] o);\n  ifc i();\n  assign o = i.s;\nendmodule\n"
C['G/c17_classinpkg'] = "package p;\nclass C;\n  typedef logic [3:0] t;\n  typedef struct packed { t a; logic b; } s_t;\n  s_t s;\nendclass\nendpackage\nmodule top(output logic [4:0] o);\n  p::C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['G/c18_pkgfunc'] = "package p;\ntypedef logic [3:0] t;\nfunction automatic logic [4:0] f(input logic [4:0] x);\n  typedef struct packed { t a; logic b; } s_t;\n  s_t s;\n  s = x;\n  return s;\nendfunction\nendpackage\nmodule top(output logic [4:0] o);\n  assign o = p::f(5'h3);\nendmodule\n"
C['G/c19_bitpkg'] = "package p;\ntypedef bit [3:0] t;\ntypedef struct packed { t [0:0] a; logic b; } s_t;\nendpackage\nmodule top(output logic [4:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['G/c20_dimpkg'] = "package p;\ntypedef logic [1:0] t;\ntypedef struct packed { t [1:0] a; logic b; } s_t;\nendpackage\nmodule top(output logic [4:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['G/c21_dimmod'] = "module top(output logic [4:0] o);\n  typedef logic [1:0] t;\n  typedef struct packed { t [1:0] a; logic b; } s_t;\n  s_t s;\n  assign o = s;\nendmodule\n"
IF = "interface ifc;\n  logic [3:0] d;\n  function automatic logic [3:0] g(input logic [3:0] x);\n    return d ^ x;\n  endfunction\n  modport mp(import g, input d);\nendinterface\n"
def mc(body, hdr="module top(input logic [3:0] i, output logic [3:0] o);", pre=""):
    return IF + pre + hdr + "\n  ifc a[2]();\n" + body + "\nendmodule\n"
C['M/d24_space'] = mc("  assign o = a[ 1 ].g(i);")
C['M/d27_unsizeddec'] = mc("  assign o = a['d1].g(i);")
C['M/d28_modportport'] = IF + "module sub(ifc.mp a[2], input logic [3:0] i, output logic [3:0] o);\n  assign o = a[1].g(i);\nendmodule\nmodule top(input logic [3:0] i, output logic [3:0] o);\n  ifc a[2]();\n  sub u(.a(a), .i(i), .o(o));\nendmodule\n"
C['M/d30_paramingen'] = mc("  localparam int K = 1;\n  if (1) begin : gb\n    assign o = a[K].g(i);\n  end")
C['M/d31_localingen'] = mc("  if (1) begin : gb\n    localparam int K = 1;\n    assign o = a[K].g(i);\n  end")
C['M/d32_initial'] = mc("  initial begin\n    o = a[1].g(i);\n  end")
C['M/d33_modarray'] = "module mm;\n  function automatic logic [3:0] g(input logic [3:0] x);\n    return x;\n  endfunction\nendmodule\nmodule top(input logic [3:0] i, output logic [3:0] o);\n  mm a[2]();\n  assign o = a[1].g(i);\nendmodule\n"
C['M/d34_underscore'] = mc("  localparam int K_1 = 1;\n  assign o = a[K_1].g(i);")
for k, v in C.items():
    d = os.path.join(R, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
print(len(C))
