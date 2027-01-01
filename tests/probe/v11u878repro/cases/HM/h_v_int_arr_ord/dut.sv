`define DLY 3
module dut_top #(parameter P = 2) (input a, input c, output q, output r);
  hz #4 u1 [1:0] (q, a, c);
endmodule
