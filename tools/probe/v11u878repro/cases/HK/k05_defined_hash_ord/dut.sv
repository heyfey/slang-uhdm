module cm #(parameter W = 1, V = 2, Z = 3) (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top(input a, input c, output q);
  cm #4 u1 (q, a, c);
endmodule
