module m(input a, output z, output y);
  assign n = a;
  buf g1(z, n);
  unk u2(.y(y), .a(a));
endmodule
