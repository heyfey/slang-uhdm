// pass 564 verifier grid V f04_rangeexpr (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(input logic [8-1:0] a, output logic [3:0] w);
  if (type(a) == type(logic [0:7])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
