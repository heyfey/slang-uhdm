// v11u506 VS/s01_neg_lit: attack grid of pass 506 (s01_neg_lit).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (output logic [15:0] o);
  assign o = W'(-8'sd3);
endmodule
