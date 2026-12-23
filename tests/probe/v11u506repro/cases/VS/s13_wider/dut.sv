// v11u506 VS/s13_wider: attack grid of pass 506 (s13_wider).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 20) (output logic [15:0] o);
  assign o = W'(16'hffff);
endmodule
