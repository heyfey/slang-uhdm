package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
endpackage
package q;
  import p::*;
  typedef struct packed { logic [W-1:0] a; logic b; } t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
