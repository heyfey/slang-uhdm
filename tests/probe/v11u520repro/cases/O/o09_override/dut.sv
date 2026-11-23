module c(y);
output [1:0] y;
parameter [3:0] P = 4'b0110;
assign y[0] = P[1] & P[2];
assign y[1] = P[0] | P[3];
endmodule
module m(output [1:0] a, output [1:0] b);
c u0(a);
c #(.P(4'b1001)) u1(b);
endmodule
