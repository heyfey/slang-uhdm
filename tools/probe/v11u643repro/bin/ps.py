import os,sys
root=sys.argv[1]
PKG='package p;\n  localparam int unsigned W = 10;\nendpackage\n'
MID='''module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
'''
def dut(hdr='', body='', inst='  mid u_mid (.y(y));\n', ports='output logic [31:0] y'):
    return f'module dut {hdr}({ports});\n{body}{inst}endmodule\n'
cells={}
cells['q01_parent_body_localparam_before']=PKG+MID+dut(body='  localparam int unsigned W = 7;\n')
cells['q03_parent_variable']=PKG+MID+dut(body='  logic [31:0] W;\n  assign W = 7;\n')
cells['q05_parent_function']=PKG+MID+dut(body='  function automatic int W();\n    return 7;\n  endfunction\n')
cells['q06_parent_port']=PKG+MID+dut(ports='input logic [31:0] W, output logic [31:0] y')
cells['q07_parent_genblk_sibling']=PKG+MID+dut(body='  if (1) begin : g\n    localparam int unsigned W = 7;\n  end\n')
cells['q07b_parent_genblk_containing']=PKG+MID+dut(inst='  if (1) begin : g\n    localparam int unsigned W = 7;\n    mid u_mid (.y(y));\n  end\n')
cells['q11_two_parents']=PKG+MID+'''module mid2 (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ',ports='output logic [31:0] y, output logic [31:0] y2',inst='  mid u_a (.y(y));\n  mid2 u_b (.y(y2));\n')
cells['q11b_two_parents_order']=PKG+MID+'''module mid2 (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ',ports='output logic [31:0] y, output logic [31:0] y2',inst='  mid2 u_b (.y(y2));\n  mid u_a (.y(y));\n')
cells['q14_parent_W_logic4']=PKG+MID+dut(hdr='#(parameter logic [3:0] W = 2) ')
cells['q14b_parent_W_untyped']=PKG+MID+dut(hdr='#(parameter W = 7) ')
cells['q14c_parent_W_string']=PKG+MID+dut(hdr='#(parameter string W = "x") ')
cells['q19_child_untyped_shadow']=PKG+'''module mid import p::*; #(parameter W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ')
cells['q19b_import_untyped']='package p;\n  localparam W = 10;\nendpackage\n'+MID+dut(hdr='#(parameter int unsigned W = 7) ')
cells['q20_two_shadows_parent_one']='package p;\n  localparam int unsigned W = 10;\n  localparam int unsigned X = 20;\nendpackage\n'+'''module mid import p::*; #(parameter int unsigned W = 9, parameter int unsigned X = 19) (output logic [31:0] y);
  assign y = W + X;
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ')
cells['q23_parent_enum_literal']=PKG+MID+dut(body='  typedef enum {W, Z} e_t;\n')
cells['q24_parent_W_overridden_by_top']=PKG+MID+'''module mid3 #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
module dut (output logic [31:0] y);
  mid3 #(.W(5)) u (.y(y));
endmodule
'''
cells['q25_child_inst_overridden_by_named_parent']=PKG+MID+dut(hdr='#(parameter int unsigned W = 7) ',inst='  mid #(.W(W)) u_mid (.y(y));\n')
cells['q26_parent_W_unrelated_value_name']=PKG+MID+dut(hdr='#(parameter int unsigned V = 7) ',body='  localparam int unsigned W = V + 1;\n')
cells['q27_child_in_genfor_parent_named']=PKG+MID+dut(hdr='#(parameter int unsigned W = 7) ',ports='output logic [31:0] y [2]',inst='  for (genvar i = 0; i < 2; i++) begin : g\n    mid u_mid (.y(y[i]));\n  end\n')
cells['q28_import_pkg_parameter_not_localparam']='package p;\n  parameter int unsigned W = 10;\nendpackage\n'+MID+dut(hdr='#(parameter int unsigned W = 7) ')
cells['q29_child_body_param_parent_named']=PKG+'''module mid (output logic [31:0] y);
  import p::*;
  parameter int unsigned W = 9;
  assign y = W;
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ')
cells['q30_parent_import_other_pkg_name_not_W']='package p;\n  localparam int unsigned W = 10;\nendpackage\npackage q;\n  localparam int unsigned V = 3;\nendpackage\n'+MID+dut(hdr='import q::*; ')
cells['q31_parent_pkg_explicit_import_W_from_q']='package p;\n  localparam int unsigned W = 10;\nendpackage\npackage q;\n  localparam int unsigned W = 3;\nendpackage\n'+MID+dut(hdr='import q::W; ')
cells['q32_child_reads_W_in_range']=PKG+'''module mid import p::*; #(parameter int unsigned W = 9) (output logic [W:0] y);
  assign y = '0;
endmodule
'''+dut(hdr='#(parameter int unsigned W = 7) ',ports='output logic [9:0] y')
for k,v in cells.items():
    os.makedirs(f'{root}/{k}',exist_ok=True)
    open(f'{root}/{k}/dut.sv','w').write(v)
print(len(cells))
