module dut_top(input a, input c, output q);
  hz (strong0, strong1) #4 u1 (q, a, c);
endmodule
