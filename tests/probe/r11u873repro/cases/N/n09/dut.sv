module c(output o, input i);
  parameter P = 0;
  assign o = i;
endmodule
module m(input a, output z);
  c #(1) u(n, a);
  assign z = a;
endmodule
