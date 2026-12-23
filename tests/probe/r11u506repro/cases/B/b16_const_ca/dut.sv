// r11u506 B/b16: size cast of a literal in a cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (output logic [15:0] o);
  assign o = W'(16'h1ff);
endmodule
