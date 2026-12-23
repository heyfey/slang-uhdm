// pass 564 grid A a27_bitcmp (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut(input bit [5:0] a, output logic [3:0] w);
  if (type(a) == type(bit [5:0])) begin : g_a
    assign w = 4'h1;
  end
endmodule
