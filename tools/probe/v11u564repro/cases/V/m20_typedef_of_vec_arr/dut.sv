// pass 564 verifier grid V m20_typedef_of_vec_arr (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(output logic [3:0] w);
  typedef logic [7:0] byte_t;
  byte_t [3:0] x;
  if (type(x) == type(logic [3:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
