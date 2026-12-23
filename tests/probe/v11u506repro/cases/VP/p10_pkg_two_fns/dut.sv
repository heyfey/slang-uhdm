// v11u506 VP/p10_pkg_two_fns: attack grid of pass 506 (package with two functions casting).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
  parameter int V = 3;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  function automatic logic [15:0] g(input logic [15:0] x); return V'(x) | W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  assign o = p::f(a);
  assign o2 = p::g(a);
endmodule
