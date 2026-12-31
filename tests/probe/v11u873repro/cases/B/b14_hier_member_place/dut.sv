module c(output o, input i); wire n = i; assign o = n; endmodule
module m(input a, input en, output z, output z2);
  rnmos s(n, a, en);
  c u(.o(z), .i(a));
  initial $display(u.n);
  and g(z2, n, a);
endmodule
