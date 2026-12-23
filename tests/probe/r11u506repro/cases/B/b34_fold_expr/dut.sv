// r11u506 B/b34: size cast of an operator tree by a parameter, folded in a cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 2) (output logic [7:0] o);
  assign o = W'(3 + 4);
endmodule
