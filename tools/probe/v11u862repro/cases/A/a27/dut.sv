module m(input [3:0] a, input [3:0] b, output [3:0] y);
  wire [3:0] a;
  wire (strong0, weak1) [3:0] b = 4'd0;
  assign y = a;
endmodule
