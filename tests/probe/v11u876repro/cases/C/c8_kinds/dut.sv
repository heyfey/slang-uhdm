module m (input [3:0] a, output [3:0] b, output [3:0] c);
	parameter P = 2;	localparam logic [3:0] Q = 4'h3;	typedef struct packed { logic [1:0] f; } s_t;	s_t sv;	function automatic logic [3:0] fn(input logic [3:0] i); return i + P; endfunction	always_comb begin		sv = '0;	end	assign b = fn(a);	assign c = Q;
endmodule
