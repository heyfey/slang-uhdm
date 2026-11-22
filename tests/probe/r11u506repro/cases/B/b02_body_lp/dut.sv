// r11u506 B/b02: size cast by a body localparam int
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut (input logic [15:0] a, output logic [15:0] o);
  localparam int W = 8;
  assign o = W'(a);
endmodule
