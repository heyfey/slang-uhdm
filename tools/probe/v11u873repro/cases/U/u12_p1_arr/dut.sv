module c(output o, input i);
  parameter P = 0, Q = 0, R = 0;
  assign o = i;
endmodule
module m(input a, output z, output z2);
  c #(1) u[1:0] (n, a);
  assign z = a;
endmodule
