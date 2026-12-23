// § hpLitIdxElemBitSel518: grid iab case gen_rv_bit (tools/probe/r11u518repro/README.md)
module top(input logic [7:0] x, output logic y);
  for (genvar i = 0; i < 2; i++) begin : g logic [7:0] w; assign w = x + i; end
  assign y = g[1].w[2];
endmodule
