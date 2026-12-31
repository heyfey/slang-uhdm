package p;
  typedef logic [1:0] a_t;
`include "t.vh"
  typedef logic [3:0] c_t;
endpackage
module top;
  import p::*;
  a_t x; b_t y; c_t z;
endmodule
