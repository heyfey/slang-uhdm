package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    wire pk::t_t dv;
  end
endmodule
