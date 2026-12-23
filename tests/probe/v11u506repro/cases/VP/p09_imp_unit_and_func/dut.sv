// v11u506 VP/p09_imp_unit_and_func: attack grid of pass 506 (file import used in module function).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
import p::*;
module dut (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  assign o = f(a);
endmodule
