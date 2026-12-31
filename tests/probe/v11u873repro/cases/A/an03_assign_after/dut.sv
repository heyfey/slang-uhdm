module m(input a, output z, output y);
  buf g1(z, n);
  buf g2(y, n);
  assign n = a;
endmodule
