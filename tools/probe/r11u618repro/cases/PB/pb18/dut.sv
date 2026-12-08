package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
endpackage
package q;
  import p::*;
  localparam logic [W-1:0] X = 0;
  typedef logic [3:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i ^ X[3:0];
endmodule
