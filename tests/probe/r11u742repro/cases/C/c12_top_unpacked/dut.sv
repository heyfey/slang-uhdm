package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  t_t x [2];
  assign x[0] = a;
  assign x[1] = a;
  assign b = x[1];
endmodule
