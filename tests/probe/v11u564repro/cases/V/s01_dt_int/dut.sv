// pass 564 verifier grid V s01_dt_int (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(int) t;
  assign t = -3;
  assign z = 8'(t);
endmodule
