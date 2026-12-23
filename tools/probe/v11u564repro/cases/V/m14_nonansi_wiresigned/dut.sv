// pass 564 verifier grid V m14_nonansi_wiresigned (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(a, w);
  input wire signed [7:0] a;
  output logic [3:0] w;
  if (type(a) == type(logic signed [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
