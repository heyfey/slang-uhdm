`define INV(x) ~x
module m (input [3:0] a, output [3:0] b, output [3:0] c);
	assign b = a;	assign c = `INV(a);
endmodule
