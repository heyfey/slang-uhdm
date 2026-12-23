import os,sys
R=sys.argv[1]
exec(open(os.path.join(os.path.dirname(__file__),'gen.py')).read().split("# --- F: port actual call")[0].split("C={}",1)[1].replace("R=sys.argv[1]",""), globals())
C={}
C['F/f31_explicit_import']=top("  import pk::inc;\n  child u(.i(inc(a)), .o(y));\n",pre="package pk;\n"+FN+"endpackage\n",fn="")
C['F/f33_gen_with632']=CH2+top("  localparam int N = 4;\n  logic [7:0] wide;\n  assign wide = {a, b};\n  if (1) begin : g\n    child2 u(.i(inc(a ^ b)), .j(wide[N-1:0]), .o(y));\n  end\n")
C['F/f34_structret']=top("  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;\n  child u(.i(mk(a)), .o(y));\n",fn="  function automatic logic [3:0] mk(input logic [3:0] v);\n    return {v[1:0], v[3:2]};\n  endfunction\n")
C['F/f35_structarg']=top("  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;\n  s_t s;\n  assign s = a;\n  child u(.i(inc(s)), .o(y));\n")
C['F/f36_memberarg']=top("  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;\n  s_t s;\n  assign s = a;\n  child u(.i(inc({s.h, s.l})), .o(y));\n")
C['F/f37_namedarg']=top("  child u(.i(inc(.v(a))), .o(y));\n")
C['F/f38_genfor_twice']=top("  logic [3:0] yy [2];\n  for (genvar k = 0; k < 2; k++) begin : g\n    child u(.i(inc(a ^ b)), .o(yy[k]));\n  end\n  assign y = yy[0];\n")
C['F/f39_hierarg']=top("  child u(.i(inc(top.a)), .o(y));\n")
C['F/f40_midtwice_op']=CH+"module mid #(parameter int W = 1)(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a & b)), .o(y));\nendmodule\nmodule top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y, output logic [3:0] z);\n  mid #(.W(2)) m1(.a(a), .b(b), .y(y));\n  mid m2(.a(b), .b(a), .y(z));\nendmodule\n"
C['F/f41_twoargs_op_ref']=top("  child u(.i(add(a | b, b)), .o(y));\n",fn="  function automatic logic [3:0] add(input logic [3:0] p, input logic [3:0] q);\n    return p + q;\n  endfunction\n")
C['F/f42_iface_parent']="interface ifc(input logic [3:0] a, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a)), .o(y));\nendinterface\n"+CH+"module top(input logic [3:0] a, output logic [3:0] y);\n  ifc i0(.a(a), .y(y));\nendmodule\n"
C['F/f43_portname_eq_arg']=CH+"module top(input logic [3:0] i, output logic [3:0] y);\n"+FN+"  child u(.i(inc(i)), .o(y));\nendmodule\n"
C['F/f44_wildcard']=CH+"module top(input logic [3:0] a, output logic [3:0] o);\n"+FN+"  logic [3:0] i;\n  child u(.i(inc(a)), .*);\nendmodule\n"
PK="package pk;\n  parameter int A = 3;\n  parameter int B = 5;\nendpackage\n"
C['T/t24_inpackage']=PK+"package pk2;\n  parameter int P = 1 ? pk::A : pk::B;\nendpackage\nmodule top(output logic [7:0] o);\n  assign o = pk2::P;\nendmodule\n"
C['T/t25_iface']=PK+"interface ifc;\n  localparam int P = pk::A > 1 ? 4 : pk::B;\n  logic [7:0] o;\n  assign o = P;\nendinterface\nmodule top;\n  ifc i0();\nendmodule\n"
C['T/t26_childtwice_cond']=PK+"module ch #(parameter int Q = 0)(output logic [7:0] o);\n  localparam int P = pk::A > Q ? 4 : pk::B;\n  assign o = P;\nendmodule\nmodule top(output logic [7:0] o, output logic [7:0] o2);\n  ch c1(.o(o));\n  ch #(.Q(9)) c2(.o(o2));\nendmodule\n"
C['T/t27_cond_eq_long']=PK+"module top(output logic [7:0] o);\n  localparam int S = 4;\n  localparam int P = (S == pk::B) ? 1 : $clog2(S / pk::A);\n  assign o = P;\nendmodule\n"
C['T/t28_typeparam']=PK+"module top #(parameter type T = logic [(1 ? pk::A : 2):0])(output logic [7:0] o);\n  T x;\n  assign o = $bits(x);\nendmodule\n"
C['C/c15_inpackage']=PK+"package pk2;\n  parameter int P = $clog2(pk::A + 1);\nendpackage\nmodule top(output logic [7:0] o);\n  assign o = pk2::P;\nendmodule\n"
C['C/c16_countones']=PK+"module top(output logic [7:0] o);\n  localparam int P = $countones(pk::A * 2);\n  assign o = P;\nendmodule\n"
C['C/c17_cast_in_call']=PK+"module top(output logic [7:0] o);\n  localparam int P = $clog2(int'(pk::A) + 1);\n  assign o = P;\nendmodule\n"
C['C/c18_bits_of_expr']=PK+"module top(output logic [7:0] o);\n  localparam int P = $bits(pk::A + 1);\n  assign o = P;\nendmodule\n"
C['C/c19_range_use']=PK+"module top(output logic [7:0] o);\n  localparam int P = $clog2(pk::A + 1);\n  logic [P:0] x;\n  assign x = '0;\n  assign o = P;\nendmodule\n"
C['U/u25_iface']="parameter int UP = 5;\ninterface ifc;\n  logic [7:0] o;\n  assign o = UP;\nendinterface\nmodule top;\n  ifc i0();\nendmodule\n"
C['U/u26_genfor_child']="parameter int UP = 5;\nmodule ch(output logic [7:0] o);\n  assign o = UP;\nendmodule\nmodule top(output logic [7:0] o [2]);\n  for (genvar k = 0; k < 2; k++) begin : g\n    ch c(.o(o[k]));\n  end\nendmodule\n"
C['U/u27_unit_shadowed']="parameter int UP = 5;\nmodule top(output logic [7:0] o);\n  localparam int UP = 7;\n  assign o = UP;\nendmodule\n"
C['U/u28_neg_then_op']="parameter int UP = 5;\nmodule top(input logic [7:0] a, output logic [7:0] o);\n  assign o = -UP;\nendmodule\n"
C['U/u29_paren']="parameter int UP = 5;\nmodule top(output logic [7:0] o);\n  assign o = (UP);\nendmodule\n"
C['U/u30_byte']="parameter byte UP = 5;\nmodule top(output logic [7:0] o);\n  assign o = UP;\nendmodule\n"
for k,v in C.items():
    d=os.path.join(R,k); os.makedirs(d,exist_ok=True)
    open(os.path.join(d,'dut.sv'),'w').write(v)
print(len(C))
