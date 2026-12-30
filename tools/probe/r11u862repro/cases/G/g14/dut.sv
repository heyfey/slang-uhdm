module top(input clk, output [3:0] q);
reg [3:0] q;
always @(posedge clk) q <= q + 1;
endmodule
