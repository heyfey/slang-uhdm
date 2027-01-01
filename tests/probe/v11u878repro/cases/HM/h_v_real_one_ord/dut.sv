`define DLY 3
module dut_top #(parameter P = 2) (input a, input c, output q, output r);
  hz #2.5 u1 (q, a, c);
endmodule
