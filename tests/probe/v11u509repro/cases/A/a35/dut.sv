module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  assign o = a;
  if (n_p > 1) begin
    assign p = a;
  end
endgenerate
endmodule
module top; endmodule
