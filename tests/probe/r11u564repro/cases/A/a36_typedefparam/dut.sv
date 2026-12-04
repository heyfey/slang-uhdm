// pass 564 grid A a36_typedefparam (§ typeOpEqualityFolds564); README: tools/probe/r11u564repro/README.md
module dut #(parameter int W = 6) (input logic [W-1:0] a, output logic [3:0] w);
  if (type(a) == type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
