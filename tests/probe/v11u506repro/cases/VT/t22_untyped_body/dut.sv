// v11u506 VT/t22_untyped_body: attack grid of pass 506 (untyped body parameter).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut (input logic [15:0] a, output logic [15:0] o);
  parameter W = 5;
  assign o = W'(a);
endmodule
