module c(output o, input i); logic n; assign o = i; endmodule
module m(input a, input en, output z);
  c u(.o(z), .i(a));
  rnmos s(n, a, en);
  initial u.n = 1'b0;
endmodule
