// pass 564 verifier grid V s02_dt_signedlogic (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(logic signed [3:0]) t;
  assign t = -4'sd3;
  assign z = 8'(t);
endmodule
