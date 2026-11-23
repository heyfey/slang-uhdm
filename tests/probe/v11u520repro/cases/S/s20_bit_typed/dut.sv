module m(y);
output y;
parameter bit [7:0] P = 8'hA5;
assign y = P[7];
endmodule
