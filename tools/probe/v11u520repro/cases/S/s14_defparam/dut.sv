module c(y);
output y;
parameter [3:0] P = 4'b0001;
assign y = P[1];
endmodule
module m(output a);
c u(a);
defparam u.P = 4'b0010;
endmodule
