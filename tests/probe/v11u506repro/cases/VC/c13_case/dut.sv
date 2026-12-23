// v11u506 VC/c13_case: attack grid of pass 506 (c13_case).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  always_comb case (W'(a)) 8'd0: o = b; default: o = a; endcase
endmodule
