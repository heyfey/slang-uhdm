program p(i, o);
input i;
output o;
assign o = i;
endprogram
module top;
wire a, b;
p u(a, b);
endmodule
