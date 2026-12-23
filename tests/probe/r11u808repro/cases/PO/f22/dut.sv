package a;
  import b::*;
  localparam int X = 3;
endpackage
package b;
  localparam int K = 3;
endpackage
module top(output int o);
  assign o = 5;
endmodule
