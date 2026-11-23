module m(y);
output [1:0] y;
parameter [9:1] P = 9'h1FF;
assign y[0] = P[9];
assign y[1] = P[8] ^ P[9];
endmodule
