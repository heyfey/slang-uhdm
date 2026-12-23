// v11u506 VS/s19_signed_param_operand: attack grid of pass 506 (signed negative param operand).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4, parameter int V = -3) (output logic [15:0] o);
  assign o = W'(V);
endmodule
