module c(output o, input i);
  parameter P = 0, Q = 0, R = 0;
  assign o = i;
endmodule
module m(input a, output z, output z2);
  c u1(n, a), u2(.o(), .i(a));
  assign z = a;
  initial $display(n);
endmodule
