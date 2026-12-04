// pass 564 verifier grid V n01_declafter (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(x) t;
  logic [3:0] x;
  assign x = 4'h3;
  assign t = x;
  assign z = 8'(t);
endmodule
