// v11u506 VS/s08_mask_w64: attack grid of pass 506 (s08_mask_w64).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 64) (output logic [63:0] o);
  assign o = W'(64'hffff_ffff_ffff_ffff);
endmodule
