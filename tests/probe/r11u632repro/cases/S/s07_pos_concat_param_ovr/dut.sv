module innerp #(parameter W = 16) (input logic [W-1:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [7:0] r1, input logic [7:0] r2, output logic [7:0] y);
  innerp #(16) u({r2, r1}, y);
endmodule
