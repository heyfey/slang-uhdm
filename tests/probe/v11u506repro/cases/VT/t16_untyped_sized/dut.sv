// v11u506 VT/t16_untyped_sized: attack grid of pass 506 (t16_untyped_sized).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter  W = 8'd8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
