// v11u506 VG/g02_gencase: attack grid of pass 506 (g02_gencase).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  case (W) 8: begin : g
    assign o = W'(a);
  end default: begin : h assign o = a; end endcase
endmodule
