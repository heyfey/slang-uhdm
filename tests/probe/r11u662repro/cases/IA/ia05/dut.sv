module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [1:0] a, output logic [1:0] y);
  m1 u[1:0] (.a(a[1:0]), .y(y[1:0]));
endmodule
