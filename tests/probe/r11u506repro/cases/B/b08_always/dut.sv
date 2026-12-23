// r11u506 B/b08: size cast in an always_comb
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  always_comb o = W'(a);
endmodule
