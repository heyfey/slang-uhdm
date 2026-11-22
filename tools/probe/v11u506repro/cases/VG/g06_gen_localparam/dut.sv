// v11u506 VG/g06_gen_localparam: attack grid of pass 506 (cast by a generate-local localparam).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g
    localparam int V = W / 2;
    assign o = V'(a);
  end
endmodule
