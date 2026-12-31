module c(output o, input i);
  parameter P = 0;
  parameter Q = 0;
  parameter R = 0;
  assign o = i;
endmodule
module m(input a, output z);
  c #(1, 2, 3) u(n, a);
  assign z = a;
endmodule
