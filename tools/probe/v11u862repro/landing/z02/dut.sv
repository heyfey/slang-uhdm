module top(input clk, input [3:0] a, input b, output [3:0] y, output z);
  wire [3:0] a;
  wire [3:0] y = a ^ {4{b}};
  reg z;
  wire t;
  assign t = a[0] & b;
  always @(posedge clk) z <= t | a[3];
endmodule
