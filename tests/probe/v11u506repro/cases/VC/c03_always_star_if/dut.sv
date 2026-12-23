// v11u506 VC/c03_always_star_if: attack grid of pass 506 (c03_always_star_if).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  always @* if (s) o = W'(a); else o = b;
endmodule
