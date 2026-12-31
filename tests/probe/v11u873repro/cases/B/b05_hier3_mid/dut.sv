module d(output o, input i); wire n = i; assign o = n; endmodule
module c(output o, input i); d v(o, i); endmodule
module m(input a, input en, output z);
  c u(.o(z), .i(a));
  rnmos s(n, a, en);
  initial $display(u.v.n);
endmodule
