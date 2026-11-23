module m(y);
output y;
parameter [9:1] P = 9'b0;
assign y = P[1];
endmodule
