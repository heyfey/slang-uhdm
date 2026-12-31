module c(output o, input i); wire n = i; assign o = n; endmodule
module m(input a, input en, output z);
  c u[1:0] (.o(), .i(a));
  rnmos s(n, a, en);
  initial $display(u[0].n);
  assign z = a;
endmodule
