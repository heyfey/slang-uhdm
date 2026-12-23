package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = N >> 7;
endpackage
package q;
  
  typedef logic [p::W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
