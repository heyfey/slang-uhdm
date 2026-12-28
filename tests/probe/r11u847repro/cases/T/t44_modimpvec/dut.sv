package pk;
  typedef logic [3:0] t_t;
endpackage

module top import pk::*; (input logic d, output logic q);
  t_t v;
  assign v = d;
  assign q = v;
endmodule
