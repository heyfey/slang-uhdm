package p;
`include "all.svh"
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
