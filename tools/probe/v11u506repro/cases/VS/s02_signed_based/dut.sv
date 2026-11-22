// v11u506 VS/s02_signed_based: attack grid of pass 506 (s02_signed_based).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (output logic [7:0] o);
  assign o = W'(8'sd127);
endmodule
