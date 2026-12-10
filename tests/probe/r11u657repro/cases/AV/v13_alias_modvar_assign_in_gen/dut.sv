package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  pk::alias_t v;
  if (1) begin : g
    assign v = d_i;
  end
  assign q_o = v;
endmodule
