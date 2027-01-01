module m (input [3:0] a, output [3:0] b, output [3:0] c);
	assign b = a;	assign c = ~a;
endmodulemodule top;	wire [3:0] a, b, c;	m u (a, b, c);endmodule
