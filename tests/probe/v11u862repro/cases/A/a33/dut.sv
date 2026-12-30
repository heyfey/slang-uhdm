module m #(parameter W = 4) (input [W-1:0] a, output [W-1:0] y);
  wire [3:0] a;
  assign y = a;
endmodule
module top(input [3:0] i, output [3:0] o);
  m #(4) u(.a(i), .y(o));
endmodule
