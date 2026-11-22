// v11u506 VN/n05_comp_paren_then_bare: attack grid of pass 506 (computed param, paren then bare cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign p = (W)'(a);
  assign o = W'(a);
endmodule
