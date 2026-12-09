package p;
  parameter int W = 32;
endpackage
typedef logic [p::W-1:0] t_v;
module dut(input logic [31:0] a, output logic [31:0] y);
  t_v [1:0] x;
  assign x[0] = a;
  assign x[1] = a;
  assign y = x[0];
endmodule
