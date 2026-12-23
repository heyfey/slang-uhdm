// pass 564 verifier grid V n27_packed2d (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [1:0][3:0] a, output logic [7:0] z);
  var type(a) t;
  assign t = a;
  assign z = 8'(t);
endmodule
