package pk;
  typedef struct packed { logic [2:0] idx; logic s; } ov_t;
endpackage
module gc #(parameter int unsigned W = 2, parameter type idx_t = logic [W-1:0],
  parameter type rule_t = struct packed { idx_t idx; logic s; }) (input rule_t [1:0] map_i, output logic o);
  if (W > 1) begin : g
    rule_t r;
    assign o = ^map_i ^ ^r;
  end
endmodule
module dut (input logic [7:0] m, output logic o);
  gc #(.rule_t(pk::ov_t)) u (.map_i(m), .o);
endmodule
