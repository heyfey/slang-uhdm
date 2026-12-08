package p;
  localparam int unsigned N = 1024;
  function automatic int f(int x); return x + 2; endfunction localparam int W = f(6);
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
