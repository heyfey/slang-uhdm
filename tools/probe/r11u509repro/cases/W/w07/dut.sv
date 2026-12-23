module dut #(w_p) (input [w_p-1:0] a, output [w_p-1:0] o);
  localparam lw_lp = w_p + 1;
  assign o = lw_lp'(a) >> 1;
endmodule
module top; endmodule
