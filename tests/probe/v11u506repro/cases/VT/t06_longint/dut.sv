// v11u506 VT/t06_longint: attack grid of pass 506 (t06_longint).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter longint W = 12) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
