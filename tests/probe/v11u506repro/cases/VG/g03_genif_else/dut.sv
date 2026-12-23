// v11u506 VG/g03_genif_else: attack grid of pass 506 (g03_genif_else).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W < 1) begin : h assign o = a; end else begin : g
    assign o = W'(a);
  end
endmodule
