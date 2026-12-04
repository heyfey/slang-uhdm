// control: the package's own computed parameter
package q;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
