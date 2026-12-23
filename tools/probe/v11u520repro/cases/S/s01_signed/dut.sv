module m(y);
output [1:0] y;
parameter signed [7:0] P = 8'sb10100101;
assign y[0] = P[2];
assign y[1] = P[7];
endmodule
