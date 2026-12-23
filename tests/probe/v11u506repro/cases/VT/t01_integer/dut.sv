// v11u506 VT/t01_integer: attack grid of pass 506 (t01_integer).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter integer W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
