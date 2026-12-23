module m(y, z);
output y;
output [8:0] z;
parameter [9:1] P = 9'b0;
assign y = P[1];
assign z = P;
endmodule
