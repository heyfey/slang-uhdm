module m (input [3:0] a, output [3:0] b, output [3:0] c);
	for (genvar i = 0; i < 3; i++) begin : g		wire t = a[i];	end
	assign b = a;	assign c = ~a;
endmodule
