// v11u506 VT/t15_wider_than_dst: attack grid of pass 506 (t15_wider_than_dst).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 24) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
