// v11u506 VT/t18_bit_param: attack grid of pass 506 (t18_bit_param).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter bit W = 1) (input logic [3:0] a, output logic [3:0] o);
  assign o = W'(a);
endmodule
