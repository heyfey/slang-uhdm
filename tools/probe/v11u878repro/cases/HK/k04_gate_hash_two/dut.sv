module dut_top(input a, input c, output q, output r);
  and #4 g1 (q, a, c), g2 (r, c, a);
endmodule
