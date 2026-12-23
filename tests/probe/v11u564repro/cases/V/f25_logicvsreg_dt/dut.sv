// pass 564 verifier grid V f25_logicvsreg_dt (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  if (type(reg [3:0]) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
