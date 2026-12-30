module m #(parameter W = 4) (input [W-1:0] a, output [7:0] y);
  wire [7:0] a;
  assign y = a;
endmodule
module top(input [7:0] i, output [7:0] o);
  m #(8) u(.a(i), .y(o));
endmodule
