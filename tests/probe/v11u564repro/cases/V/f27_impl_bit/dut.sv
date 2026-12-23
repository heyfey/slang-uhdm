// pass 564 verifier grid V f27_impl_bit (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  bit signed [3:0] v;
  if (type(v) == type(bit [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
