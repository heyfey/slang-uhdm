import os,sys
C={}
# ---- VF: foreach law
SUB_TP='''module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
'''
C['VF/f01_nonansi_tp']='''module dut #(parameter type T = logic [3:0]) (d, y);
  input T [3:0] d;
  output logic y;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
'''
C['VF/f02_nonansi_tp_var']='''module dut #(parameter type T = logic [3:0]) (d, y);
  input T [3:0] d;
  var T [3:0] d;
  output logic y;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
'''
C['VF/f03_inout_tp']='''module dut #(parameter type T = logic [3:0]) (inout wire T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
'''
C['VF/f04_outvar_tp']='''module dut #(parameter type T = logic [3:0]) (input logic a, output T [3:0] d);
  always_comb begin
    foreach (d[i]) d[i] = {$bits(T){a}};
  end
endmodule
'''
C['VF/f05_multidim_tp']='''module dut #(parameter type T = logic [3:0]) (input T [3:0][1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i,j]) y = y ^ d[i][j][0];
  end
endmodule
'''
C['VF/f06_skip_tp']='''module dut #(parameter type T = logic [3:0]) (input T [3:0][1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i,,k]) y = y ^ d[i][0][k];
  end
endmodule
'''
C['VF/f07_mixed_var']='''module dut (input logic a, output logic y);
  logic [3:0] d [2];
  always_comb begin
    y = 1'b0;
    foreach (d[i,j]) y = y ^ d[i][j];
  end
endmodule
'''
C['VF/f08_member']='''module dut (input logic [3:0] a, output logic y);
  struct packed { logic [3:0] m; logic [1:0] n; } s;
  assign s = {a, 2'b00};
  always_comb begin
    y = 1'b0;
    foreach (s.m[i]) y = y ^ s.m[i];
  end
endmodule
'''
C['VF/f09_hier_child_same']='''module child (input logic a);
  logic [3:0] x;
  assign x = {4{a}};
endmodule
module dut (input logic a, output logic y);
  logic [7:0] x;
  child u (.a(a));
  assign x = '0;
  always_comb begin
    y = 1'b0;
    foreach (u.x[i]) y = y ^ u.x[i];
  end
endmodule
'''
C['VF/f10_hier_child_only']='''module child (input logic a);
  logic [3:0] x;
  assign x = {4{a}};
endmodule
module dut (input logic a, output logic y);
  child u (.a(a));
  always_comb begin
    y = 1'b0;
    foreach (u.x[i]) y = y ^ u.x[i];
  end
endmodule
'''
C['VF/f11_pkgvar']='''package p;
  logic [3:0] v;
endpackage
module dut (output logic y);
  always_comb begin
    y = 1'b0;
    foreach (p::v[i]) y = y ^ p::v[i];
  end
endmodule
'''
C['VF/f12_string']='''module dut (output int y);
  string s = "ab";
  initial begin
    y = 0;
    foreach (s[i]) y = y + s[i];
  end
endmodule
'''
C['VF/f13_queue']='''module dut (output int y);
  int q[$];
  initial begin
    y = 0;
    foreach (q[i]) y = y + q[i];
  end
endmodule
'''
C['VF/f14_dyn']='''module dut (output int y);
  int q[];
  initial begin
    y = 0;
    foreach (q[i]) y = y + q[i];
  end
endmodule
'''
C['VF/f15_assoc']='''module dut (output int y);
  int q[string];
  initial begin
    y = 0;
    foreach (q[i]) y = y + q[i];
  end
endmodule
'''
C['VF/f16_td_unpacked']='''typedef logic [3:0] arr_t [2];
module dut (output logic y);
  arr_t a;
  always_comb begin
    y = 1'b0;
    foreach (a[i]) y = y ^ a[i][0];
  end
endmodule
'''
C['VF/f17_int']='''module dut (input int a, output logic y);
  int v;
  assign v = a;
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i];
  end
endmodule
'''
C['VF/f18_signed_reg']='''module dut (input logic a, output logic y);
  reg signed [7:0] v;
  assign v = {8{a}};
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i];
  end
endmodule
'''
for kind,head in [('ff','always_ff @(posedge clk)'),('latch','always_latch'),('star','always @*'),('final','final')]:
  body = 'y <= 1\'b0;\n    foreach (d[i]) y <= y ^ d[i][0];' if kind=='ff' else ('y = 1\'b0;\n    foreach (d[i]) y = y ^ d[i][0];' if kind!='latch' else 'if (clk) begin y = 1\'b0; foreach (d[i]) y = y ^ d[i][0]; end')
  C[f'VF/f19_{kind}_tp']=f'''module dut #(parameter type T = logic [3:0]) (input logic clk, input T [3:0] d, output logic y);
  {head} begin
    {body}
  end
endmodule
'''
C['VF/f20_named_blk_tp']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin : blk
    y = 1'b0;
    begin : inner
      foreach (d[i]) y = y ^ d[i][0];
    end
  end
