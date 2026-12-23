module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  typedef logic [n_p-1:0] t_t;
generate
  t_t r;
  assign r = a;
  assign o = r;
endgenerate
endmodule
module top; endmodule
