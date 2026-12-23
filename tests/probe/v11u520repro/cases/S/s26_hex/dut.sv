module m(y);
output [1:0] y;
parameter [15:0] P = 16'hBEEF;
assign y[0] = P[4];
assign y[1] = P[12];
endmodule
