module top(a, b, y);
  input signed [3:0] a, b;
  wire [3:0] a;
  wire signed [3:0] b;
  output [3:0] y;
  assign y = a + b;
endmodule
