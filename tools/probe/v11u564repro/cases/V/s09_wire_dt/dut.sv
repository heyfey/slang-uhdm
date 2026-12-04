// pass 564 verifier grid V s09_wire_dt (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  wire type(logic signed [3:0]) n;
  assign n = -4'sd3;
  assign z = 8'(n);
endmodule
