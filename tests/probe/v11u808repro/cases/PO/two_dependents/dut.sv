package c;
  parameter int C = a::A + 3;
endpackage
package b;
  parameter int B = a::A + 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B + c::C;
endmodule
