module m(y);
output y;
parameter [8:0] P = 9'b0;
assign y = P[1];
endmodule
