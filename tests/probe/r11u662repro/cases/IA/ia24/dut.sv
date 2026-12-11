module m1 #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top (input logic [1:0] a, output logic [1:0] y);
  m1 #(1) u[1:0] (a['d1:'d0], y['d1:'d0]);
endmodule
