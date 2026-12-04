// pass 564 verifier grid V s05_dt_real (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(real) t;
  initial t = 1.5;
  assign z = 8'(int'(t));
endmodule
