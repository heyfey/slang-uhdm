// pass 564 verifier grid V f09_typedefvar (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  typedef logic [3:0] nib_t;
  nib_t x;
  if (type(x) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
