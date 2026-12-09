import os, sys
R = sys.argv[1]
C = {}
# ---------------- IV: imported package variable, typedef not visible
ST = "typedef struct packed { logic [3:0] a; logic b; } st_t;"
def iv(pkgbody, mod, pre=""):
    return f"{pre}package p;\n{pkgbody}\nendpackage\n{mod}\n"
M1 = "module top(output logic [4:0] o);\n  import p::word;\n  assign o = word;\nendmodule"
C['V/a01_struct'] = iv(ST+"\nst_t word;", M1)
C['V/a02_enum'] = iv("typedef enum logic [1:0] {A, B, C} st_t;\nst_t word;", M1)
C['V/a03_union'] = iv("typedef union packed { logic [4:0] a; logic [4:0] b; } st_t;\nst_t word;", M1)
C['V/a04_vector'] = iv("typedef logic [4:0] st_t;\nst_t word;", M1)
C['V/a05_tdoftd'] = iv(ST+"\ntypedef st_t st2_t;\nst2_t word;", M1)
C['V/a06_thirdpkg'] = "package q;\n"+ST+"\nendpackage\npackage p;\nimport q::*;\nst_t word;\nendpackage\n"+M1+"\n"
C['V/a07_tdafter'] = iv(ST+"\nst_t word;", "module top(output logic [4:0] o);\n  import p::word;\n  import p::st_t;\n  assign o = word;\nendmodule")
C['V/a08_hdrimport'] = iv(ST+"\nst_t word;", "module top import p::word; (output logic [4:0] o);\n  assign o = word;\nendmodule")
C['V/a09_unittd'] = iv(ST+"\nst_t word;", "import p::st_t;\n"+M1)
C['V/a10_export'] = iv(ST+"\nst_t word;", "package p2;\nimport p::word;\nexport p::word;\nendpackage\nmodule top(output logic [4:0] o);\n  import p2::word;\n  assign o = word;\nendmodule")
C['V/a11_paramsame'] = iv(ST+"\nst_t word;\nparameter st_t INIT = '0;", "module top(output logic [4:0] o);\n  import p::word;\n  import p::INIT;\n  assign o = word ^ INIT;\nendmodule")
C['V/a12_twovars'] = iv(ST+"\nst_t word;\nst_t word2;", "module top(output logic [4:0] o);\n  import p::word;\n  import p::word2;\n  assign o = word ^ word2;\nendmodule")
C['V/a13_target'] = iv(ST+"\nst_t word;", "module top(input logic [4:0] i);\n  import p::word;\n  always_comb word = i;\nendmodule")
C['V/a14_portconn'] = iv(ST+"\nst_t word;", "module sub(input logic [4:0] x, output logic [4:0] y);\n  assign y = x;\nendmodule\nmodule top(output logic [4:0] o);\n  import p::word;\n  sub u(.x(word), .y(o));\nendmodule")
C['V/a15_qualnoimp'] = iv(ST+"\nst_t word;", "module top(output logic [4:0] o);\n  assign o = p::word;\nendmodule")
C['V/a16_qualplusimp'] = iv(ST+"\nst_t word;", "module top(output logic [4:0] o);\n  import p::word;\n  assign o = p::word ^ word;\nendmodule")
C['V/a17_wildplusnamed'] = iv(ST+"\nst_t word;", "module top(output logic [4:0] o);\n  import p::word;\n  import p::*;\n  assign o = word;\nendmodule")
C['V/a18_wire'] = iv(ST+"\nwire st_t word;", M1)
C['V/a19_packeddim'] = iv(ST+"\nst_t [1:0] word;", "module top(output logic [9:0] o);\n  import p::word;\n  assign o = word;\nendmodule")
C['V/a20_twomods'] = iv(ST+"\nst_t word;", "module m2(output logic [4:0] o);\n  import p::word;\n  assign o = word;\nendmodule\nmodule top(output logic [4:0] o, output logic [4:0] o2);\n  import p::word;\n  assign o = word;\n  m2 u(.o(o2));\nendmodule")
C['V/a21_anon'] = iv("struct packed { logic [3:0] a; logic b; } word;", M1)
C['V/a22_plainlogic'] = iv("logic [4:0] word;", M1)
C['V/a23_fieldread'] = iv(ST+"\nst_t word;", "module top(output logic [3:0] o);\n  import p::word;\n  assign o = word.a;\nendmodule")
C['V/a24_infunc'] = iv(ST+"\nst_t word;", "module top(output logic [4:0] o);\n  import p::word;\n  function automatic logic [4:0] f();\n    return word;\n  endfunction\n  assign o = f();\nendmodule")
C['V/a25_otherwildtd'] = iv(ST+"\nst_t word;", "package r;\ntypedef logic [7:0] unrelated_t;\nendpackage\nmodule top(output logic [4:0] o);\n  import p::word;\n  import r::*;\n  assign o = word;\nendmodule")
C['V/a26_initval'] = iv(ST+"\nst_t word = '{a: 4'h3, b: 1'b1};", M1)
C['V/a27_iface'] = iv(ST+"\nst_t word;", "interface top(output logic [4:0] o);\n  import p::word;\n  assign o = word;\nendinterface")
C['V/a28_typename_lc'] = iv("typedef struct packed { logic [3:0] hi; logic lo; } Word_T;\nWord_T word;", M1)
# ---------------- Q: member written pkg::t [d]
def pq(tdef, sdecl, use, pre="", w=16):
    return f"package p;\n{tdef}\nendpackage\n{pre}module top(output logic [{w-1}:0] o);\n{sdecl}\n{use}\nendmodule\n"
