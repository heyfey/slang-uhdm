`define B
module m (input [3:0] a, output [3:0] b, output [3:0] c);
`ifdef X assign b = ~a; `elsif Y assign b = a + 1; `elsif B assign b = a; `else assign b = 0; `endif assign c = a;
endmodule