endmodule
'''
C['VF/f21_local_shadow']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin : blk
    logic [1:0] d;
    d = '0;
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i];
  end
endmodule
'''
C['VF/f22_task_tp']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  task automatic t();
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  endtask
  always_comb t();
endmodule
'''
C['VF/f23_program']='''program dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  initial begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endprogram
'''
C['VF/f24_genloop_inst']=SUB_TP+'''module dut (input logic [31:0] b, output logic [1:0] yb);
  for (genvar g = 0; g < 2; g++) begin : gl
    sub #(.T(logic [g*4+3:0])) u (.d(b[g*16 +: 16]), .y(yb[g]));
  end
endmodule
'''
C['VF/f25_direct_after_gen']=SUB_TP+'''module dut (input logic [31:0] b, input logic [15:0] a, output logic [1:0] yb);
  if (1) begin : g
    sub #(.T(logic [7:0])) ug (.d(b), .y(yb[0]));
  end
  sub ud (.d(a), .y(yb[1]));
endmodule
'''
C['VF/f26_two_tops']=SUB_TP+'''module topb (input logic [31:0] b, output logic yb);
  sub #(.T(logic [7:0])) u (.d(b), .y(yb));
endmodule
module topa (input logic [15:0] a, output logic ya);
  sub u (.d(a), .y(ya));
endmodule
'''
C['VF/f27_dead_branch']=SUB_TP+'''module dut (input logic [15:0] a, output logic ya);
  if (0) begin : g
    sub u (.d(a), .y(ya));
  end
  else begin : h
    assign ya = 1'b0;
  end
endmodule
'''
C['VF/f28_two_inst_same']=SUB_TP+'''module dut (input logic [15:0] a, input logic [15:0] b, output logic ya, output logic yb);
  sub u1 (.d(a), .y(ya));
  sub u2 (.d(b), .y(yb));
endmodule
'''
C['VF/f29_nested_child']=SUB_TP+'''module mid #(parameter type U = logic [3:0]) (input U [3:0] d, output logic y);
  sub #(.T(U)) s (.d(d), .y(y));
endmodule
module dut (input logic [31:0] b, output logic yb);
  mid #(.U(logic [7:0])) m (.d(b), .y(yb));
endmodule
'''
C['VF/f30_width_param']='''module sub #(parameter int W = 4) (input logic [W-1:0][3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [31:0] b, input logic [15:0] a, output logic ya, output logic yb);
  sub #(.W(8)) u1 (.d(b), .y(yb));
  sub u2 (.d(a), .y(ya));
endmodule
'''
C['VF/f31_ifc_port']='''interface bus #(parameter type T = logic [3:0]);
  T [3:0] data;
