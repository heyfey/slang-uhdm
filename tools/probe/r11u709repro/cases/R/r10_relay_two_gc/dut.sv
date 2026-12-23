module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0].idx;
endmodule
module ch #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output logic o, output logic p);
  gc #(.rule_t(rule_t)) u (.map_i, .o);
  gc #(.rule_t(rule_t)) v (.map_i, .o(p));
endmodule
module dut (input logic [3:0] map_i, output logic o, output logic p);
  ch u (.map_i, .o, .p);
endmodule
