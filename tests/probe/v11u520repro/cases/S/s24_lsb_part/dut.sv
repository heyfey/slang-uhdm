module m(y);
output [3:0] y;
parameter [9:2] P = 8'hA5;
assign y = P[5:2];
endmodule
