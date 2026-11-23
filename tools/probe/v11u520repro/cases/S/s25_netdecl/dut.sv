module m(y);
output y;
parameter [3:0] P = 4'b0100;
wire w = P[2];
assign y = w;
endmodule
