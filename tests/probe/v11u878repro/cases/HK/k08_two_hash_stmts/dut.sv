module dut_top(input a, input c, output q, output r);
  hz #4 u1 (q, a, c);
  hz #5 u2 (.o(r), .d(a));
endmodule
