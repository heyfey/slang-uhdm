// pass 564 verifier grid V m21_ansi_wire_unsigned (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
module dut(input wire [7:0] a, output logic [3:0] w);
  if (type(a) == type(logic [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
