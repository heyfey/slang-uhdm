module dut_top(input a, input c, output q);
  hz #(-1) u1 (q, a, c);
endmodule
