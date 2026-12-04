// pass 564 verifier grid V f32_twodefs_same_if (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module c1 #(parameter int W = 4) (output logic [3:0] w);
  logic [W-1:0] x;
  if (type(x) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module c2 #(parameter int W = 4) (output logic [3:0] w);
  bit [W-1:0] x;
  if (type(x) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w1, w2);
  c1 #(.W(2)) u1(.w(w1));
  c2 u2(.w(w2));
endmodule
