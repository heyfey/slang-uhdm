module m (input [3:0] a, output [3:0] b, output [3:0] c);
	assign b = a;
	wire \e$x  = 1'b0;
	assign c = ~a;
endmodule
