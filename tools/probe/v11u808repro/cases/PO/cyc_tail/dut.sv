package d;
  parameter int D = c::C;
endpackage
package c;
  import b::*;
  parameter int C = 3;
endpackage
package b;
  import c::*;
  parameter int B = 2;
endpackage
module top(output int o);
  assign o = d::D + b::B;
endmodule
