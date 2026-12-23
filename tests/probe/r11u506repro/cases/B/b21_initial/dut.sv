// r11u506 B/b21: size cast in an always_ff with nonblocking assignment
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, output logic [15:0] o);
  always_ff @(posedge clk) o <= W'(a) + 1'b1;
endmodule
