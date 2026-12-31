module m(input a, output z, output y, output x);
  assign n1 = a;
  assign n2 = a;
  assign n3 = a;
  buf g1(z, n3);
  buf g2(y, n1);
  buf g3(x, n2);
endmodule
