package a;
  localparam int X = 4;
  typedef b::t bt;
endpackage
package b;
  typedef logic [2:0] t;
  localparam int K = a::X;
endpackage
module top(output int o);
  assign o = b::K;
endmodule
