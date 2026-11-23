module m;
logic [3:0] y;
parameter [3:0] P = 4'b0110;
assign y[2] = P[1] ^ P[2];
endmodule
