import os, sys
R = sys.argv[1]
C = {}
PK = "package p;\ntypedef logic [3:0] t;\nendpackage\npackage q;\ntypedef struct packed { p::t [1:0] m; } s_t;\nendpackage\n"
IF = "interface ifc;\n  logic [3:0] d;\n  function automatic logic [3:0] g(input logic [3:0] x);\n    return d ^ x;\n  endfunction\nendinterface\n"
C['X/x01_632psel_combo'] = PK + "module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);\n  assign o = di;\nendmodule\nmodule top #(parameter D = 8, parameter K = 1) (input logic [D-1:0] d, output logic [7:0] y, output logic [7:0] z);\n  q::s_t s;\n  assign z = s;\n  for (genvar n = 0; n < K; n++) begin : g\n    ch #(.W(D/K*(n+1))) u (.di(d[D/K*(n+1)-1:0]), .o(y));\n  end\nendmodule\n"
C['X/x02_632formal_combo'] = PK + IF + "module oh #(parameter int WIDTH = 2) (input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y, output logic [7:0] z);\n  q::s_t s;\n  assign z = s;\n  if (WIDTH == 2) begin : g\n    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);\n      return bits;\n    endfunction\n    assign y = f(a);\n  end\nendmodule\nmodule top(input logic [1:0] a, input logic [3:0] i, output logic [1:0] y, output logic [7:0] z, output logic [3:0] o);\n  ifc ia[2]();\n  assign o = ia[1].g(i);\n  oh #(.WIDTH(2)) u(.a(a), .y(y), .z(z));\nendmodule\n"
# IV combined with the struct-member law: package var whose typedef has a p::t [1:0] member
C['X/x03_iv_q_combo'] = "package p0;\ntypedef logic [3:0] t;\nendpackage\npackage p;\ntypedef struct packed { p0::t [1:0] m; logic b; } st_t;\nst_t word;\nendpackage\nmodule top(output logic [8:0] o);\n  import p::word;\n  assign o = word;\nendmodule\n"
# struct package declared BEFORE the package holding a second use of t (rebinding order)
C['X/x04_order_userfirst'] = "package p;\ntypedef logic [3:0] t;\nendpackage\npackage q;\ntypedef struct packed { p::t [1:0] m; } s_t;\nendpackage\npackage r;\ntypedef struct packed { p::t [1:0] n; logic x; } u_t;\nendpackage\nmodule top(output logic [8:0] o);\n  r::u_t u;\n  q::s_t s;\n  assign o = u ^ {1'b0, s};\nendmodule\n"
C['X/x05_samepkg_bare_and_scoped'] = "package p;\ntypedef logic [3:0] t;\ntypedef struct packed { t [1:0] a; p::t [1:0] b; } s_t;\nendpackage\nmodule top(output logic [15:0] o);\n  p::s_t s;\n  assign o = s;\nendmodule\n"
C['X/x06_paramsized_t_module'] = "package p;\nparameter int W = 3;\ntypedef logic [W:0] t;\nendpackage\nmodule top(output logic [7:0] o);\n  typedef struct packed { p::t [1:0] m; } s_t;\n  s_t s;\n  assign o = s;\nendmodule\n"
for k, v in C.items():
    d = os.path.join(R, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
