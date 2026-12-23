module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = logic [1:0]) (input rule_t [1:0] map_i, output logic o);
  assign o = map_i[0][0];
endmodule
module ch #(parameter int unsigned W = 1, parameter type idx_t = logic [W-1:0]) (input logic [3:0] map_i, output logic o);
  typedef struct packed { idx_t idx; logic s; } r_t;
  gc #(.rule_t(r_t)) u (.map_i, .o);
endmodule
module dut (input logic [3:0] map_i, output logic o);
  ch u (.map_i, .o);
endmodule
