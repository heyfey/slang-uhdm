import os,sys
R=sys.argv[1]
C={}
CH="module child(input logic [3:0] i, output logic [3:0] o);\n  assign o = i;\nendmodule\n"
CH2="module child2(input logic [3:0] i, input logic [3:0] j, output logic [3:0] o);\n  assign o = i ^ j;\nendmodule\n"
FN="  function automatic logic [3:0] inc(input logic [3:0] v);\n    return v + 1;\n  endfunction\n"
def top(body,pre="",fn=FN,hdr="input logic [3:0] a, input logic [3:0] b, output logic [3:0] y"):
    return pre+CH+"module top("+hdr+");\n"+fn+body+"endmodule\n"
# --- F: port actual call
C['F/f01_named']=top("  child u(.i(inc(a)), .o(y));\n")
C['F/f02_positional']=top("  child u(inc(a), y);\n")
C['F/f03_oparg']=top("  child u(.i(inc(a ^ b)), .o(y));\n")
C['F/f04_twoargs']=top("  child u(.i(add(a, b)), .o(y));\n",fn="  function automatic logic [3:0] add(input logic [3:0] p, input logic [3:0] q);\n    return p + q;\n  endfunction\n")
C['F/f05_constarg']=top("  child u(.i(inc(4'd2)), .o(y));\n")
C['F/f06_sysfn_signed']=top("  child u(.i($unsigned(a)), .o(y));\n")
C['F/f07_pkgfn']=top("  child u(.i(pk::inc(a)), .o(y));\n",pre="package pk;\n"+FN.replace('  ','',0)+"endpackage\n",fn="")
C['F/f08_imported']=top("  import pk::*;\n  child u(.i(inc(a)), .o(y));\n",pre="package pk;\n"+FN+"endpackage\n",fn="")
C['F/f09_unitfn']=top("  child u(.i(inc(a)), .o(y));\n",pre=FN.replace("  function","function").replace("    return","  return").replace("  endfunction","endfunction"),fn="")
C['F/f10_twoinst']=top("  logic [3:0] y2;\n  child u(.i(inc(a)), .o(y));\n  child w(.i(inc(b)), .o(y2));\n")
C['F/f11_twoports']=CH2+top("  child2 u(.i(inc(a)), .j(inc(b)), .o(y));\n")
C['F/f12_concat']=top("  child u(.i({inc(a)}), .o(y));\n")
C['F/f13_ternary']=top("  child u(.i(a[0] ? inc(a) : b), .o(y));\n")
C['F/f14_midtwice']=CH+"module mid(input logic [3:0] a, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a)), .o(y));\nendmodule\nmodule top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y, output logic [3:0] z);\n  mid m1(.a(a), .y(y));\n  mid m2(.a(b), .y(z));\nendmodule\n"
C['F/f15_genif']=top("  if (1) begin : g\n    child u(.i(inc(a)), .o(y));\n  end\n")
C['F/f16_partsel']=top("  child u(.i(inc(a[3:0])), .o(y));\n")
C['F/f17_bitsel_concat']=top("  child u(.i(inc({a[1:0], b[1:0]})), .o(y));\n")
C['F/f18_retint']=top("  child u(.i(twice(a)), .o(y));\n",fn="  function automatic int twice(input int v);\n    return v * 2;\n  endfunction\n")
C['F/f19_netsame']=top("  logic [3:0] inc;\n  assign inc = b;\n  child u(.i(pk::inc(a)), .o(y));\n",pre="package pk;\n"+FN+"endpackage\n",fn="")
C['F/f20_classstatic']=top("  child u(.i(K::inc(a)), .o(y));\n",pre="class K;\n  static "+FN.strip()+"\nendclass\n".replace("",""),fn="")
C['F/f21_paramarg']=top("  localparam logic [3:0] Q = 4'd3;\n  child u(.i(inc(Q)), .o(y));\n")
C['F/f22_midparam']=CH+"module mid #(parameter int W = 4)(input logic [3:0] a, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a + W)), .o(y));\nendmodule\nmodule top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);\n  mid #(.W(2)) m1(.a(a), .y(y));\nendmodule\n"
C['F/f23_argnamed_v']=top("  logic [3:0] v;\n  assign v = a;\n  child u(.i(inc(v)), .o(y));\n")
C['F/f24_wirearg']=top("  wire [3:0] w;\n  assign w = a;\n  child u(.i(inc(w)), .o(y));\n")
C['F/f25_insgenfor']=top("  for (genvar k = 0; k < 1; k++) begin : g\n    child u(.i(inc(a)), .o(y));\n  end\n")
C['F/f26_unaryarg']=top("  child u(.i(inc(~a)), .o(y));\n")
C['F/f27_ca_ref']=top("  assign y = inc(a);\n")  # control: call in continuous assignment
C['F/f28_inst_array']=top("  logic [7:0] yy;\n  child u[1:0](.i(inc(a)), .o(yy));\n  assign y = yy[3:0];\n")
C['F/f29_portisinput_mix']=top("  localparam int N = 4;\n  logic [7:0] wide;\n  assign wide = {a, b};\n  child2 u(.i(inc(a)), .j(wide[N-1:0]), .o(y));\n")+CH2
C['F/f30_two_parents']=CH+"module m1(input logic [3:0] a, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a)), .o(y));\nendmodule\nmodule m2(input logic [3:0] a, output logic [3:0] y);\n"+FN+"  child u(.i(inc(a)), .o(y));\nendmodule\nmodule top(input logic [3:0] a, output logic [3:0] y, output logic [3:0] z);\n  m1 x1(.a(a), .y(y));\n  m2 x2(.a(a), .y(z));\nendmodule\n"
# --- T: pk:: read in a conditional of a parameter initializer
PK="package pk;\n  parameter int A = 3;\n  parameter int B = 5;\n  localparam int L = 7;\n  typedef enum logic [1:0] {E0, E1, E2} e_t;\n  function automatic int f(input int x); return x + 1; endfunction\nendpackage\n"
def tp(init,decl="localparam int P",extra=""):
    return PK+"module top(output logic [7:0] o);\n  "+decl+" = "+init+";\n"+extra+"  assign o = P;\nendmodule\n"
