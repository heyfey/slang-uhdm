parameter K = 3;
module test(input [K:0] a, output [K:0] b);
assign b = a;
logic [K:0] r;
always_comb r = a;
endmodule
