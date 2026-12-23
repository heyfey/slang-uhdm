module m(y);
output y;
parameter logic [1:0][3:0] P = 8'hA5;
assign y = P[1][2];
endmodule
