// r11u506 B/b12: size cast in a localparam initializer
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  localparam logic [15:0] X = W'(16'hffff);
  assign o = a ^ X;
endmodule