endinterface
module dut (bus b, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (b.data[i]) y = y ^ b.data[i][0];
  end
endmodule
module top (output logic y);
  bus u();
  dut d (.b(u), .y(y));
endmodule
'''
C['VF/f32_enum_var_pk']='''typedef enum logic [1:0] {A, B} e_t;
module dut #(parameter type T = logic [3:0]) (input logic a, output logic y);
  e_t [3:0] v;
  assign v = {4{A}};
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i][0];
  end
endmodule
'''
C['VF/f33_tp_var_pkgtype']='''package p;
  typedef logic [5:0] w_t;
endpackage
module sub #(parameter type T = logic [3:0]) (input logic a, output logic y);
  T [1:0] v;
  assign v = '0;
  always_comb begin
    y = a;
    foreach (v[i]) y = y ^ v[i][0];
  end
endmodule
module dut (input logic a, output logic y1, output logic y2);
  sub #(.T(p::w_t)) u1 (.a(a), .y(y1));
  sub u2 (.a(a), .y(y2));
endmodule
'''
C['VF/f34_fork']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  initial begin
    fork
      begin
        y = 1'b0;
        foreach (d[i]) y = y ^ d[i][0];
      end
    join
  end
endmodule
'''
C['VF/f35_nested_foreach']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, input logic [3:0][1:0] e, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) foreach (e[j]) y = y ^ d[i][0] ^ e[j][0];
  end
endmodule
'''
# ---- VS: shadow law
def pk(p, q, mod='''module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
''', extra=''):
  return p+q+extra+mod
P_STRUCT='''package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
'''
Q_SHADOW='''package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
'''
C['VS/s01_base']=pk(P_STRUCT,Q_SHADOW)
C['VS/s02_union']=pk('''package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
endpackage
''',Q_SHADOW)
C['VS/s03_param_bound']=pk('''package p;
  parameter int W = 3;
  typedef logic [W-1:0] s_t;
endpackage
''',Q_SHADOW)
C['VS/s04_unpacked']=pk('''package p;
  typedef logic [2-1:0] s_t [2];
endpackage
''',Q_SHADOW)
C['VS/s05_alias']=pk('''package p;
  typedef logic [2-1:0] v_t;
  typedef v_t s_t;
endpackage
''',Q_SHADOW)
C['VS/s06_shadow_by_param']=pk(P_STRUCT,'''package q;
  import p::*;
  parameter int s_t = 3;
  typedef logic [11:0] u_t;
endpackage
''','''module dut(input q::u_t x, output logic y);
  assign y = x[0];
endmodule
''')
C['VS/s07_shadow_by_struct']=pk(P_STRUCT,'''package q;
  import p::*;
  typedef struct packed { logic [3:0] z; } s_t;
endpackage
''')
C['VS/s08_export']=pk(P_STRUCT,'''package q;
  import p::*;
  export p::*;
  typedef logic [11:0] s_t;
endpackage
''')
C['VS/s09_chain']=pk(P_STRUCT,Q_SHADOW,extra='''package r;
  import q::*;
  typedef logic [3:0] s_t;
endpackage
''',mod='''module dut(input r::s_t x, input q::s_t z, output logic y);
  assign y = x[0] ^ z[0];
endmodule
''')
C['VS/s10_two_shadowers']=pk(P_STRUCT,Q_SHADOW,extra='''package r;
  import p::*;
  typedef logic [5:0] s_t;
endpackage
''',mod='''module dut(input r::s_t x, input q::s_t z, output logic y);
  assign y = x[0] ^ z[0];
endmodule
''')
C['VS/s11_noshadow_also']=pk(P_STRUCT,Q_SHADOW,extra='''package r;
  import p::*;
  typedef logic [5:0] u_t;
endpackage
''',mod='''module dut(input r::u_t x, input q::s_t z, output logic y);
  assign y = x[0] ^ z[0];
endmodule
''')
C['VS/s12_mod_explicit_imp']=pk(P_STRUCT,Q_SHADOW,mod='''module dut(input q::s_t x, output logic y);
  import p::s_t;
  s_t v;
  assign v = '0;
  assign y = x[0] ^ v.a[0];
