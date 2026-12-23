package p;
  parameter int L = 16;
  parameter int W = L / 2;
endpackage
module top import p::*; (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