C['T/t01_cond']=tp("pk::A > 2 ? 4 : 6")
C['T/t02_true']=tp("1 ? pk::A : 6")
C['T/t03_false']=tp("0 ? 4 : pk::A")
C['T/t04_none']=tp("0 ? 4 : 6")
C['T/t05_trueop']=tp("1 ? pk::A + 1 : 6")
C['T/t06_falseop']=tp("0 ? 4 : pk::A + 1")
C['T/t07_condop']=tp("(pk::A + 1) > 2 ? 4 : 6")
C['T/t08_nested_t']=tp("1 ? (1 ? pk::A : 2) : 6")
C['T/t09_nested_f']=tp("0 ? 4 : (0 ? 2 : pk::A)")
C['T/t10_parens_t']=tp("1 ? (pk::A) : 6")
C['T/t11_underop']=tp("(1 ? pk::A : 6) + 1")
C['T/t12_unary_t']=tp("1 ? -pk::A : 6")
C['T/t13_param']=tp("1 ? pk::A : 6",decl="parameter int P")
C['T/t14_lp_pkg']=tp("1 ? pk::L : 6")
C['T/t15_enum_t']=tp("1 ? int'(pk::E2) : 6")
C['T/t16_func_t']=tp("1 ? pk::f(2) : 6")
C['T/t17_all3']=tp("pk::A > 2 ? pk::B : pk::A")
C['T/t18_true_false_both']=tp("1 ? pk::B : pk::A")
C['T/t19_untyped']=tp("1 ? pk::A : 6",decl="localparam P")
C['T/t20_range_decl']=tp("1 ? pk::A : 6",decl="localparam logic [7:0] P")
C['T/t21_child_override']=PK+"module ch #(parameter int P = 1 ? pk::A : 6)(output logic [7:0] o);\n  assign o = P;\nendmodule\nmodule top(output logic [7:0] o, output logic [7:0] o2);\n  ch c1(.o(o));\n  ch #(.P(9)) c2(.o(o2));\nendmodule\n"
C['T/t22_imported']=PK+"module top(output logic [7:0] o);\n  import pk::*;\n  localparam int P = 1 ? A : 6;\n  assign o = P;\nendmodule\n"
C['T/t23_gen']=PK+"module top(output logic [7:0] o);\n  if (1) begin : g\n    localparam int P = 1 ? pk::A : 6;\n    assign o = P;\n  end\nendmodule\n"
# --- C: pk:: read inside call argument in a param initializer
def cp(init): return tp(init)
C['C/c01_clog2_direct']=cp("$clog2(pk::A)")
C['C/c02_clog2_op']=cp("$clog2(pk::A + 1)")
C['C/c03_clog2_op2']=cp("$clog2((pk::A + 1) * 2)")
C['C/c04_clog2_cast']=cp("$clog2(int'(pk::A))")
C['C/c05_outside']=cp("pk::A + 1")
C['C/c06_user2nd']=PK+"module top(output logic [7:0] o);\n  function automatic int g(input int x, input int y); return x + y; endfunction\n  localparam int P = g(1, pk::A + 1);\n  assign o = P;\nendmodule\n"
C['C/c07_nested']=cp("$clog2($clog2(pk::A + 1) + 4)")
C['C/c08_bits']=cp("$bits(pk::e_t) + 1")
C['C/c09_pkgfn']=cp("pk::f(pk::A + 1)")
C['C/c10_clog2_op_B']=cp("$clog2(pk::B - 1)")
C['C/c11_callop_outside']=cp("$clog2(pk::A + 1) + pk::B")
C['C/c12_imported']=PK+"module top(output logic [7:0] o);\n  import pk::*;\n  localparam int P = $clog2(A + 1);\n  assign o = P;\nendmodule\n"
C['C/c13_unsigned']=cp("$unsigned(pk::A + 1)")
C['C/c14_param_kw']=tp("$clog2(pk::A + 1)",decl="parameter int P")
# --- U: $unit parameter in a continuous assignment
def up(pre,body,hdr="input logic [7:0] a, output logic [7:0] o"):
    return pre+"module top("+hdr+");\n"+body+"endmodule\n"
