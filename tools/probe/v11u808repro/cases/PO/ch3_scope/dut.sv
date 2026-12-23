package c;
  parameter int C = b::B + 1;
endpackage
package b;
  parameter int B = a::A + 1;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = c::C;
endmodule
