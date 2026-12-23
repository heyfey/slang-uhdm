// pass 564 verifier grid V m15_typeparam_ovr (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module child #(parameter type T = logic [5:0]) (output logic [3:0] w);
  T x;
  if (type(x) == type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w);
  child #(.T(logic [2:0])) u(.w(w));
endmodule
