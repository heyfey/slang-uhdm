module m(y);
output [1:0] y;
parameter [9:1] P = 9'b110;
assign y[1] = P[1] ^ P[2] ^ P[3];
endmodule
