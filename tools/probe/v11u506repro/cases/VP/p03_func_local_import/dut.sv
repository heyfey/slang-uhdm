// v11u506 VP/p03_func_local_import: attack grid of pass 506 (import inside a function body).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    import p::*;
    return W'(x);
  endfunction
  assign o = f(a);
endmodule
