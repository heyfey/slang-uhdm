module m(y);
output [3:0] y;
parameter [3:0] P = 4'b0110;
assign y[1:0] = P[3:2] ^ P[1:0];
endmodule
