module c(y);
output [1:0] y;
parameter [9:1] P = 9'b0;
assign y[0] = P[1] ^ P[2];
assign y[1] = P[2];
endmodule
module m(output [1:0] a);
c #(.P(9'b110)) u(a);
endmodule
