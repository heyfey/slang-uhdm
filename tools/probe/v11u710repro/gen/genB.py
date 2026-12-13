import os,sys
D=sys.argv[1]
P='''package pk;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
'''
L='''module leaf (output logic [4:0] o);
  localparam logic [4:0] X = pk::sum(3);
  assign o = X;
endmodule
'''
cells={
'b_inst2': L+"module top (output logic [4:0] o0, o1);\n  leaf u0 (.o(o0));\n  leaf u1 (.o(o1));\nendmodule\n",
'b_inst3': L+"module top (output logic [4:0] o0, o1, o2);\n  leaf u0 (.o(o0));\n  leaf u1 (.o(o1));\n  leaf u2 (.o(o2));\nendmodule\n",
'b_gen_inst3': L+"module top (output logic [4:0] o [3]);\n  for (genvar i = 0; i < 3; i++) begin : g\n    leaf u (.o(o[i]));\n  end\nendmodule\n",
'b_gf3': "module top (output logic [4:0] o [3]);\n  for (genvar i = 0; i < 3; i++) begin : g\n    localparam logic [4:0] X = pk::sum(i + 1);\n    assign o[i] = X;\n  end\nendmodule\n",
'b_gf3_same': "module top (output logic [4:0] o [3]);\n  for (genvar i = 0; i < 3; i++) begin : g\n    localparam logic [4:0] X = pk::sum(2);\n    assign o[i] = X;\n  end\nendmodule\n",
'b_gen_reader': "module top (output logic [4:0] o);\n  localparam logic [4:0] X = pk::sum(2);\n  if (1) begin : g\n    assign o = X;\n  end\nendmodule\n",
'b_netdecl': "module top (output logic [4:0] o);\n  localparam logic [4:0] X = pk::sum(2);\n  wire [4:0] n = X;\n  assign o = n;\nendmodule\n",
'b_proc_reader': "module top (output logic [4:0] o, output logic [4:0] p);\n  localparam logic [4:0] X = pk::sum(2);\n  assign o = X;\n  always_comb p = X;\nendmodule\n",
'b_signed': "module top (output logic signed [4:0] o);\n  localparam logic signed [4:0] X = pk::sum(2);\n  assign o = X;\nendmodule\n",
'b_param_not_local': "module top #(parameter logic [4:0] X = pk::sum(2)) (output logic [4:0] o);\n  assign o = X;\nendmodule\n",
'b_two_params_same': "module top (output logic [4:0] o, p);\n  localparam logic [4:0] X = pk::sum(2);\n  localparam logic [4:0] Y = pk::sum(2);\n  assign o = X;\n  assign p = Y;\nendmodule\n",
'b_lit_same_value': "module top (output logic [4:0] o, p);\n  localparam logic [4:0] X = pk::sum(2);\n  assign o = X;\n  assign p = 5'd3;\nendmodule\n",
'b_inst2_ov': "module leaf #(parameter int unsigned K = 1) (output logic [4:0] o);\n  localparam logic [4:0] X = pk::sum(K);\n  assign o = X;\nendmodule\nmodule top (output logic [4:0] o0, o1, o2);\n  leaf #(.K(2)) u0 (.o(o0));\n  leaf #(.K(2)) u1 (.o(o1));\n  leaf #(.K(4)) u2 (.o(o2));\nendmodule\n",
'b_iface': "interface ifc;\n  localparam logic [4:0] X = pk::sum(2);\n  logic [4:0] v;\n  assign v = X;\nendinterface\nmodule top (output logic [4:0] o);\n  ifc i0 ();\n  ifc i1 ();\n  assign o = i0.v;\nendmodule\n",
}
for n,b in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    open(f"{D}/{n}/dut.sv","w").write(P+b)
