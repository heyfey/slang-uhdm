// v11u506 VG/g07_genvar_cast: attack grid of pass 506 (cast by a genvar).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut (input logic [15:0] a, output logic [15:0] o [3]);
  for (genvar i = 1; i < 4; i++) begin : g
    assign o[i-1] = i'(a);
  end
endmodule
