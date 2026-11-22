// r11u506 B/b07: size cast by a package-qualified parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = p::W'(a);
endmodule
