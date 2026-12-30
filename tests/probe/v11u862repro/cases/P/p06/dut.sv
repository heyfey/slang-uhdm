module m #(parameter W = 4) (input [W-1:0] a, output [W-1:0] y);
  wire [W-1:0] a;
  assign y = a;
endmodule
module top(input [7:0] i, output [7:0] o1, output [3:0] o2);
  m #(8) u1(.a(i), .y(o1));
  m #(4) u2(.a(i[3:0]), .y(o2));
endmodule
