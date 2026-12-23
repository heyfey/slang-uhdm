package c;
  import b::*;
  parameter int C = B + 1;
endpackage
package b;
  import a::*;
  parameter int B = A + 1;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = c::C;
endmodule
