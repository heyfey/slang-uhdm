package b;
  parameter int B = 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top import b::*, a::*; (output int o);
  assign o = B + A;
endmodule
