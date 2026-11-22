// v11u506 VP/p05_pkg_localparam_fn: attack grid of pass 506 (package localparam in package function).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  localparam int W = 6;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = p::f(a);
endmodule
