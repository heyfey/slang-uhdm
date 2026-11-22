// v11u506 VC/c29_param_init: attack grid of pass 506 (parameter initializer of another param).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8, parameter logic [15:0] P = W'(16'h1ff)) (output logic [15:0] o);
  assign o = P;
endmodule
