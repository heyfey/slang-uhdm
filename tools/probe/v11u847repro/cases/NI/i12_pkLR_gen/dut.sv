package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  if (1) begin : g
    wire pk::t_t dv = 4'h3;
  end
endmodule
