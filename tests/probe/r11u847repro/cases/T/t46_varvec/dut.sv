package pk;
  typedef logic [3:0] t_t;
endpackage

module top (input logic d, output logic q);
  pk::t_t v;
  assign v = d;
  assign q = v;
endmodule
