// pass 564 grid A a23_intcmp (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut(input int a, output logic [3:0] w);
  if (type(a) == type(int)) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
