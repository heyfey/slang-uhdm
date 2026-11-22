// v11u506 VT/t13_w65: attack grid of pass 506 (t13_w65).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 65) (input logic [127:0] a, output logic [127:0] o);
  assign o = W'(a);
endmodule
