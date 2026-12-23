module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  genvar i;
endgenerate
generate
endgenerate
  assign o = a;
  assign p = a;
endmodule
module top; endmodule
