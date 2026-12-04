// pass 564 verifier grid V n21_bitsel (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [7:0] a, output logic [7:0] z);
  var type(a[3:0]) t;
  assign t = a[3:0];
  assign z = 8'(t);
endmodule
