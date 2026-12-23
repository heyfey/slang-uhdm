// v11u506 VT/t02_logic7: attack grid of pass 506 (t02_logic7).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter logic [7:0] W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
