// v11u506 VP/p01_imp_explicit_hdr: attack grid of pass 506 (explicit import in header).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut import p::W; (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
