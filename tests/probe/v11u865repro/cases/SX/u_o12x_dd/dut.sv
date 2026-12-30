// § dpXzHexKeeps865v
module m (input clk_i, output reg [3:0] o);
	parameter 	iv	= 4'd3;
	initial o = iv;
endmodule
module top(input clk);
	wire [3:0] o;
	defparam u.iv	= 9'o12x;
	m u(.clk_i(clk), .o(o));
endmodule
