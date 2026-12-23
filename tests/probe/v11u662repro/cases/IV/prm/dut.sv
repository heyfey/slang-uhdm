module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  localparam L = 2;
  m1 u[L-1:0] (a[L-1:0], y[L-1:0]);
endmodule
