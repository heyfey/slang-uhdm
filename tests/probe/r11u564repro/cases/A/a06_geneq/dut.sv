// pass 564 grid A a06_geneq (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [3:0] w);
  if (type(a) == type(logic [5:0])) begin : g_match
    assign w = a[3:0];
  end else begin : g_nomatch
    assign w = 4'hf;
  end
endmodule
