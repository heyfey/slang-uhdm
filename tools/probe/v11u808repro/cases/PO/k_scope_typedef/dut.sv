package b;
  typedef a::t_t bt;
  parameter int B = 2;
endpackage
package a;
  typedef logic [3:0] t_t;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
