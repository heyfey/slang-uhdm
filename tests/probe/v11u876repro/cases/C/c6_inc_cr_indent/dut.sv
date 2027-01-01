module m (input [3:0] a, output [3:0] b, output [3:0] c);
	assign b = a;
  `include "inc.svh"
endmodule
