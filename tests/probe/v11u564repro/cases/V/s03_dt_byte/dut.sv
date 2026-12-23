// pass 564 verifier grid V s03_dt_byte (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(byte) t;
  assign t = 8'h3;
  assign z = 8'(t);
endmodule
