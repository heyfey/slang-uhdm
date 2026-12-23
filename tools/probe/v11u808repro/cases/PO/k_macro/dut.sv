`define USE(x) x
package b;
  parameter int B = `USE(a::A) + 1;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
