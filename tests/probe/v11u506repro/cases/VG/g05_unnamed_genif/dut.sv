// v11u506 VG/g05_unnamed_genif: attack grid of pass 506 (g05_unnamed_genif).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1)
    assign o = W'(a);
  
endmodule
