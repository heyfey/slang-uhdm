// pass 564 verifier grid V f14_intvslogic32 (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(input int a, input logic signed [31:0] b, output logic [3:0] w);
  if (type(a) != type(b)) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
