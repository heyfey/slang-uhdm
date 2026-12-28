package pk;
  typedef logic t_t;
endpackage

module top import pk::*; (input logic d, output logic q);
  t_t v;
  assign v = d;
  assign q = v;
endmodule
