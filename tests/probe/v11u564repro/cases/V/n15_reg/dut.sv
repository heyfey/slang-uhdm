// pass 564 verifier grid V n15_reg (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  reg [3:0] r;
  var type(r) t;
  assign r = 4'h3;
  assign t = r;
  assign z = 8'(t);
endmodule
