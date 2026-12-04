// pass 564 verifier grid V n12_bodysigned (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  logic signed [3:0] x;
  var type(x) t;
  assign x = -4'sd1;
  assign t = x;
  assign z = 8'(t);
endmodule
