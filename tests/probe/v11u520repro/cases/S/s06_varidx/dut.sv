module m(y, i);
output y;
input [1:0] i;
parameter [3:0] P = 4'b1010;
assign y = P[i];
endmodule
