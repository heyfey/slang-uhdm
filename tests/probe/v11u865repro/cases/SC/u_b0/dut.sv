// § dpScalarTok865v
module m (input clk_i, output reg o);
	parameter		w	= 1;
	parameter		iv	= 1'b0;
	initial o = iv;
endmodule
module top(input clk);
	wire o;
	defparam u.iv	= 1'b0;
	m u(.clk_i(clk), .o(o));
endmodule
