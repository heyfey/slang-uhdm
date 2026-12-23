module gc #(parameter int unsigned W = 2, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0].idx[0];
endmodule
module ch #(parameter int unsigned W = 2, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o);
  gc #(.rule_t(rule_t)) u (.map_i, .o);
endmodule
module top2 #(parameter int unsigned W = 2, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o);
  ch #(.rule_t(rule_t)) c (.map_i, .o);
endmodule
module dut (input logic [7:0] m, output logic o);
  top2 t (.map_i(m), .o);
endmodule
