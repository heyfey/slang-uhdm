package b;
  localparam int K = 5;
endpackage
package a;
  localparam int X = b::K + 1;
endpackage
module top(output int o);
  assign o = a::X;
endmodule
