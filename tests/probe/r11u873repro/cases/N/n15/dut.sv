module c(output o, input i);
  wire n = i;
  assign o = n;
endmodule
module m(input a, output z);
  c u(n, a);
  assign z = a;
  initial $display(u.n);
endmodule
