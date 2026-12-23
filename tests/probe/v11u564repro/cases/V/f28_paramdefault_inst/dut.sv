// pass 564 verifier grid V f28_paramdefault_inst (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module child #(parameter int W = 8) (output logic [3:0] w);
  logic [W-1:0] x;
  if (type(x) == type(logic [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w);
  child #(.W(4)) u(.w(w));
endmodule
