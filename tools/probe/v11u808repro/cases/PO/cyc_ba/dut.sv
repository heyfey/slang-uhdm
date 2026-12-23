package b;
  import a::*;
  parameter int B = A + 1;
endpackage
package a;
  import b::*;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
