module c(output o, input i); wire n = i; assign o = n; endmodule
module m(input a, input en, output z);
  c u(.o(z), .i(a));
  and g(z3, u2, a);
  initial $display(u.n);
endmodule
