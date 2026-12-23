// v11u506 VO/o04_fold_override_two: attack grid of pass 506 (fold with two overrides).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter int W = 8) (output logic [15:0] o);
  assign o = W'(16'h1ff);
endmodule
module dut (output logic [15:0] o1, output logic [15:0] o2);
  sub #(.W(4)) u1 (.o(o1));
  sub u2 (.o(o2));
endmodule
