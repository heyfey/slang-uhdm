module m(y);
output y;
parameter [3:0] P = 4'bx01x;
assign y = P[1];
endmodule
