// v11u506 VX/x05_unit_import_pkg_fn: attack grid of pass 506 (package function, other package imported at file scope).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
endpackage
import p::*;
package q;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = q::f(a);
endmodule
