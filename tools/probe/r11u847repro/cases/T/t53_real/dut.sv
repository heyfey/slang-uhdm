package pk;
  typedef real t_t;
endpackage

module top (input logic d, output logic q);
  pk::t_t r;
  initial r = 1.0;
  assign q = d;
endmodule
