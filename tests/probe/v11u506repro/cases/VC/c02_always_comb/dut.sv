// v11u506 VC/c02_always_comb: attack grid of pass 506 (c02_always_comb).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  always_comb o = W'(a);
endmodule
