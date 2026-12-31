module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  c u(n, a);
  assign z = n;
endmodule
