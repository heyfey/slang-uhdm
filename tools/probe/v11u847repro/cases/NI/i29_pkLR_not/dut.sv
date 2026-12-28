package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  wire [3:0] a;
  wire pk::t_t dv = ~a;
endmodule
