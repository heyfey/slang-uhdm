// v11u506 VP/p13_pkg_task: attack grid of pass 506 (package task cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
  task automatic t(input logic [15:0] x, output logic [15:0] y); y = W'(x); endtask
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  always_comb p::t(a, o);
endmodule
