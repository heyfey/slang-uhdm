module c(y);
output y;
parameter [9:1] P = 9'b0;
assign y = P[2];
endmodule
module m(output a, output b);
c #(.P(9'b10)) u1(a);
c u2(b);
endmodule
