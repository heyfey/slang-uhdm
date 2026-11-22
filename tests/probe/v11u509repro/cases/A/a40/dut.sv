module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  logic x = 1'b0, y = 1'b1;
  assign o = {x, y};
endgenerate
endmodule
module top; endmodule
