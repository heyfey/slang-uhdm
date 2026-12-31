module c(output o, input i); assign o = i; endmodule

module m(input a, output z, output y);
  assign n = a;
  c u1(z, n);
  buf g2(y, n);
endmodule
