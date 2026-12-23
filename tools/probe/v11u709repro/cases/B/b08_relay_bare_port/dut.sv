module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t map_i, output logic o);
  assign o = ^map_i;
endmodule
module ch #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t [1:0] map_i, output logic o);
  gc #(.rule_t(rule_t)) u (.map_i(map_i[0]), .o);
endmodule
module dut (input logic [5:0] m, output logic o);
  ch u (.map_i(m), .o);
endmodule
