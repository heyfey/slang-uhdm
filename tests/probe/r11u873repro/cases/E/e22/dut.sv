module m (input [7:0] w);
wire [1:0] z = w[5:4];
wire [1:0] v;
assign v = w[3:2];
endmodule
