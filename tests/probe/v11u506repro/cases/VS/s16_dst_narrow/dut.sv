// v11u506 VS/s16_dst_narrow: attack grid of pass 506 (s16_dst_narrow).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 12) (output logic [7:0] o);
  assign o = W'(16'hfff);
endmodule
