module c2(input i, output o);
  assign o = i;
endmodule
module m(input a, output z);
  c2 u(a & a, n);
  assign z = n;
endmodule
