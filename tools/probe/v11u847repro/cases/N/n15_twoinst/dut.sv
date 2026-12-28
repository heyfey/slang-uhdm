package pk;
  typedef logic [3:0] t_t;
endpackage
module c;
  wire pk::t_t dv;
endmodule
module top;
  c u1 ();
  c u2 ();
endmodule
