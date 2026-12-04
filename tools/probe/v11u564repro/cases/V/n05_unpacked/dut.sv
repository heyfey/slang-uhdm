// pass 564 verifier grid V n05_unpacked (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  logic [3:0] x [2];
  var type(x) t;
  assign x[0] = 4'h1;
  assign x[1] = 4'h2;
  assign t = x;
  assign z = 8'(t[0]);
endmodule
