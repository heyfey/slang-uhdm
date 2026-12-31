module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  bufif1 g(z, n, 1'b1);
  c u(n, a);
endmodule
