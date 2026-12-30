module m (input clk_i, output reg [3:0] o);
	parameter [3:0]	iv	= 5;
	initial o = iv;
endmodule
module top(input clk);
	wire [3:0] o;
	defparam u.iv	= 4'hz1;
	m u(.clk_i(clk), .o(o));
endmodule
