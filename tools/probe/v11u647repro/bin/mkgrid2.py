import os, sys
root = sys.argv[1]
TY = '''typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
'''
def w(g, n, body, ports='input bk_t x, input logic [1:0] k, output logic [5:0] y', extra=''):
    d = os.path.join(root, g, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(TY + extra + f'''module m #(parameter int K = 2) ({ports});
{body}endmodule
module dut ({ports});
  m u (.*);
endmodule
''')
P2 = 'input bk_t x, input logic [1:0] k, output logic [1:0][5:0] y'
S = 'module s (input logic [5:0] a, output logic [5:0] b);\n  assign b = a;\nendmodule\n'
w('VB', 'b01_ifgen_signal', '  if (K > 1) begin : gi\n    assign y = x.ent[k+1].lo[5:0];\n  end\n')
w('VB', 'b02_ifgen_literal', '  if (K > 1) begin : gi\n    assign y = x.ent[2-1].lo[5:0];\n  end\n')
w('VB', 'b03_ifgen_param', '  if (K > 1) begin : gi\n    assign y = x.ent[K-1].lo[5:0];\n  end\n')
w('VB', 'b04_genfor_always_param', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    always_comb y[d-2] = x.ent[K-1].lo[5:0];\n  end\n', ports=P2)
w('VB', 'b05_modlevel_portconn_param', '  s us (.a(x.ent[K-1].lo[5:0]), .b(y));\n', extra=S)
w('VB', 'b06_modlevel_portconn_signal', '  s us (.a(x.ent[k+1].lo[5:0]), .b(y));\n', extra=S)
w('VB', 'b07_genfor_signal', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign y[d-2] = x.ent[k+d-2].lo[5:0];\n  end\n', ports=P2)
w('VB', 'b08_genfor_ifgen_genvar', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    if (1) begin : gi\n      assign y[d-2] = x.ent[d-2].lo[5:0];\n    end\n  end\n', ports=P2)
w('VB', 'b09_casegen_signal', '  case (K)\n    2: begin : gc\n      assign y = x.ent[k+1].lo[5:0];\n    end\n    default: begin : gd\n      assign y = 6\'d0;\n    end\n  endcase\n')
w('VB', 'b10_genfor_localparam_blk', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    localparam int J = d;\n    assign y[d-2] = x.ent[J-2].lo[5:0];\n  end\n', ports=P2)
w('VB', 'b11_genfor_portconn_signal', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    s us (.a(x.ent[k+1].lo[5:0]), .b(y[d-2]));\n  end\n', ports=P2, extra=S)
w('VB', 'b12_genfor_param_ctrl_fill', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign y[d-2] = k[0] ? x.ent[K-1].lo[5:0] : \'0;\n  end\n', ports=P2)
w('VB', 'b13_lhs_fill', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign q.ent[d-2].lo[5:0] = \'1;\n  end\n', ports='input logic [1:0] k, output bk_t q')
w('VB', 'b14_lhs_rhs_fill', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign q.ent[d-2].lo[5:0] = {4\'d0, k} & \'1;\n  end\n', ports='input logic [1:0] k, output bk_t q')
w('VB', 'b15_lhs_ctrl', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign q.ent[d-2].lo[5:0] = {4\'d0, k};\n  end\n', ports='input logic [1:0] k, output bk_t q')
w('VB', 'b16_modlevel_signal_fill_and', '  assign y = x.ent[k+1].lo[5:0] & \'1;\n')
w('VB', 'b17_modlevel_signal_ctrl_and', '  assign y = x.ent[k+1].lo[5:0] & 6\'h3f;\n')
w('VB', 'b18_genfor_nested_op_fill', '  for (genvar d = 2; d <= 3; d++) begin : gl\n    assign y[d-2] = k[0] ? x.ent[d-2+1].lo[5:0] : \'0;\n  end\n', ports=P2)
