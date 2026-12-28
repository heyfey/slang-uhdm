package pk;
  typedef logic [3:0] t_t;
endpackage
module top (input pk::t_t d, output pk::t_t q);
  wire pk::t_t w;
  assign w = d;
  assign q = w;
endmodule
