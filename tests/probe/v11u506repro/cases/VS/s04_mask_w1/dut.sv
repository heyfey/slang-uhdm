// v11u506 VS/s04_mask_w1: attack grid of pass 506 (s04_mask_w1).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 1) (output logic [15:0] o);
  assign o = W'(16'h3);
endmodule
