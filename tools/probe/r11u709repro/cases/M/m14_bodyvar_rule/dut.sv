module gc #(parameter int unsigned W = 1, parameter type a_t = logic, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; a_t s; }) (input rule_t [1:0] map_i, output idx_t idx_o);
  rule_t r;
  always_comb r = map_i[0];
  assign idx_o = r.idx;
endmodule
module dut (input logic [3:0] map_i, output logic idx_o);
  typedef struct packed { logic idx; logic s; } r_t;
  gc #(.rule_t(r_t)) u (.map_i, .idx_o);
endmodule
