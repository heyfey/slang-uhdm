package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  t_t [1:0] x;
  assign x = {a, a};
  assign b = x[1];
endmodule
