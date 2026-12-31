module m(input a, output z, output y);
  assign n1 = a;
  assign n2 = a;
  buf g1(z, n2);
  buf g2(y, n1);
endmodule
