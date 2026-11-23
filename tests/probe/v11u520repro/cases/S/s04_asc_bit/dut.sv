module m(y);
output y;
parameter [0:7] P = 8'b10000001;
assign y = P[0];
endmodule
