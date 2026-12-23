// v11u506 VT/t07_byte: attack grid of pass 506 (t07_byte).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter byte W = 3) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
