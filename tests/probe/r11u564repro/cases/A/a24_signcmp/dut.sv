// pass 564 grid A a24_signcmp (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut(input logic signed [5:0] a, output logic [3:0] w);
  if (type(a) !== type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
