module m(y);
output y;
parameter [1:9] P = 9'b110;
assign y = P[2];
endmodule
