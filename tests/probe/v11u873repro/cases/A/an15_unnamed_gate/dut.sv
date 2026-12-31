module m(input a, output z, output y);
  assign n = a;
  buf (z, n);
  buf g2(y, n);
endmodule