endmodule
''')
C['VS/s13_mod_wild_imp']=pk(P_STRUCT,Q_SHADOW,mod='''module dut(input q::s_t x, output logic y);
  import p::*;
  s_t v;
  assign v = '0;
  assign y = x[0] ^ v.a[0];
endmodule
''')
C['VS/s14_unit_imp']=pk(P_STRUCT,Q_SHADOW,extra='''import p::*;
''',mod='''module dut(input q::s_t x, output logic y);
  s_t v;
  assign v = '0;
  assign y = x[0] ^ v.a[0];
endmodule
''')
C['VS/s15_mod_scoped_use']=pk(P_STRUCT,Q_SHADOW,mod='''module dut(input q::s_t x, output logic y);
  p::s_t v;
  assign v = '0;
  assign y = x[0] ^ v.a[0];
endmodule
''')
C['VS/s16_hdr_imp']=pk(P_STRUCT,Q_SHADOW,mod='''module dut import p::*; (input q::s_t x, output logic y);
  assign y = x[0];
endmodule
''')
C['VS/s17_class_imp']=pk(P_STRUCT,Q_SHADOW,extra='''package c;
  class k;
    import p::*;
  endclass
endpackage
''')
C['VS/s18_func_use_in_q']=pk(P_STRUCT,'''package q;
  import p::*;
  typedef logic [11:0] s_t;
  function automatic logic g(input p::s_t v);
    return v.a[0];
  endfunction
endpackage
''',mod='''module dut(input q::s_t x, output logic y);
  assign y = x[0] ^ q::g('0);
endmodule
''')
C['VS/s19_ifc_explicit_imp_func']='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
interface ifc;
  import p::f;
endinterface
module top;
  import q::*;
  ifc u();
endmodule
'''
C['VS/s20_unit_imp_func']='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
import p::*;
interface ifc;
endinterface
module top;
  import q::*;
  ifc u();
endmodule
'''
C['VS/s21_ifc_noimp_func']='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
interface ifc;
endinterface
module top;
  import q::*;
  ifc u();
endmodule
'''
C['VS/s22_mod_wild_imp_func']='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
module top;
  import p::*;
endmodule
'''
C['VS/s23_mod_scoped_func']='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
module top;
  initial $display(p::f());
endmodule
'''
C['VS/s24_mod_wild_imp_nouse_pk']=pk(P_STRUCT,Q_SHADOW,mod='''module dut(input q::s_t x, output logic y);
  import p::*;
  assign y = x[0];
endmodule
''')
for k,v in C.items():
  os.makedirs('cases/'+k,exist_ok=True)
  open('cases/'+k+'/dut.sv','w').write(v)
print(len(C))
C2={}
C2['VF/f36_inst_array']=SUB_TP+'''module dut (input logic [31:0] b, output logic [1:0] yb);
  sub #(.T(logic [7:0])) u[1:0] (.d(b), .y(yb));
endmodule
'''
C2['VF/f37_self_hier']='''module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (dut.d[i]) y = y ^ d[i][0];
  end
endmodule
'''
PF='''package p;
  typedef struct { string path; int offset; } slice_t;
  function string f();
    slice_t slice;
    return slice.path;
  endfunction
endpackage
package q;
  import p::*;
  typedef struct { string path; } slice_t;
  slice_t mine;
endpackage
'''
C2['VS/s25_ifc_wild_noinst']=PF+'''interface ifc;
  import p::*;
endinterface
module top;
  import q::*;
endmodule
'''
C2['VS/s26_unit_explicit_imp']=PF+'''import p::f;
interface ifc;
endinterface
module top;
  import q::*;
  ifc u();
endmodule
'''
C2['VS/s27_unit_imp_pk']=P_STRUCT+Q_SHADOW+'''import p::*;
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
'''
for k,v in C2.items():
  os.makedirs('cases/'+k,exist_ok=True)
  open('cases/'+k+'/dut.sv','w').write(v)
