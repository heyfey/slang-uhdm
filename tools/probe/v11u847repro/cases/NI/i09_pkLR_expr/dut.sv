package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  wire a;
  wire pk::t_t dv = {4{a}};
endmodule
