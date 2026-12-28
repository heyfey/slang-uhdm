package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  always_comb begin : b
    pk::t_t x;
    x = d;
    q = x;
  end
endmodule
