// v11u506 VX/x08_pkg_cast_in_module_by_pkg: attack grid of pass 506 (module cast of package param via pkg import, also in package param).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 4;
  parameter logic [7:0] K = W'(8'hff) + 1;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o, output logic [7:0] k);
  assign o = W'(a);
  assign k = K;
endmodule
