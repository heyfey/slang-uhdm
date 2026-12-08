import os
def cell(grid,name,text):
    d=f'atk/{grid}/{name}'; os.makedirs(d,exist_ok=True)
    open(f'{d}/dut.sv','w').write(text.strip()+'\n')
F='''  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
'''
F2='''  function integer f2(input integer x);
    return -(x | 1);
  endfunction
'''
S={
's01_typed_int_param':f"module top();\n{F}  parameter int P = f(3);\nendmodule",
's02_typed_integer_lp':f"module top();\n{F}  localparam integer P = f(3);\nendmodule",
's03_untyped_param':f"module top();\n{F}  parameter P = f(3);\nendmodule",
's04_override':f"module c #(parameter P = 1) ();\nendmodule\nmodule top();\n{F}  c #(.P(f(3))) u();\nendmodule",
's05_defparam':f"module c #(parameter P = 1) ();\nendmodule\nmodule top();\n{F}  c u();\n  defparam u.P = f(3);\nendmodule",
's06_range':f"module top();\n{F}  logic [f(3):0] w;\nendmodule",
's07_unpacked':f"module top();\n{F}  logic w [f(3)];\nendmodule",
's08_genif':f"module top();\n{F}  if (f(3) > 2) begin : g\n    localparam Q = 1;\n  end\nendmodule",
's09_genfor':f"module top();\n{F}  for (genvar i = 0; i < f(1); i++) begin : g\n    localparam Q = i;\n  end\nendmodule",
's10_caseitem':f"module top(input integer a, output logic y);\n{F}  always_comb case (a) f(3): y = 1; default: y = 0; endcase\nendmodule",
's11_assign':f"module top(output integer y);\n{F}  assign y = f(3);\nendmodule",
's12_nested_arg':f"module top();\n{F}{F2.replace('f2','g')}  localparam P = g(f(3));\nendmodule",
's13_enum':f"module top();\n{F}  typedef enum integer {{A = f(3), B}} e_t;\n  e_t v;\nendmodule",
's14_struct_pat':f"module top();\n{F}  typedef struct packed {{ logic [31:0] a; }} s_t;\n  localparam s_t P = '{{a: f(3)}};\nendmodule",
's15_op_add':f"module top();\n{F}  localparam P = f(3) + 1;\nendmodule",
's16_op_neg':f"module top();\n{F}  localparam P = -f(3);\nendmodule",
's17_op_concat':f"module top();\n{F}  localparam P = {{f(3)}};\nendmodule",
's18_pkg_fn':f"package p;\n{F}endpackage\nmodule top();\n  localparam P = p::f(3);\nendmodule",
's19_pkg_lp':f"package p;\n{F}  localparam P = f(3);\nendpackage\nmodule top();\n  localparam Q = p::P;\nendmodule",
's20_unit_fn':f"{F}module top();\n  localparam P = f(3);\nendmodule",
's21_iface':f"interface ifc();\n{F}  localparam P = f(3);\nendinterface\nmodule top();\n  ifc i();\nendmodule",
's22_class_static':f"class C;\n  static function integer f(input integer x);\n    integer t; t = x * 7; f = t;\n  endfunction\nendclass\nmodule top();\n  localparam P = C::f(3);\nendmodule",
's23_gen_fn':f"module top();\n  if (1) begin : g\n{F}    localparam P = f(3);\n  end\nendmodule",
's24_genfor_genvar':f"module top();\n{F}  for (genvar i = 1; i < 3; i++) begin : g\n    localparam P = f(i);\n  end\nendmodule",
's25_two_inst':f"module c #(parameter W = 1) ();\n{F}  localparam P = f(W);\nendmodule\nmodule top();\n  c #(.W(2)) u1();\n  c #(.W(5)) u2();\nendmodule",
's26_parent_twice':f"module c #(parameter W = 1) ();\n{F}  localparam P = f(W);\nendmodule\nmodule m();\n  c #(.W(4)) u();\nendmodule\nmodule top();\n  m a();\n  m b();\nendmodule",
's27_auto':f"module top();\n{F.replace('function integer','function automatic integer')}  localparam P = f(3);\nendmodule",
's28_modparam_in_fn':"module top #(parameter W = 4) ();\n  function integer f(input integer x);\n    integer t; t = W * x; f = t;\n  endfunction\n  localparam P = f(3);\nendmodule",
's29_pkgparam_in_fn':"package q;\n  localparam W = 4;\nendpackage\nmodule top();\n  function integer f(input integer x);\n    integer t; t = q::W * x; f = t;\n  endfunction\n  localparam P = f(3);\nendmodule",
's30_modparam_add':"module top #(parameter W = 4) ();\n  function integer f(input integer x);\n    integer t; t = W - 1; f = t + 0;\n  endfunction\n  localparam P = f(3);\nendmodule",
's31_ranged_lp':f"module top();\n{F}  localparam [7:0] P = f(3);\nendmodule",
's32_signed_lp':f"module top();\n{F}  localparam signed P = f(3);\nendmodule",
's33_param_arg':f"module top #(parameter W = 3) ();\n{F}  localparam P = f(W);\nendmodule",
's34_f2_untyped':f"module top();\n{F2}  localparam P = f2(3);\nendmodule",
's35_f2_override':f"module c #(parameter P = 1) ();\nendmodule\nmodule top();\n{F2}  c #(.P(f2(3))) u();\nendmodule",
's36_f2_typed':f"module top();\n{F2}  parameter int P = f2(3);\nendmodule",
's37_f2_child_default':f"module c #(parameter W = 3) ();\n{F2}  localparam P = f2(W);\nendmodule\nmodule top();\n  c u();\nendmodule",
}
for k,v in S.items(): cell('S',k,v)
