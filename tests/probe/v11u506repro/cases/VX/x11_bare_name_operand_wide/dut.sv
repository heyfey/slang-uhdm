// v11u506 VX/x11_bare_name_operand_wide: attack grid of pass 506 (W prime V with V wider than W).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 12, parameter logic [15:0] V = 16'hffff) (output logic [15:0] o);
  assign o = W'(V);
endmodule
