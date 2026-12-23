package pk;
  typedef struct packed { logic [2:0] idx; logic s; } ov_t;
endpackage
module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t map_i, output idx_t o);
  assign o = map_i.idx;
endmodule
module dut (input logic [3:0] m, output logic [2:0] o);
  gc #(.rule_t(pk::ov_t), .idx_t(logic [2:0])) u (.map_i(m), .o);
endmodule
