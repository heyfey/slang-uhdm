// pass 564 verifier grid V f11_paramovr (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module child #(parameter int W = 6) (input logic [W-1:0] a, output logic [3:0] w);
  if (type(a) == type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(input logic [7:0] a, output logic [3:0] w1, output logic [3:0] w2);
  child #(.W(8)) u8(.a(a), .w(w1));
  child u6(.a(a[5:0]), .w(w2));
endmodule
