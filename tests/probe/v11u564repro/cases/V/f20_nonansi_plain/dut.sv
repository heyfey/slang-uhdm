// pass 564 verifier grid V f20_nonansi_plain (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(a, w);
  input [5:0] a;
  output [3:0] w;
  if (type(a) == type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
