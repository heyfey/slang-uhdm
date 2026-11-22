// r11u506 B/b06: size cast by a package parameter imported in the module body
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  import p::*;
  assign o = W'(a);
endmodule
