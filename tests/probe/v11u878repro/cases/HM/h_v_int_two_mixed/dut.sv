`define DLY 3
module dut_top #(parameter P = 2) (input a, input c, output q, output r);
  hz #4 u1 (q, a, c), u2 (.o(r), .d(a));
endmodule
