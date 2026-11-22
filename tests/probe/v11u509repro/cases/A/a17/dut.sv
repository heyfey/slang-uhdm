module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  integer k;
  initial k = 0;
endgenerate
  assign o = a;
endmodule
module top; endmodule
