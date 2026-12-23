module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  wire [n_p-1:0] w;
  wire [n_p-1:0] w2 = a, w3 = ~a;
  assign w = a;
  assign o = w2 | w3 | w;
endgenerate
endmodule
module top; endmodule
