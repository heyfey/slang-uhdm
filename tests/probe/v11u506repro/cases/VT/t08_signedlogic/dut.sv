// v11u506 VT/t08_signedlogic: attack grid of pass 506 (t08_signedlogic).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter logic signed [7:0] W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
