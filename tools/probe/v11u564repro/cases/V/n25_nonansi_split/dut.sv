// pass 564 verifier grid V n25_nonansi_split (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(a, z);
  input [3:0] a;
  wire signed [3:0] a;
  output logic [7:0] z;
  var type(a) t;
  assign t = a;
  assign z = 8'(t);
endmodule
