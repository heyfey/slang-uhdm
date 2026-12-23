package d;
  parameter int D = c::C + b::B + a::A;
endpackage
package c;
  parameter int C = 3;
endpackage
package a;
  parameter int A = 1;
endpackage
package b;
  parameter int B = 2;
endpackage
module top(output int o);
  assign o = d::D;
endmodule
