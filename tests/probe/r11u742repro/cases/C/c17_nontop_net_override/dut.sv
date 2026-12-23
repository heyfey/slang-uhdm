package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; #(parameter int K = 1) (input logic [3:0] a, output logic [3:0] b);
  t_t x;
  assign x = a;
  assign b = x;
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf #(.K(2)) u (.a(a), .b(b));
endmodule
