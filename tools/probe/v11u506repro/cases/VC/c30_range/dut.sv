// v11u506 VC/c30_range: attack grid of pass 506 (cast in a packed range).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  logic [W'(7):0] t;
  assign t = a[7:0];
  assign o = t;
endmodule
