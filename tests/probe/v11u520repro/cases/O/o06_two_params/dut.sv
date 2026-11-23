module m(y);
output [1:0] y;
parameter [3:0] P = 4'b0110;
parameter [3:0] Q = 4'b1001;
assign y[0] = P[1] ^ Q[0];
endmodule
