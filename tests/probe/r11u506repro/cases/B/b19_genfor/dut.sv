// r11u506 B/b19: size cast by a module parameter in a generate-for body
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = W'(a);
  end
endmodule
