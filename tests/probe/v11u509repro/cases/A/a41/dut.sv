module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  if (n_p > 1) begin : g1 assign o = a; end
endgenerate
generate
  if (n_p > 1) begin : g2 assign p = a; end
  assign p = ~a;
endgenerate
endmodule
module top; endmodule
