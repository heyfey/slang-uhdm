// v11u506 VP/p04_pkg_to_pkg_import: attack grid of pass 506 (package function using another package param by import).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
package q;
  import p::*;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = q::f(a);
endmodule
