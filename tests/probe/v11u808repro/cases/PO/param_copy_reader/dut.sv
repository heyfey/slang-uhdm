package b;
  import a::*;
  parameter int B = A * 2;
endpackage
package a;
  parameter int A = 3;
endpackage
module top import b::*; (output int o);
  assign o = B;
endmodule
