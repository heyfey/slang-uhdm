module c(output o, input i);
  assign o = i;
endmodule
module m(input a, output z);
  not g(n, a);
  assign z = a;
endmodule
