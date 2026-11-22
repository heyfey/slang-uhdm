// v11u506 VG/g04_nested_gen: attack grid of pass 506 (g04_nested_gen).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g if (W > 2) begin : g2
    assign o = W'(a);
  end end
endmodule
