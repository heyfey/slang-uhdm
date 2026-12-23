package b;
  parameter int B = 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B + a::A;
endmodule
