module c(output o, input i); assign o = i; endmodule

module m(input a, output z, output y);
  assign y = n;
  c u1(.o(n), .i(a));
  buf g1(z, n);
endmodule
