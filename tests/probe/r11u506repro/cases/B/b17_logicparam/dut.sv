// r11u506 B/b17: size cast by a logic-typed parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter logic [7:0] W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
