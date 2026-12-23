module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  always_comb begin end
generate
  always @(posedge clk) begin end
  assign o = a;
endgenerate
  assign p = a;
endmodule
module top; endmodule
