// v11u506 VS/s18_param_operand: attack grid of pass 506 (parameter operand fold).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4, parameter int V = 255) (output logic [15:0] o);
  assign o = W'(V);
endmodule
