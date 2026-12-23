// v11u506 VS/s09_mask_w65: attack grid of pass 506 (s09_mask_w65).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 65) (output logic [127:0] o);
  assign o = W'(72'hff_ffff_ffff_ffff_ffff);
endmodule
