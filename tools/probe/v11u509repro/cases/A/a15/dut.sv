module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  logic [n_p-1:0] r;
generate
  always_ff @(posedge clk) r <= a;
  final begin end
  assign o = r;
endgenerate
endmodule
module top; endmodule
