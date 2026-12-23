module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output idx_t idx_o);
  assign idx_o = map_i[0].idx;
endmodule
module ch #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output idx_t idx_o);
  for (genvar i = 0; i < 1; i++) begin : g
    gc #(.rule_t(rule_t), .idx_t(idx_t)) u (.map_i, .idx_o);
  end
endmodule
module dut (input logic [3:0] map_i, output logic idx_o);
  ch u (.map_i, .idx_o);
endmodule
