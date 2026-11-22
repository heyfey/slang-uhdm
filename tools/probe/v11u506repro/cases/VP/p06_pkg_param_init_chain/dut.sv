// v11u506 VP/p06_pkg_param_init_chain: attack grid of pass 506 (package param init by cast of other param).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 4;
  parameter logic [15:0] K = W'(16'hff);
endpackage
module dut (output logic [15:0] o);
  assign o = p::K;
endmodule
