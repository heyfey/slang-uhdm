// r11u506 B/b20: size cast in a package parameter initializer
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int W = 8;
  parameter logic [15:0] X = W'(16'hffff);
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = a ^ p::X;
endmodule
