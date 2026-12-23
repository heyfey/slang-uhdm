package c;
  localparam int X = 4;
  typedef z::t zt;
  typedef y::t yt;
endpackage
package z;
  typedef logic [3:0] t;
endpackage
package y;
  typedef logic [2:0] t;
endpackage
module top(output int o);
  assign o = c::X;
endmodule
