package pk;
  typedef logic t_t;
endpackage

module top import pk::*; (input logic d, output logic q);
  always_comb begin : b
    t_t x;
    x = d;
    q = x;
  end
endmodule
