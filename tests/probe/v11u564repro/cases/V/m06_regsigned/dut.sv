// pass 564 verifier grid V m06_regsigned (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  reg signed [7:0] r;
  if (type(r) == type(logic signed [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
