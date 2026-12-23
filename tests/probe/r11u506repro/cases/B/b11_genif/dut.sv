// r11u506 B/b11: size cast in a generate-if scope (abstains: the scope has no parameters)
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g
    assign o = W'(a);
  end
endmodule
