// § hpLitIdxElemBitSel518: verifier grid vb case gen_if_name (tools/probe/v11u518repro/README.md)
module top #(parameter bit E = 1)(input logic [7:0] a, output logic y);
  for (genvar i = 0; i < 3; i++) begin : g logic [7:0] w; assign w = a + 8'(i); end
  if (E) begin : c assign y = g[2].w[0] & g[0].w[1]; end
endmodule
