module m1 #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top (input logic [1:0] a, b, output logic [1:0] y);
  m1 #(.W(1)) u[1:0] (.a(a[1:0] & b[1:0]), .y(y[1:0]));
endmodule
