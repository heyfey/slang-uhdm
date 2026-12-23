module c(y);
output [3:0] y;
parameter logic [1:0][3:0] P = 8'hA5;
assign y = P[1];
endmodule
module m(output [3:0] a);
c #(.P(8'h3C)) u(a);
endmodule
