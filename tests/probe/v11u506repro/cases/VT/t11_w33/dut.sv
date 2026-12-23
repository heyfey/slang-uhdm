// v11u506 VT/t11_w33: attack grid of pass 506 (t11_w33).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 33) (input logic [63:0] a, output logic [63:0] o);
  assign o = W'(a);
endmodule
