// v11u506 VG/g08_gen_always: attack grid of pass 506 (always inside generate).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g
    always_comb o = W'(a);
  end
endmodule
