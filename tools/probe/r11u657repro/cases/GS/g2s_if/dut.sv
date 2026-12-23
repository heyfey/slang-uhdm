package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  if (1) begin : gi
    logic [$bits(pk::alias_t)-4'd1:0] v;
    assign v = d_i;
    assign q_o = v;
  end
endmodule
