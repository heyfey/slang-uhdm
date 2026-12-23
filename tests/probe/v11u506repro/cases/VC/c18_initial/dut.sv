// v11u506 VC/c18_initial: attack grid of pass 506 (c18_initial).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  initial o = W'(16'h1234);
endmodule
