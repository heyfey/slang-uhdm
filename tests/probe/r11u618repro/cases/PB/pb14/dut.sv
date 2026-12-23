package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = 4 + 6;
endpackage
package q;
  import p::*;
  typedef logic [W + 0-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
