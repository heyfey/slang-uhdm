// r11u506 B/b26: size cast by an untyped computed localparam
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int N = 4) (input logic [15:0] a, output logic [15:0] o);
  localparam W = N * 2;
  assign o = W'(a);
endmodule
