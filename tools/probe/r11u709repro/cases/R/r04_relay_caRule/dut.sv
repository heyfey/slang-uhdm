module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output rule_t o);
  assign o = map_i[0];
endmodule
module ch #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output rule_t o);
  gc #(.rule_t(rule_t), .idx_t(idx_t)) u (.map_i, .o);
endmodule
module dut (input logic [3:0] map_i, output logic [1:0] o);
  ch u (.map_i, .o);
endmodule
