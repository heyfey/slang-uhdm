// v11u506 VT/t05_shortint: attack grid of pass 506 (t05_shortint).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter shortint W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
