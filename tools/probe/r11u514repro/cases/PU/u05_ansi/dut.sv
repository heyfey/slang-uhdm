module m(output [1:0] y);
parameter [9:1] P = 9'b1;
assign y[0] = P[1];
endmodule
