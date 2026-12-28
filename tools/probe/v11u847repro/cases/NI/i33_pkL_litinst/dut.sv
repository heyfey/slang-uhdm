package pk;
  typedef logic t_t;
endpackage
module c;
  wire pk::t_t dv = 1'b1;
endmodule
module top;
  c u1 ();
  c u2 ();
endmodule
