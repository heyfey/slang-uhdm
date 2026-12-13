module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input logic [7:0] map_i, output logic o);
  rule_t r;
  always_comb r = map_i[3:0];
  assign o = r[0];
endmodule
module dut (input logic [7:0] m, output logic o);
  gc #(.rule_t(logic [3:0])) u (.map_i(m), .o);
endmodule
