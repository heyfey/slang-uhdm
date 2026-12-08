package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module child import q::*; (input t i, output t o);
  assign o = i;
endmodule
module top import q::*; (input t i, output t o, output t o2);
  child a(.i(i), .o(o));
  child b(.i(i), .o(o2));
endmodule
