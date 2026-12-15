package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic c, input logic [3:0] a, output logic [3:0] b);
  t_t q;
  always_ff @(posedge c) q <= a;
  assign b = q;
endmodule
