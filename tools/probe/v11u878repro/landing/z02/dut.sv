// landing 878 z02: instance arrays of a defined module with whole, sliced and spread actuals
module cell1 (input a, input [1:0] b, output y);
  assign y = a ^ b[0] ^ b[1];
endmodule
module top (input [3:0] a, input [7:0] b, input [1:0] c, output [3:0] y);
  cell1 u [3:0] (.a(a), .b(b), .y(y));
  wire [1:0] y2;
  cell1 v [1:0] (.a(a[1:0]), .b(c), .y(y2));
  wire [2:0] y3;
  cell1 w [0:2] (a[2:0], b[5:0], y3);
endmodule
