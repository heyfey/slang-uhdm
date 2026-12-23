// v11u506 VN/n07_comp_localparam_always: attack grid of pass 506 (computed localparam bare cast in always).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int A = 3) (input logic [15:0] a, output logic [15:0] o);
  localparam W = A * 2;
  always_comb o = W'(a);
endmodule
