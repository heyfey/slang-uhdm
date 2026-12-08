package p;
  localparam int unsigned N = 1024;
  localparam int W = N >> 7;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
