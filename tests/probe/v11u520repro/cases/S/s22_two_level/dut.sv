module c2(y);
output y;
parameter [3:0] P = 4'b0100;
assign y = P[2];
endmodule
module c1(y);
output y;
c2 u2(y);
endmodule
module m(output a);
c1 u1(a);
endmodule
