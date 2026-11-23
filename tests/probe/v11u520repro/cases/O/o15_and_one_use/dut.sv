module m(y);
output [1:0] y;
parameter [3:0] P = 4'b0111;
assign y[1] = P[0] & P[1];
assign y[0] = P[3];
endmodule
