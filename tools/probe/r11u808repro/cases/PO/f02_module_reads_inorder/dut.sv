package b;
  localparam int K = 3;
endpackage
package a;
  localparam int X = b::K;
endpackage
module top(output int o);
  assign o = a::X;
endmodule
