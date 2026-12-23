// control: the parameter is the package's own
package q;
  localparam int unsigned W = 10;
  typedef logic [W-1:0] t;
endpackage
module top import q::*; (input t i, output t o);
  assign o = i;
endmodule
