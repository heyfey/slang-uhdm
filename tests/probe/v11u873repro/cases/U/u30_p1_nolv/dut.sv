module c(output o, input i);
  parameter P = 0, Q = 0, R = 0;
  assign o = i;
endmodule
module c2(input i, output o);
  parameter P = 0;
  assign o = i;
endmodule
module m(input a, output z, output z2);
  c2 #(1) u(a & a, n);
  assign z = a;
endmodule
