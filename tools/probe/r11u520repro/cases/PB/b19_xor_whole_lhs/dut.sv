module m(y);
output y;
parameter [9:1] P = 9'b110;
assign y = P[1] ^ P[2];
endmodule
