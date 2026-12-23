// r11u506 B/b30: two size casts by one parameter, and a nested size cast
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8, parameter int V = 4) (input logic [15:0] a, output logic [15:0] o, o2);
  assign o = W'(a) + W'(a >> 1);
  assign o2 = W'(V'(a));
endmodule
