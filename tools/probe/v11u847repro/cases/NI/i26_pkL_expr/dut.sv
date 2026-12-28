package pk;
  typedef logic t_t;
endpackage
module top;
  wire a, b;
  wire pk::t_t dv = a & b;
endmodule
