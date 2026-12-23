// v11u506 VC/c34_dyn_index: attack grid of pass 506 (cast as index).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 2) (input logic [15:0] a, input logic [7:0] i, output logic o);
  assign o = a[W'(i)];
endmodule
