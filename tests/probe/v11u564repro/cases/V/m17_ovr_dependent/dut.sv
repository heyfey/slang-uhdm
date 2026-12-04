// pass 564 verifier grid V m17_ovr_dependent (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module child #(parameter int A = 2, parameter int W = A*4) (output logic [3:0] w);
  logic [W-1:0] x;
  if (type(x) == type(logic [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w1, w2);
  child #(.A(1)) u1(.w(w1));
  child u2(.w(w2));
endmodule
