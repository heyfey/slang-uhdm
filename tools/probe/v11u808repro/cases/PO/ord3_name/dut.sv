package d;
  import c::*;
  import b::*;
  import a::*;
  parameter int D = A + B + C;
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
