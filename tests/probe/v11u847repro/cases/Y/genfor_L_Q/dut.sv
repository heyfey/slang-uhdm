package pk;
  typedef logic t_t;
endpackage
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    pk::t_t dv;
  end
endmodule
