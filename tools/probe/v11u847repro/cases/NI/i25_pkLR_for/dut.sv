package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    wire pk::t_t dv = 4'h3;
  end
endmodule
