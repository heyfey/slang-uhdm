// v11u506 VP/p02_two_pkgs: attack grid of pass 506 (two packages imported).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
package q;
  parameter int unsigned V = 4;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  import p::*;
  import q::*;
  assign o = W'(a);
  assign o2 = V'(a);
endmodule
