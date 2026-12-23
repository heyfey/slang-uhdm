module m(y);
output y;
parameter [3:0] P = 4'b0110;
parameter [3:0] Q = P;
assign y = Q[1];
endmodule
