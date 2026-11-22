// v11u506 VP/p11_pkg_param_used_twice_listing: attack grid of pass 506 (package function, package also imported by module).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  assign o = f(a);
  assign o2 = W'(a);
endmodule
