module m(y);
output [1:0] y;
parameter [3:0] P = 4'b0110;
assign y = {P[1], P[0]};
endmodule
