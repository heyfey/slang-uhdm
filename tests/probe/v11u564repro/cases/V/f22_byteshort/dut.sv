// pass 564 verifier grid V f22_byteshort (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  shortint s;
  if (type(s) == type(shortint)) begin : g_a
    assign w = 4'h1;
  end
endmodule
