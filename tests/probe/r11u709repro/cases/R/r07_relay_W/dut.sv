module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output idx_t idx_o);
  assign idx_o = map_i[0].idx;
endmodule
module ch #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output idx_t idx_o);
  gc #(.W(W), .rule_t(rule_t), .idx_t(idx_t)) u (.map_i, .idx_o);
endmodule
module dut (input logic [5:0] map_i, output logic [1:0] idx_o);
  ch #(.W(2)) u (.map_i, .idx_o);
endmodule
