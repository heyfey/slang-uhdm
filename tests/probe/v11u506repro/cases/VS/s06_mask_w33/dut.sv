// v11u506 VS/s06_mask_w33: attack grid of pass 506 (s06_mask_w33).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 33) (output logic [63:0] o);
  assign o = W'(40'hff_ffff_ffff);
endmodule
