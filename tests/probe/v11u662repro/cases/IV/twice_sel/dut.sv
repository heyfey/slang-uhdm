module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module mid (input logic [1:0] a, output logic [1:0] y);
  m1 u[1:0] (a[1:0], y);
endmodule
module top (input logic [1:0] a, output logic [3:0] y);
  mid m0(a, y[1:0]);
  mid m1i(a, y[3:2]);
endmodule
