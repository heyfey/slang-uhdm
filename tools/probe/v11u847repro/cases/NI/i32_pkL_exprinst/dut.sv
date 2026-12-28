package pk;
  typedef logic t_t;
endpackage
module c;
  wire a, b;
  wire pk::t_t dv = a & b;
endmodule
module top;
  c u1 ();
  c u2 ();
endmodule
