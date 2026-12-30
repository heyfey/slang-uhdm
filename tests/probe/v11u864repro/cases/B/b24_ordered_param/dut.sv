module m2 #(parameter P = 1) (output o, input i);
assign o = i;
endmodule
module top(input x, output z);
m2 #2 g(z, x);
endmodule
