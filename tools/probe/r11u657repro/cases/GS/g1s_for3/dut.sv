package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  for (genvar i = 0; i < 3; i++) begin : gf
    logic [$bits(pk::alias_t)-4'd1:0] v;
    assign v = d_i;
  end
  assign q_o = gf[2].v;
endmodule
