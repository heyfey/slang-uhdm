module m(input [3:0] a, b, output [3:0] y);
  wire [3:0] b;
  assign y = a & b;
endmodule
