module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  or g(z, a, b);
  assign b = 1'b1;
endmodule
