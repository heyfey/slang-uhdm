// v11u506 VS/s10_unsized: attack grid of pass 506 (s10_unsized).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (output logic [15:0] o);
  assign o = W'('1);
endmodule
