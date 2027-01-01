`define M(x) assign x = a;
module m (input [3:0] a, output [3:0] b, output [3:0] c);
	// comment
	`M(b)
	assign c = ~a;
endmodule
