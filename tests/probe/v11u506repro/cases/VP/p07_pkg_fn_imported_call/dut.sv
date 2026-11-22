// v11u506 VP/p07_pkg_fn_imported_call: attack grid of pass 506 (package function called through import).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x) + 1; endfunction
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o);
  assign o = f(a);
endmodule
