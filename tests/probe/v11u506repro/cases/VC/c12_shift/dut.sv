// v11u506 VC/c12_shift: attack grid of pass 506 (c12_shift).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  assign o = W'(a) << 2;
endmodule
