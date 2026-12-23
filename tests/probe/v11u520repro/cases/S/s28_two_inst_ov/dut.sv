module c(y);
output [1:0] y;
parameter [3:0] P = 4'b0001;
assign y[0] = P[0];
assign y[1] = P[3:2];
endmodule
module m(output [1:0] a, output [1:0] b);
c u0(a);
c #(.P(4'b1110)) u1(b);
endmodule
