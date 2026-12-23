package c;
  localparam int X = z::K + 2;
endpackage
package z;
  localparam int K = 3;
endpackage
package y;
  localparam int K = 2;
endpackage
module top(output int o);
  assign o = 5;
endmodule
