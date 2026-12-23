package b;
  parameter int B0 = 2;
  parameter int B = b::B0 + 1;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B + a::A;
endmodule
