package c;
  localparam int X = 4;
  typedef y::t yt;
endpackage
package y;
  typedef logic [2:0] t;
endpackage
module top(output int o);
  assign o = c::X;
endmodule
