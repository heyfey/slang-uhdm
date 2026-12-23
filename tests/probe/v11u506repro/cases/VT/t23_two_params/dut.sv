// v11u506 VT/t23_two_params: attack grid of pass 506 (two different width params).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8, parameter int V = 4) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign o = W'(a);
  assign p = V'(a);
endmodule
