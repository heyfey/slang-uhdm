module m(y);
output [3:0] y;
parameter [0:7] P = 8'b10100000;
assign y = P[0:3];
endmodule
