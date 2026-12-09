package p;
  parameter int W = 32;
  typedef logic [W-1:0] t_v;
endpackage
module dut(input logic [31:0] a, output logic [31:0] y);
  p::t_v [1:0] x;
  assign x[0] = a;
  assign x[1] = a;
  assign y = x[0];
endmodule
