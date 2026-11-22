// v11u506 VC/c14_for_loop: attack grid of pass 506 (c14_for_loop).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  always_comb begin o = 0; for (int i = 0; i < 2; i++) o = o + W'(a); end
endmodule