TV = "typedef logic [3:0] t;"
SU = "  s_t s;\n  assign o = s;"
C['Q/b01_modstruct'] = pq(TV, "  typedef struct packed { p::t [3:0] m; } s_t;", SU)
C['Q/b02_pkgstruct'] = "package p;\n"+TV+"\nendpackage\npackage q;\ntypedef struct packed { p::t [3:0] m; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b03_union'] = pq(TV, "  typedef union packed { p::t [3:0] m; logic [15:0] r; } s_t;", SU)
C['Q/b04_nested'] = pq(TV, "  typedef struct packed { struct packed { p::t [3:0] m; } in; } s_t;", SU)
C['Q/b05_dimpkgparam'] = "package r;\nparameter int N = 4;\nendpackage\n"+pq(TV, "  typedef struct packed { p::t [r::N-1:0] m; } s_t;", SU)
C['Q/b06_dimlocal'] = pq(TV, "  localparam int D = 4;\n  typedef struct packed { p::t [D-1:0] m; } s_t;", SU)
C['Q/b07_twoplaces'] = pq(TV, "  typedef struct packed { p::t [3:0] m; } s_t;\n  typedef struct packed { p::t [3:0] n; } u_t;\n  p::t [3:0] v;\n  s_t s;\n  u_t u;", "  assign o = s ^ u ^ v;")
C['Q/b08_twomods'] = "package p;\n"+TV+"\nendpackage\npackage q;\ntypedef struct packed { p::t [3:0] m; } s_t;\nendpackage\nmodule m2(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\nmodule top(output logic [15:0] o, output logic [15:0] o2);\n  q::s_t s;\n  assign o = s;\n  m2 u(.o(o2));\nendmodule\n"
C['Q/b09_tstruct'] = pq("typedef struct packed { logic [1:0] x; logic [1:0] y; } t;", "  typedef struct packed { p::t [3:0] m; } s_t;", SU)
C['Q/b10_tenum'] = pq("typedef enum logic [3:0] {E0, E1} t;", "  typedef struct packed { p::t [3:0] m; } s_t;", SU)
C['Q/b11_order_pp2'] = "package p;\n"+TV+"\nendpackage\npackage p2;\ntypedef logic [1:0] t2;\nendpackage\npackage q;\ntypedef struct packed { p::t [1:0] m; p2::t2 [3:0] n; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b12_order_p2p'] = "package p2;\ntypedef logic [1:0] t2;\nendpackage\npackage p;\n"+TV+"\nendpackage\npackage q;\ntypedef struct packed { p::t [1:0] m; p2::t2 [3:0] n; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b13_chain'] = "package p1;\ntypedef logic [1:0] t;\nendpackage\npackage p2;\ntypedef struct packed { p1::t [1:0] m; } s_t;\nendpackage\npackage p3;\ntypedef struct packed { p2::s_t [1:0] k; } w_t;\nendpackage\nmodule top(output logic [7:0] o);\n  p3::w_t s;\n  assign o = s;\nendmodule\n"
C['Q/b14_iface'] = "package p;\n"+TV+"\nendpackage\ninterface ifc;\n  typedef struct packed { p::t [3:0] m; } s_t;\n  s_t s;\nendinterface\nmodule top(output logic [15:0] o);\n  ifc i();\n  assign o = i.s;\nendmodule\n"
C['Q/b15_class'] = "package p;\n"+TV+"\nendpackage\nclass C;\n  typedef struct packed { p::t [1:0] m; } s_t;\n  s_t s;\nendclass\nmodule top(output logic [7:0] o);\n  C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['Q/b16_unpacked'] = pq(TV, "  typedef struct { p::t m [2]; } s_t;\n  s_t s;", "  assign o = {s.m[0], s.m[1], 8'h0};")
C['Q/b17_bareimported'] = pq(TV, "  import p::*;\n  typedef struct packed { t [3:0] m; } s_t;", SU)
C['Q/b18_unit'] = "package p;\n"+TV+"\nendpackage\ntypedef struct packed { p::t [3:0] m; } s_t;\nmodule top(output logic [15:0] o);\n"+SU+"\nendmodule\n"
C['Q/b19_sizedlit'] = pq(TV, "  typedef struct packed { p::t [2'd3:0] m; } s_t;", SU)
C['Q/b20_twomembers'] = pq(TV, "  typedef struct packed { p::t [1:0] m1, m2; } s_t;", SU)
C['Q/b21_pkgbaredims'] = "package p;\n"+TV+"\ntypedef struct packed { t [3:0] m; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b22_generate'] = pq(TV, "  if (1) begin : g\n    typedef struct packed { p::t [3:0] m; } s_t;\n    s_t s;\n    assign o = s;\n  end", "")
C['Q/b23_funclocal'] = pq(TV, "  function automatic logic [15:0] f(input logic [15:0] x);\n    typedef struct packed { p::t [3:0] m; } s_t;\n    s_t s;\n    s = x;\n    return s;\n  endfunction", "  assign o = f(16'h1234);")
C['Q/b24_port'] = "package p;\n"+TV+"\ntypedef struct packed { p::t [3:0] m; } s_t;\nendpackage\nmodule sub(input p::s_t x, output logic [15:0] y);\n  assign y = x;\nendmodule\nmodule top(input p::s_t i, output logic [15:0] o);\n  sub u(.x(i), .y(o));\nendmodule\n"
C['Q/b25_samepkgqual'] = "package p;\n"+TV+"\ntypedef struct packed { p::t [3:0] m; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b26_twoq'] = "package p;\n"+TV+"\nendpackage\npackage q;\ntypedef struct packed { p::t [3:0] m; } s_t;\nendpackage\npackage q2;\ntypedef struct packed { p::t [3:0] m; } s2_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  q2::s2_t s2;\n  assign o = s ^ s2;\nendmodule\n"
C['Q/b27_dimparam_t'] = "package p;\nparameter int W = 4;\ntypedef logic [W-1:0] t;\nendpackage\npackage q;\ntypedef struct packed { p::t [p::W-1:0] m; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  q::s_t s;\n  assign o = s;\nendmodule\n"
C['Q/b28_member_nodim_and_dim'] = pq(TV, "  typedef struct packed { p::t a; p::t [2:0] m; } s_t;", SU)
# ---------------- G: package struct member of a bare typedef (elab alias instance)
def ag(pkg, mod="module top(output logic [4:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule"):
    return f"package p;\n{pkg}\nendpackage\n{mod}\n"
C['G/c01_base'] = ag("typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;")
C['G/c02_union'] = ag("typedef logic [4:0] t;\ntypedef union packed { t a; logic [4:0] b; } s_t;")
C['G/c03_nested'] = ag("typedef logic [3:0] t;\ntypedef struct packed { struct packed { t a; } in; logic b; } s_t;")
C['G/c04_unit'] = "typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;\nmodule top(output logic [4:0] o);\n  s_t s;\n  assign o = s;\nendmodule\n"
C['G/c05_iface'] = "interface ifc;\n  typedef logic [3:0] t;\n  typedef struct packed { t a; logic b; } s_t;\n  s_t s;\nendinterface\nmodule top(output logic [4:0] o);\n  ifc i();\n  assign o = i.s;\nendmodule\n"
C['G/c06_class'] = "class C;\n  typedef logic [3:0] t;\n  typedef struct packed { t a; logic b; } s_t;\n  s_t s;\nendclass\nmodule top(output logic [4:0] o);\n  C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['G/c07_importedtd'] = "package r;\ntypedef logic [3:0] t;\nendpackage\n"+ag("import r::t;\ntypedef struct packed { t a; logic b; } s_t;")
C['G/c08_twomembers'] = ag("typedef logic [1:0] t;\ntypedef struct packed { t a; t c; logic b; } s_t;")
C['G/c09_enum'] = ag("typedef enum logic [3:0] {E0, E1} t;\ntypedef struct packed { t a; logic b; } s_t;")
C['G/c10_module'] = "module top(output logic [4:0] o);\n  typedef logic [3:0] t;\n  typedef struct packed { t a; logic b; } s_t;\n  s_t s;\n  assign o = s;\nendmodule\n"
C['G/c11_wildimp'] = ag("typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;", "module top(output logic [4:0] o);\n  import p::*;\n  s_t s;\n  assign o = s;\nendmodule")
C['G/c12_tstruct'] = ag("typedef struct packed { logic [1:0] x; logic [1:0] y; } t;\ntypedef struct packed { t a; logic b; } s_t;")
C['G/c13_pkgvar'] = ag("typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;\ns_t pv;", "module top(output logic [4:0] o);\n  assign o = p::pv;\nendmodule")
C['G/c14_unused'] = ag("typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;", "module top(output logic [4:0] o);\n  assign o = '0;\nendmodule")
C['G/c15_qualmember'] = ag("typedef logic [3:0] t;\ntypedef struct packed { p::t a; logic b; } s_t;")
C['G/c16_twomods'] = ag("typedef logic [3:0] t;\ntypedef struct packed { t a; logic b; } s_t;", "module m2(output logic [4:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\nmodule top(output logic [4:0] o, output logic [4:0] o2);\n  p::s_t s;\n  assign o = s;\n  m2 u(.o(o2));\nendmodule")
# ---------------- M: interface-array element method call
IF = "interface ifc;\n  logic [3:0] d;\n  function automatic logic [3:0] g(input logic [3:0] x);\n    return d ^ x;\n  endfunction\n  function automatic logic [3:0] h();\n    return d;\n  endfunction\n  task automatic tk(input logic [3:0] x);\n    d = x;\n  endtask\nendinterface\n"
def mc(body, hdr="module top(input logic [3:0] i, output logic [3:0] o);", pre=""):
    return IF + pre + hdr + "\n  ifc a[2]();\n" + body + "\nendmodule\n"
C['M/d01_lit'] = mc("  assign o = a[1].g(i);")
C['M/d02_sized'] = mc("  assign o = a[1'b1].g(i);")
C['M/d03_param'] = mc("  localparam int K = 1;\n  assign o = a[K].g(i);")
C['M/d04_expr'] = mc("  localparam int K = 2;\n  assign o = a[K-1].g(i);")
C['M/d05_pkgparam'] = mc("  assign o = a[pk::K].g(i);", pre="package pk;\nparameter int K = 1;\nendpackage\n")
C['M/d06_genvar'] = mc("  logic [3:0] oo [2];\n  for (genvar j = 0; j < 2; j++) begin : gl\n    assign oo[j] = a[j].g(i);\n  end\n  assign o = oo[0];")
C['M/d07_noarg'] = mc("  assign o = a[1].h();")
C['M/d08_elemarg'] = mc("  assign o = a[1].g(a[0].d);")
C['M/d09_task'] = mc("  always_comb a[1].tk(i);\n  assign o = a[1].d;")
C['M/d10_infunc'] = mc("  function automatic logic [3:0] f(input logic [3:0] x);\n    return a[1].g(x);\n  endfunction\n  assign o = f(i);")
C['M/d11_always'] = mc("  always_comb o = a[1].g(i);")
C['M/d12_portactual'] = mc("  sub u(.x(a[1].g(i)), .y(o));", pre="module sub(input logic [3:0] x, output logic [3:0] y);\n  assign y = x;\nendmodule\n")
C['M/d13_nestedcall'] = mc("  assign o = a[1].g(a[0].g(i));")
C['M/d14_binop'] = mc("  assign o = a[1].g(i) + 4'd1;")
C['M/d15_genif'] = mc("  if (1) begin : gi\n    assign o = a[1].g(i);\n  end")
C['M/d16_zero'] = mc("  assign o = a[0].g(i);")
C['M/d17_range'] = IF+"module top(input logic [3:0] i, output logic [3:0] o);\n  ifc a[1:2]();\n  assign o = a[2].g(i);\nendmodule\n"
C['M/d18_hex'] = mc("  assign o = a['h1].g(i);")
C['M/d19_cond'] = mc("  assign o = i[0] ? a[1].g(i) : a[0].h();")
C['M/d20_scalarinst'] = IF+"module top(input logic [3:0] i, output logic [3:0] o);\n  ifc a();\n  assign o = a.g(i);\nendmodule\n"
C['M/d21_genvar_expr'] = mc("  logic [3:0] oo [2];\n  for (genvar j = 0; j < 2; j++) begin : gl\n    assign oo[j] = a[1-j].g(i);\n  end\n  assign o = oo[0];")
for k, v in C.items():
    d = os.path.join(R, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
print(len(C))
