module m2 #(parameter W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = a & {W{b}};
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  m2 #(.W(1)) u[1:0] (a[1:0], b[1:0], y[1:0]);
endmodule
