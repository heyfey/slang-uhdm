package p;
  parameter int W = 4;
  parameter int V = 2;
  typedef logic [p::W:1] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  t_t x;
  assign x = a;
  assign b = x;
endmodule
