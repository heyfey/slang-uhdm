package d;
  parameter int D = b::B + c::C;
endpackage
package c;
  parameter int C = a::A + 2;
endpackage
package b;
  parameter int B = a::A + 1;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = d::D;
endmodule
