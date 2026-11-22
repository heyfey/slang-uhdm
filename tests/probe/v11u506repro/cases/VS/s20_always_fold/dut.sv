// v11u506 VS/s20_always_fold: attack grid of pass 506 (fold inside always).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (output logic [15:0] o);
  always_comb o = W'(16'h1ff);
endmodule
