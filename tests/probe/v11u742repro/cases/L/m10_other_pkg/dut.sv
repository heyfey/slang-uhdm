package q;
  parameter int QW = 4;
endpackage
package p;
  typedef logic [q::QW-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  t_t x;
  assign x = a;
  assign b = x;
endmodule
