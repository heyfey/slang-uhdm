module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  logic [1:0] p;
  m1 u[1:0] (p, y[1:0]);
endmodule
