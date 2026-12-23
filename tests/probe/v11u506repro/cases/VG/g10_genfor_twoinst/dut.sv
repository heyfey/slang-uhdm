// v11u506 VG/g10_genfor_twoinst: attack grid of pass 506 (for generate with 2 iterations).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = W'(a) + i;
  end
endmodule
