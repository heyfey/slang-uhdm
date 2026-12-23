// v11u506 VT/t17_int_unsigned_hex: attack grid of pass 506 (t17_int_unsigned_hex).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int unsigned W = 'h10) (input logic [31:0] a, output logic [31:0] o);
  assign o = W'(a);
endmodule
