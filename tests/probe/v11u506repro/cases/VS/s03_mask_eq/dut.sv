// v11u506 VS/s03_mask_eq: attack grid of pass 506 (s03_mask_eq).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 16) (output logic [15:0] o);
  assign o = W'(16'hffff);
endmodule
