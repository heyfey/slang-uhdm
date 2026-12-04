// pass 564 verifier grid V s06_dt_string (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(string) t;
  initial t = "ab";
  assign z = 8'h0;
endmodule
