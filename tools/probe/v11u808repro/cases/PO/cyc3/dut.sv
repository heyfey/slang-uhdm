package c;
  import b::*;
  parameter int C = 3;
endpackage
package b;
  import a::*;
  parameter int B = 2;
endpackage
package a;
  import c::*;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = a::A + b::B + c::C;
endmodule
