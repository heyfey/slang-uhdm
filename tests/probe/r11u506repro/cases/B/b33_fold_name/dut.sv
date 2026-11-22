// r11u506 B/b33: size cast of a parameter value by a parameter, folded in a cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 2, parameter int V = 7) (output logic [3:0] o);
  assign o = W'(V);
endmodule
