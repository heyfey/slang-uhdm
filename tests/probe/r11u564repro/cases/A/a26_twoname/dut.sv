// pass 564 grid A a26_twoname (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, input logic [5:0] b, output logic [3:0] w);
  if (type(a) == type(b)) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
