package p;
  localparam W = 8.0 > 1.0 ? 8 : 4;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
