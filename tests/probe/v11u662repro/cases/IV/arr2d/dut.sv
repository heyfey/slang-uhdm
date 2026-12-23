module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  m1 u[1:0][1:0] (a[3:0], y[3:0]);
endmodule
