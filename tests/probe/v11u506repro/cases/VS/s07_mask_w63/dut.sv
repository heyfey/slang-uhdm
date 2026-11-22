// v11u506 VS/s07_mask_w63: attack grid of pass 506 (s07_mask_w63).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 63) (output logic [63:0] o);
  assign o = W'(64'hffff_ffff_ffff_ffff);
endmodule
