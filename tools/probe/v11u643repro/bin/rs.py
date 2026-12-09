import os,sys
root=sys.argv[1]
CH='''module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
'''
def chw(decl): return f'''module child #({decl}) (input logic w, output logic ow);
  assign ow = w;
endmodule
'''
TOP='''module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
'''
def mid(par='parameter int unsigned W = 9', port='input logic [W:0] d', body='', inst='  child u (.w(d[0]), .ow(wr));\n', name='mid'):
    return f'''module {name} #({par}) ({port}, output logic wr);
{body}{inst}endmodule
'''
cells={}
# same name W in the child, varied type; child before the parent
for k,decl in [('a01_childW_logic8','parameter logic [7:0] W = 4'),('a02_childW_longint','parameter longint W = 4'),
               ('a03_childW_bit','parameter bit W = 1'),('a04_childW_untyped_sized',"parameter W = 8'd3"),
               ('a05_childW_int','parameter int W = 4'),('a05b_childW_shortint','parameter shortint W = 4')]:
    cells[k]=chw(decl)+mid()+TOP
cells['a06_childW_longint_after']=mid()+chw('parameter longint W = 4')+TOP
cells['a06b_childW_longint_parent_untyped']=chw('parameter longint W = 4')+mid(par='parameter W = 9')+TOP
cells['a06c_childW_untyped_parent_longint']=chw('parameter W = 4')+mid(par='parameter longint W = 9')+TOP
cells['a07_two_children_second_W']=CH+'''module child2 #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
'''+mid(inst='  child u (.w(d[0]), .ow());\n  child2 u2 (.w(d[1]), .ow(wr));\n')+TOP
cells['a08_grandchild_W']='''module gchild #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module child #(parameter int Depth = 4) (input logic w, output logic ow);
  gchild g (.w(w), .ow(ow));
endmodule
'''+mid()+TOP
# parameter type of the bound
for k,p in [('a09_longint','parameter longint W = 9'),('a10_logic8','parameter logic [7:0] W = 9'),('a11_shortint','parameter shortint W = 9'),
            ('a12_byte','parameter byte W = 9'),('a13_integer','parameter integer W = 9'),('a14_bit16','parameter bit [15:0] W = 9'),
            ('a15_untyped_sized',"parameter W = 8'd9"),('a16_int_signed','parameter int signed W = 9'),('a16b_untyped','parameter W = 9'),
            ('a16c_logic_signed8','parameter logic signed [7:0] W = 9')]:
    cells[k]=CH+mid(par=p)+TOP
    cells[k+'_nochild']=mid(par=p,inst='  assign wr = d[0];\n')+TOP
# bound forms
cells['a17_lo_W']=CH+mid(port='input logic [0:W] d')+TOP
cells['a18_W_L']=CH+mid(par='parameter int unsigned W = 9, parameter int unsigned L = 0',port='input logic [W:L] d')+TOP
cells['a19_Wplus0']=CH+mid(port='input logic [W+0:0] d')+TOP
cells['a20_parenW']=CH+mid(port='input logic [(W):0] d')+TOP
cells['a21_body_localparam']=CH+'''module mid (input logic [9:0] d, output logic wr);
  localparam int W = 9;
  logic [W:0] q;
  assign q = d;
  child u (.w(q[0]), .ow(wr));
endmodule
'''+TOP
cells['a21_body_localparam_nochild']='''module mid (input logic [9:0] d, output logic wr);
  localparam int W = 9;
  logic [W:0] q;
  assign q = d;
  assign wr = q[0];
endmodule
'''+TOP
cells['a22_pkg_qualified']='package p;\n  parameter int W = 9;\nendpackage\n'+CH+mid(par='parameter int Z = 1',port='input logic [p::W:0] d')+TOP
cells['a23_pkg_imported']='package p;\n  parameter int W = 9;\nendpackage\n'+CH+'''module mid import p::*; #(parameter int Z = 1) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
'''+TOP
cells['a24_overridden']=CH+mid()+'''module dut (input logic [5:0] d, output logic wr);
  mid #(.W(5)) u_mid (.*);
endmodule
'''
cells['a25_output_port']=CH+'''module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic [W:0] q, output logic wr);
  assign q = d;
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic [9:0] q, output logic wr);
  mid u_mid (.*);
endmodule
'''
cells['a26_body_net']=CH+mid(body='  wire [W:0] n = d;\n')+TOP
cells['a27_body_var']=CH+mid(body='  logic [W:0] v;\n  assign v = d;\n')+TOP
cells['a28_typedef']=CH+mid(body='  typedef logic [W:0] w_t;\n  w_t v;\n  assign v = d;\n')+TOP
cells['a29_struct_member']=CH+mid(body='  typedef struct packed { logic [W:0] f; } s_t;\n  s_t v;\n  assign v.f = d;\n')+TOP
cells['a30_func_arg']=CH+mid(body='  function automatic logic f(input logic [W:0] a);\n    return a[0];\n  endfunction\n',inst='  child u (.w(f(d)), .ow(wr));\n')+TOP
cells['a31_unpacked_W']=CH+mid(body='  logic m [W];\n  assign m[0] = d[0];\n')+TOP
cells['a32_unpacked_0W']=CH+mid(body='  logic m [0:W];\n  assign m[0] = d[0];\n')+TOP
cells['a33_interface']='''interface bus #(parameter int unsigned W = 9) (input logic clk);
  logic [W:0] data;
  sub s ();
endinterface
module sub #(parameter int Q = 1) ();
endmodule
module dut (input logic clk);
  bus b (.clk(clk));
endmodule
'''
cells['a34_genblk']=CH+mid(body='  if (1) begin : g\n    logic [W:0] v;\n    assign v = d;\n  end\n')+TOP
cells['a35_two_mid_instances']=CH+mid()+'''module dut (input logic [9:0] d, input logic [3:0] e, output logic wr, output logic wr2);
  mid u_mid (.*);
  mid #(.W(3)) u_mid2 (.d(e), .wr(wr2));
endmodule
'''
cells['a36_child_before_mid_decl_no_ansi']=CH+'''module mid (d, wr);
  parameter int unsigned W = 9;
  input logic [W:0] d;
  output logic wr;
  child u (.w(d[0]), .ow(wr));
endmodule
'''+TOP
for k,v in cells.items():
    os.makedirs(f'{root}/{k}',exist_ok=True)
    open(f'{root}/{k}/dut.sv','w').write(v)
print(len(cells))
