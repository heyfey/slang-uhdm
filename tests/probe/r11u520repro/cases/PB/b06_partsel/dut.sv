module m(y);
output [2:0] y;
parameter [9:1] P = 9'b0;
assign y = P[3:1];
endmodule
