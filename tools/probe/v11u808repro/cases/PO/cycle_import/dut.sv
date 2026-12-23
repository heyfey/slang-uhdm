package b;
  import a::*;
  parameter int B = 2;
endpackage
package a;
  import b::*;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = a::A + b::B;
endmodule
