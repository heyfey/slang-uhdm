// v11u506 VX/x07_logic4_value: attack grid of pass 506 (param of type logic [3:0] valued 4hF).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter logic [3:0] W = 4'hf) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
