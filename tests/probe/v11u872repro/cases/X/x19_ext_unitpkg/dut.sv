package pk;
  typedef logic [1:0] t_t;
endpackage
extern module m import pk::*; (input t_t a);
module top;
  m i(.a(2'b0));
endmodule
