// pass 564 verifier grid V m04_wireint (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  wire integer n;
  if (type(n) == type(integer)) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
