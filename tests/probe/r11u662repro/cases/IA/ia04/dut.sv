module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top #(parameter N = 2) (input logic [1:0] a, output logic [1:0] y);
  m1 u[N-1:0] (a[N-1:0], y[N-1:0]);
endmodule
