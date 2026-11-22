// v11u506 VC/c25_var_init: attack grid of pass 506 (c25_var_init).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  logic [15:0] v = W'(16'h0f0f);
  assign o = v;
endmodule
