// v11u506 VC/c33_localparam_fold: attack grid of pass 506 (localparam initializer fold).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (output logic [15:0] o);
  localparam logic [15:0] L = W'(16'hff);
  assign o = L;
endmodule
