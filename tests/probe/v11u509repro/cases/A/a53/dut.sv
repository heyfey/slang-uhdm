module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  wire [n_p-1:0] q;
generate
  assign q = a;
endgenerate
generate
  assign o = q;
endgenerate
generate
  assign p = ~q;
endgenerate
endmodule
module top; endmodule
