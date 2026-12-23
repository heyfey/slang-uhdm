// v11u506 VG/g01_genfor: attack grid of pass 506 (g01_genfor).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  for (genvar i = 0; i < 1; i++) begin : g
    assign o = W'(a);
  end
endmodule
