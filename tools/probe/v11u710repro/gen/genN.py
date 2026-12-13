import os,sys
D=sys.argv[1]
P='''package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
'''
T="module top (input logic [5:0] d, output pk::s_t [1:0] o);\n  child u (.d, .o);\nendmodule\n"
cells={
'c_base': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o = d;\nendmodule\n"+T,
'c_inout': "module child (input logic [5:0] d, inout pk::s_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, inout pk::s_t [1:0] o);\n  child u (.d, .o);\nendmodule\n",
'c_input_read': "module child (input pk::s_t [1:0] d, output logic [5:0] o);\n  assign o = d;\nendmodule\nmodule top (input pk::s_t [1:0] d, output logic [5:0] o);\n  child u (.d, .o);\nendmodule\n",
'c_nonansi': "module child (d, o);\n  input logic [5:0] d;\n  output pk::s_t [1:0] o;\n  assign o = d;\nendmodule\n"+T,
'c_nonansi_var': "module child (d, o);\n  input logic [5:0] d;\n  output var pk::s_t [1:0] o;\n  assign o = d;\nendmodule\n"+T,
'c_unconnected': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, output logic x);\n  child u (.d, .o());\n  assign x = 1'b0;\nendmodule\n",
'c_absent': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, output logic x);\n  child u (.d);\n  assign x = 1'b0;\nendmodule\n",
'c_inst_array': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, output pk::s_t [1:0] o [2]);\n  child u [1:0] (.d(d), .o(o));\nendmodule\n",
'c_unpacked_dim': "module child (input logic [5:0] d, output pk::s_t o [2]);\n  assign o[0] = d[2:0];\n  assign o[1] = d[5:3];\nendmodule\nmodule top (input logic [5:0] d, output pk::s_t o [2]);\n  child u (.d, .o);\nendmodule\n",
'c_type_param': "module child #(type T = pk::s_t) (input logic [5:0] d, output T [1:0] o);\n  assign o = d;\nendmodule\n"+T,
'c_wire_kw': "module child (input logic [5:0] d, output wire pk::s_t [1:0] o);\n  assign o = d;\nendmodule\n"+T,
'c_gen_assign': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  if (1) begin : g\n    assign o = d;\n  end\nendmodule\n"+T,
'c_elem_assign_gen': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  for (genvar i = 0; i < 2; i++) begin : g\n    assign o[i] = d[3*i +: 3];\n  end\nendmodule\n"+T,
'c_member_assign': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o[0].a = d[0];\n  assign o[0].b = d[2:1];\n  assign o[1] = d[5:3];\nendmodule\n"+T,
'c_enum_arr': "module child (input logic [3:0] d, output pk::e_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [3:0] d, output pk::e_t [1:0] o);\n  child u (.d, .o);\nendmodule\n",
'c_two_inst_diff': "module child #(parameter int N = 2) (input logic [3*N-1:0] d, output pk::s_t [N-1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, output pk::s_t [1:0] o, output pk::s_t [2:0] p);\n  child u (.d, .o);\n  child #(.N(3)) v (.d({d, 3'b0}), .o(p));\nendmodule\n",
'c_modport': "interface ifc;\n  pk::s_t [1:0] v;\n  modport mp (output v);\nendinterface\nmodule child (input logic [5:0] d, ifc.mp p);\n  assign p.v = d;\nendmodule\nmodule top (input logic [5:0] d, output pk::s_t [1:0] o);\n  ifc i ();\n  child u (.d, .p(i));\n  assign o = i.v;\nendmodule\n",
'c_parent_net': "module child (input logic [5:0] d, output pk::s_t [1:0] o);\n  assign o = d;\nendmodule\nmodule top (input logic [5:0] d, output logic [5:0] x);\n  pk::s_t [1:0] w;\n  child u (.d, .o(w));\n  assign x = w;\nendmodule\n",
'c_out_and_read': "module child (input logic [5:0] d, output pk::s_t [1:0] o, output logic r);\n  assign o = d;\n  assign r = o[1].a;\nendmodule\nmodule top (input logic [5:0] d, output pk::s_t [1:0] o, output logic r);\n  child u (.d, .o, .r);\nendmodule\n",
}
for n,b in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    open(f"{D}/{n}/dut.sv","w").write(P+b)
