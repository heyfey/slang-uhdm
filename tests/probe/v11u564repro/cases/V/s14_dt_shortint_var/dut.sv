// pass 564 verifier grid V s14_dt_shortint_var (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(shortint) t;
  assign t = -3;
  assign z = 8'(t);
endmodule
