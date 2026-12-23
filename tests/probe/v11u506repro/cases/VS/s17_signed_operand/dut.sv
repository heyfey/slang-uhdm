// v11u506 VS/s17_signed_operand: attack grid of pass 506 (signed input operand).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (input logic signed [7:0] a, output logic signed [15:0] o);
  assign o = W'(a);
endmodule
