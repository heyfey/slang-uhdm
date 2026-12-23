// r11u506 B/b01: size cast by a header `parameter int`, module cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
