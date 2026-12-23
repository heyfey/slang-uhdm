// v11u506 VP/p12_pkg_unit_param: attack grid of pass 506 ($unit parameter).
// The grid and its README: tools/probe/v11u506repro/README.md.
parameter int W = 8;
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
