package a;
  localparam int X = b::K + 1;
endpackage
package b;
  localparam int K = 5;
endpackage
module top(output int o);
  assign o = a::X;
endmodule
