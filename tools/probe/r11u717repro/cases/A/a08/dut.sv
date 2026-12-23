package p;
  parameter int W = 8;
  typedef logic [W-1:0][3:0] t_t;
  parameter t_t D = '0;
endpackage
module top (input logic [7:0] a, output logic [7:0] b);
  assign b = a;
endmodule
