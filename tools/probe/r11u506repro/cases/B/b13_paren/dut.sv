// r11u506 B/b13: parenthesized width (W)'(a)
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = (W)'(a);
endmodule
