module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  begin : blk
    genvar i;
    for (i = 0; i < n_p; i++) begin : s end
  end
  assign o = a;
endgenerate
endmodule
module top; endmodule
