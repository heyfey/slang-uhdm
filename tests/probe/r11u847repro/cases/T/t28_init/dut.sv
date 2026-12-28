package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  pk::t_t v = 1'b0;
  always_comb q = d ^ v;
endmodule
