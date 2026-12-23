module m(y);
output [1:0] y;
parameter [7:0] P = 8'hA5;
assign y = P[2+:2];
endmodule
