// pass 564 verifier grid V s15_porttype_dt (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(input type(logic signed [3:0]) a, output logic [7:0] z);
  assign z = 8'(a);
endmodule
