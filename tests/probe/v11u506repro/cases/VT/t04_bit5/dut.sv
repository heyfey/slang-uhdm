// v11u506 VT/t04_bit5: attack grid of pass 506 (t04_bit5).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter bit [5:0] W = 6) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
