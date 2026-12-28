package pk;
  typedef logic t_t;
endpackage
module top;
  import pk::t_t;
  for (genvar i = 0; i < 2; i++) begin : g
    t_t dv;
  end
endmodule
