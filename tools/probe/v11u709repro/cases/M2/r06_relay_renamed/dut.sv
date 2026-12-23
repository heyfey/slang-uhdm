module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0].idx[0];
endmodule
module ch #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type r_t = struct packed { idx_t idx; logic s; }) (input r_t [1:0] map_i, output logic o);
  gc #(.rule_t(r_t)) u (.map_i, .o);
endmodule
module dut (input logic [5:0] m, output logic o);
  ch u (.map_i(m), .o);
endmodule
