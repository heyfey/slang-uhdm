// pass 564 verifier grid V n26_ansiwiresigned (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input wire signed [3:0] a, output logic [7:0] z);
  var type(a) t;
  assign t = a;
  assign z = 8'(t);
endmodule
