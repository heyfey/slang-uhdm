// r11u506 B/b04: size cast by an int unsigned header parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int unsigned W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
