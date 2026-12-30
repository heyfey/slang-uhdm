// § dpXzBinAsWritten865v
module m (input clk_i, output reg [3:0] o);
	parameter logic	iv	= 4'b0;
	initial o = iv;
endmodule
module top(input clk);
	wire [3:0] o;
	defparam u.iv	= 4'bx01z;
	m u(.clk_i(clk), .o(o));
endmodule
