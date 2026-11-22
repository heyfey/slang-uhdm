// v11u506 VP/p08_shadow_local: attack grid of pass 506 (module param shadows imported package param).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut import p::*; #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
