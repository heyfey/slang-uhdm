package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top (input q::t i, output q::t o, input q::t i2, output q::t o2);
  assign o = i;
  assign o2 = i2;
endmodule
