// pass 564 verifier grid V m19_nonansi_split (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(a, w);
  input [7:0] a;
  wire signed [7:0] a;
  output logic [3:0] w;
  if (type(a) == type(logic signed [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
