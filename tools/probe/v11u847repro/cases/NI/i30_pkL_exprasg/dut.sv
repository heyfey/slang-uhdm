package pk;
  typedef logic t_t;
endpackage
module top;
  wire a, b, c;
  wire pk::t_t dv = a & b;
  assign dv = c;
endmodule
