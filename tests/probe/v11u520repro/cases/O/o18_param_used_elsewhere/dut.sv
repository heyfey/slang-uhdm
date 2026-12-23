module m(y, z);
output [1:0] y;
output [3:0] z;
parameter [3:0] P = 4'b0110;
assign y[0] = P[1] ^ P[2];
assign z = P;
endmodule
