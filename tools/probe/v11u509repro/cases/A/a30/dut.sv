module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  if (n_p > 1) begin : g assign o = a; end
  assign p = a;
endgenerate
endmodule
module top; dut #(.n_p(1)) u1(); dut u2(); endmodule
