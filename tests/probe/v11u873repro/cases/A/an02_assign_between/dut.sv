module m(input a, output z, output y);
  buf g1(z, n);
  assign n = a;
  buf g2(y, n);
endmodule
