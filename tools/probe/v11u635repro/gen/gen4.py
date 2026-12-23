import os, sys
R = sys.argv[1]
C = {}
TD = "typedef logic [1:0] t;"
SD = "typedef struct packed { t [1:0] a; logic b; } s_t;"
MOD = "module top(output logic [4:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['G/f01_classinpkg'] = f"package p;\nclass C;\n  {TD}\n  {SD}\n  s_t s;\nendclass\nendpackage\nmodule top(output logic [4:0] o);\n  p::C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['G/f02_unit'] = f"{TD}\n{SD}\nmodule top(output logic [4:0] o);\n  s_t s;\n  assign o = s;\nendmodule\n"
C['G/f03_iface'] = f"interface ifc;\n  {TD}\n  {SD}\n  s_t s;\nendinterface\nmodule top(output logic [4:0] o);\n  ifc i();\n  assign o = i.s;\nendmodule\n"
C['G/f04_pkgfunc'] = f"package p;\n{TD}\nfunction automatic logic [4:0] f(input logic [4:0] x);\n  {SD}\n  s_t s;\n  s = x;\n  return s;\nendfunction\nendpackage\nmodule top(output logic [4:0] o);\n  assign o = p::f(5'h3);\nendmodule\n"
C['G/f05_union'] = f"package p;\n{TD}\ntypedef union packed {{ t [1:0] a; logic [3:0] b; }} s_t;\nendpackage\nmodule top(output logic [3:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['G/f06_nested'] = f"package p;\n{TD}\ntypedef struct packed {{ struct packed {{ t [1:0] a; }} in; logic b; }} s_t;\nendpackage\n{MOD}"
C['G/f07_classunit'] = f"class C;\n  {TD}\n  {SD}\n  s_t s;\nendclass\nmodule top(output logic [4:0] o);\n  C c;\n  initial begin c = new; o = c.s; end\nendmodule\n"
C['G/f08_importedtd'] = f"package r;\n{TD}\nendpackage\npackage p;\nimport r::t;\n{SD}\nendpackage\n{MOD}"
C['G/f09_twouse'] = f"package p;\n{TD}\n{SD}\nendpackage\nmodule top(output logic [4:0] o);\n  p::s_t s;\n  p::t [1:0] v;\n  assign o = s ^ {{1'b0, v}};\nendmodule\n"
C['G/f10_pkgparamdim'] = f"package p;\nparameter int N = 2;\n{TD}\ntypedef struct packed {{ t [N-1:0] a; logic b; }} s_t;\nendpackage\n{MOD}"
C['G/f11_unused'] = f"package p;\n{TD}\n{SD}\nendpackage\nmodule top(output logic [4:0] o);\n  assign o = '0;\nendmodule\n"
C['G/f12_modwild'] = f"package p;\n{TD}\n{SD}\nendpackage\nmodule top(output logic [4:0] o);\n  import p::*;\n  s_t s;\n  assign o = s;\nendmodule\n"
C['G/f13_twopkgs'] = f"package p;\n{TD}\n{SD}\nendpackage\npackage q;\n{TD}\n{SD}\nendpackage\nmodule top(output logic [4:0] o);\n  p::s_t s;\n  q::s_t u;\n  assign o = s ^ u;\nendmodule\n"
for k, v in C.items():
    d = os.path.join(R, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
