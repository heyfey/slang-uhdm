package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
parameter logic [p::W-1:0] P = 0;
module top(input logic [7:0] a, output logic [7:0] b);
  assign b = a ^ P;
endmodule