U="parameter int UP = 5;\n"
C['U/u01_alone']=up(U,"  assign o = UP;\n")
C['U/u02_op']=up(U,"  assign o = a + UP;\n")
C['U/u03_concat']=up(U,"  assign o = {a[3:0], UP[3:0]};\n")
C['U/u04_psbound']=up(U,"  assign o = a[UP-1:0];\n")
C['U/u05_index']=up(U,"  assign o = a[UP];\n")
C['U/u06_localparam']=up("localparam int UP = 5;\n","  assign o = UP;\n")
C['U/u07_untyped']=up("parameter UP = 5;\n","  assign o = UP;\n")
C['U/u08_logic4']=up("parameter logic [3:0] UP = 5;\n","  assign o = UP;\n")
C['U/u09_hex']=up("parameter int UP = 'h5;\n","  assign o = UP;\n")
C['U/u10_real']=up("parameter real UP = 1.5;\n","  assign o = UP > 1.0 ? a : 8'd0;\n")
C['U/u11_cast']=up(U,"  assign o = 8'(UP);\n")
C['U/u12_gen']=up(U,"  if (1) begin : g\n    assign o = UP;\n  end\n")
C['U/u13_childtwice']=U+"module ch(output logic [7:0] o);\n  assign o = UP;\nendmodule\nmodule top(output logic [7:0] o, output logic [7:0] o2);\n  ch c1(.o(o));\n  ch c2(.o(o2));\nendmodule\n"
C['U/u14_always']=up(U,"  always_comb o = UP;\n")
C['U/u15_exprinit']=up("parameter int UP = 2 + 3;\n","  assign o = UP;\n")
C['U/u16_chain']=up("parameter int UA = 2;\nparameter int UP = UA + 3;\n","  assign o = UP;\n")
C['U/u17_modlp']=up("","  localparam int UP = 5;\n  assign o = UP;\n")
C['U/u18_pkgqual']=up("package pk; parameter int UP = 5; endpackage\n","  assign o = pk::UP;\n")
C['U/u19_unitqual']=up(U,"  assign o = $unit::UP;\n")
C['U/u20_decl_assign']=up(U,"  wire [7:0] w = UP;\n  assign o = w;\n")
C['U/u21_twoparams']=up("parameter int UA = 2;\n"+U,"  assign o = UA + UP;\n")
C['U/u22_childparam_override']=U+"module ch #(parameter int Q = 1)(output logic [7:0] o);\n  assign o = UP + Q;\nendmodule\nmodule top(output logic [7:0] o);\n  ch #(.Q(3)) c1(.o(o));\nendmodule\n"
C['U/u23_bin']=up("parameter logic [3:0] UP = 4'b0101;\n","  assign o = UP;\n")
C['U/u24_signed_neg']=up("parameter int UP = -3;\n","  assign o = UP;\n")
for k,v in C.items():
    d=os.path.join(R,k); os.makedirs(d,exist_ok=True)
    open(os.path.join(d,'dut.sv'),'w').write(v)
print(len(C))
