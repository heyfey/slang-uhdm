module dut_top(input a, output q);
  hz #4 u1 (.o(q), .d(a));
  assign q = a;
endmodule
