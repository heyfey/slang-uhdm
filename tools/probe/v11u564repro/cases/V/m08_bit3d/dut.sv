// pass 564 verifier grid V m08_bit3d (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  bit [1:0][3:0][2:0] b;
  if (type(b) == type(bit [2:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
