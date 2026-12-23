package p;
  typedef int unsigned u_t;
  localparam u_t W = 4 + 4;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
