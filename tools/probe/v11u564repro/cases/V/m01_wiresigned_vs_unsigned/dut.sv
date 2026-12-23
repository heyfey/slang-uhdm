// pass 564 verifier grid V m01_wiresigned_vs_unsigned (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  wire signed [7:0] n;
  if (type(n) == type(logic [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
