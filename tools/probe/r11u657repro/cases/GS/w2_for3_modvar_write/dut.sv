package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  pk::alias_t v [3];
  pk::alias_t w;
  for (genvar i = 0; i < 1; i++) begin : gf
    assign w = d_i + 4'd1;
  end
  assign q_o = w;
endmodule
