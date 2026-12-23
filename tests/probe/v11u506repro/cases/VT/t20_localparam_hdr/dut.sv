// v11u506 VT/t20_localparam_hdr: attack grid of pass 506 (header localparam).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int A = 4, localparam int W = A * 2) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
