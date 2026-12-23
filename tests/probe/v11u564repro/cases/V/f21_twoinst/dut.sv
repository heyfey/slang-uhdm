// pass 564 verifier grid V f21_twoinst (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module child(input logic [5:0] a, output logic [3:0] w);
  if (type(a) == type(bit [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(input logic [5:0] a, output logic [3:0] w1, w2);
  child u1(.a(a), .w(w1));
  child u2(.a(a), .w(w2));
endmodule
