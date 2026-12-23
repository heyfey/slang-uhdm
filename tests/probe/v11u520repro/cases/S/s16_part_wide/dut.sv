module m(y);
output [7:0] y;
parameter [7:0] P = 8'hA5;
assign y = P[5:2];
endmodule
