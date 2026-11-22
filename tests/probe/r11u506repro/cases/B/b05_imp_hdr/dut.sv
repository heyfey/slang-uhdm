// r11u506 B/b05: size cast by a package parameter imported in the module header
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
