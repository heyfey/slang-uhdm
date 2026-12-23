// pass 564 verifier grid V f31_lparam_local (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut #(parameter int A = 2) (output logic [3:0] w);
  localparam int W = A + 2;
  logic [W-1:0] x;
  if (type(x) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
