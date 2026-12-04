// pass 564 verifier grid V n07_anonenum (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  enum logic [1:0] {A, B, C} e;
  var type(e) t;
  assign e = B;
  assign t = e;
  assign z = 8'(t);
endmodule
