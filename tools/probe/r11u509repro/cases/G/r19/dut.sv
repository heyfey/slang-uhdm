module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  localparam int k_lp = n_p + 1;
  assign o = a;
  assign p = k_lp;
endgenerate
endmodule
module top; endmodule
