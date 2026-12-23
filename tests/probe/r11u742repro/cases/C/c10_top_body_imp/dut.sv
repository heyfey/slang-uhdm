package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut (input logic [3:0] a, output logic [3:0] b);
  import p::*;
  t_t x;
  assign x = a;
  assign b = x;
endmodule
