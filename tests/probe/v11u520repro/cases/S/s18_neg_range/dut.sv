module m(y);
output [1:0] y;
parameter [3:-4] P = 8'hA5;
assign y[0] = P[0];
assign y[1] = P[-2];
endmodule
