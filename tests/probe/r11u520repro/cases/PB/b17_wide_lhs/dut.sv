module m(y);
output [3:0] y;
parameter [9:1] P = 9'b110;
assign y = P[2];
endmodule
