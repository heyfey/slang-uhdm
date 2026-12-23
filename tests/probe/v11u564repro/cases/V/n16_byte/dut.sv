// pass 564 verifier grid V n16_byte (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  byte b;
  var type(b) t;
  assign b = 8'h3;
  assign t = b;
  assign z = 8'(t);
endmodule
