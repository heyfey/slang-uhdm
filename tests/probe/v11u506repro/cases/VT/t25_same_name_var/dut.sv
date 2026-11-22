// v11u506 VT/t25_same_name_var: attack grid of pass 506 (param name used also as width of decl).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [W-1:0] a, output logic [2*W-1:0] o);
  assign o = W'(a) + W'(a);
endmodule
