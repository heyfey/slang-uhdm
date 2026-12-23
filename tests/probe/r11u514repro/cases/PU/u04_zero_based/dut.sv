module m(y);
output [1:0] y;
parameter [8:0] P = 9'b0;
assign y[0] = P[1] ^ P[2];
endmodule
