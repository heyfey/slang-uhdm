// v11u506 VT/t03_logic31: attack grid of pass 506 (t03_logic31).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter logic [31:0] W = 5) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
