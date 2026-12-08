package p;
  localparam W = 8 - 0;
  localparam V = W;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
  typedef logic [V-1:0] t2;
endpackage
module top import q::*; (input t i, output t2 o);
  assign o = i;
endmodule
