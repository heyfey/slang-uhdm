package x;
  parameter int X = 7;
endpackage
package b;
  parameter int B = a::A + 1;
endpackage
package y;
  parameter int Y = 8;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B + x::X + y::Y;
endmodule
