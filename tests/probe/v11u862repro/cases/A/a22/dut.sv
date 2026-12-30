module m(input [3:0] a, input [3:0] b, input [3:0] c, output [3:0] y);
  wire [3:0] a;
  wire [3:0] b;
  assign y = a & b & c;
endmodule
