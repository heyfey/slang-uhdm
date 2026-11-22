// v11u506 VT/t10_w32: attack grid of pass 506 (t10_w32).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 32) (input logic [63:0] a, output logic [63:0] o);
  assign o = W'(a);
endmodule
