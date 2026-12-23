// § hpLitIdxElemBitSel518: verifier grid vb case nested_gen (tools/probe/v11u518repro/README.md)
module top(input logic [7:0] a, output logic y);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h logic [7:0] w; assign w = a ^ 8'(i+j); end
  end
  assign y = g[1].h[0].w[2];
endmodule
