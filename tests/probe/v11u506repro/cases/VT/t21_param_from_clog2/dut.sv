// v11u506 VT/t21_param_from_clog2: attack grid of pass 506 (parameter computed by $clog2).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int N = 200, parameter int W = $clog2(N)) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
