module m(y);
output y;
parameter [7:0] P = 8'h0F + 1;
assign y = P[4];
endmodule
