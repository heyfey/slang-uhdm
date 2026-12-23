module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  m1 u[1:0] (a[1:0] | 2'b01, y[1:0]);
endmodule
