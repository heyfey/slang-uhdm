module m #(parameter W = 4) (input [3:0] a, output [3:0] y);
  wire [W-1:0] a;
  assign y = a;
endmodule
